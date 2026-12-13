import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/app.dart';
import 'package:notice_101/core/debug/mock_debug_controller.dart';
import 'package:notice_101/core/network/connectivity_service.dart';
import 'package:notice_101/core/storage/local_storage_provider.dart';
import 'package:notice_101/features/notices/data/datasources/notice_dio_interceptor.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/datasources/notice_mock_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class _DiskTranslationLoader extends AssetLoader {
  const _DiskTranslationLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    final file = File('$path/${locale.languageCode}.json');
    return jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  }
}

final class _ControllableConnectivity implements ConnectivityService {
  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  bool online = true;

  @override
  Future<bool> hasConnection() async => online;

  @override
  Stream<bool> get onConnectivityChanged => _controller.stream;

  void dispose() => unawaited(_controller.close());
}

/// Full end-to-end headless integration test exercising GoRouter, real EN/BN
/// translation JSON files, Dio + NoticeDioInterceptor + NoticeMockAdapter,
/// 12 bilingual mock notices, SharedPreferences persistence across restarts,
/// offline connectivity error/retry, debug rollback/retry, and Mark all read.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SharedPreferences prefs;
  late _ControllableConnectivity connectivity;
  late String realMockJson;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await EasyLocalization.ensureInitialized();
    realMockJson = File('assets/mock/notices.json').readAsStringSync();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    prefs = await SharedPreferences.getInstance();
    connectivity = _ControllableConnectivity();
  });

  tearDown(() {
    connectivity.dispose();
  });

  Widget buildFullApp({
    Duration fetchDelay = const Duration(milliseconds: 50),
    Duration mutationDelay = const Duration(milliseconds: 20),
    Key? scopeKey,
  }) {
    return EasyLocalization(
      supportedLocales: const <Locale>[Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: const Locale('en'),
      assetLoader: const _DiskTranslationLoader(),
      child: ProviderScope(
        key: scopeKey,
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          connectivityServiceProvider.overrideWithValue(connectivity),
          noticeRepositoryProvider.overrideWith((ref) {
            final storage = NoticeLocalStorage(
              ref.watch(sharedPreferencesProvider),
            );
            final adapter = NoticeMockAdapter(
              localStorage: storage,
              connectivityService: ref.watch(connectivityServiceProvider),
              readDebugController: () =>
                  ref.read(mockDebugControllerProvider.notifier),
              jsonLoader: () async => realMockJson,
              fetchDelayOverride: fetchDelay,
              mutationDelayOverride: mutationDelay,
            );
            final dio =
                Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
                  ..httpClientAdapter = adapter
                  ..interceptors.add(
                    NoticeDioInterceptor(
                      connectivityService: ref.watch(
                        connectivityServiceProvider,
                      ),
                    ),
                  );
            return NoticeRepositoryImpl(dio: dio, mockAdapter: adapter);
          }),
        ],
        child: const Notice101App(),
      ),
    );
  }

  testWidgets(
    'full E2E flow: skeleton -> 12 notices -> expand & persist across restart -> rollback & retry -> offline error & retry -> Bangla -> mark all read',
    (tester) async {
      await tester.pumpWidget(buildFullApp(scopeKey: const ValueKey('boot_1')));
      await tester.pump();
      expect(find.byType(NoticeSkeletonList), findsOneWidget);

      await tester.pumpAndSettle();
      expect(find.byType(NoticeSkeletonList), findsNothing);
      expect(find.text('Exam routine published'), findsOneWidget);
      expect(find.text('5'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_006')));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey<String>('attachment_chip_n_006')),
        findsOneWidget,
      );
      expect(find.text('4'), findsOneWidget);

      // Simulate cold app restart with brand-new ProviderScope (same prefs).
      await tester.pumpWidget(buildFullApp(scopeKey: const ValueKey('boot_2')));
      await tester.pumpAndSettle();
      expect(find.text('4'), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('new_badge_n_006')),
        findsNothing,
      );

      // Enable "Fail next save once" -> rollback + Retry toast.
      await tester.tap(
        find.byKey(const ValueKey<String>('debug_controls_button')),
      );
      await tester.pumpAndSettle();
      final failSaveSwitch = find.byKey(
        const ValueKey<String>('debug_switch_fail_save'),
      );
      await tester.ensureVisible(failSaveSwitch);
      await tester.tap(failSaveSwitch);
      await tester.pumpAndSettle();
      final doneButton = find.text('Done');
      await tester.ensureVisible(doneButton);
      await tester.tap(doneButton);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_001')));
      await tester.pumpAndSettle();
      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(
        find.byKey(const ValueKey<String>('new_badge_n_001')),
        findsOneWidget,
      );
      expect(find.text('4'), findsOneWidget);

      await tester.tap(find.text('RETRY'));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey<String>('new_badge_n_001')),
        findsNothing,
      );
      expect(find.text('3'), findsOneWidget);

      // Offline -> Error State -> reconnect -> Retry recovers.
      connectivity.online = false;
      await tester.tap(
        find.byKey(const ValueKey<String>('debug_controls_button')),
      );
      await tester.pumpAndSettle();
      final refreshNowButton = find.text('Refresh now');
      await tester.ensureVisible(refreshNowButton);
      await tester.tap(refreshNowButton);
      await tester.pumpAndSettle();

      expect(find.text("Couldn't load notices"), findsOneWidget);

      connectivity.online = true;
      await tester.tap(
        find.byKey(const ValueKey<String>('error_retry_button')),
      );
      await tester.pumpAndSettle();
      expect(find.text('Exam routine published'), findsOneWidget);

      // Switch to Bangla -> verify live translation & caught-up view.
      await tester.tap(
        find.byKey(const ValueKey<String>('debug_controls_button')),
      );
      await tester.pumpAndSettle();
      final langBtn = find.byKey(
        const ValueKey<String>('language_toggle_button'),
      );
      await tester.ensureVisible(langBtn);
      await tester.tap(langBtn);
      await tester.pumpAndSettle();
      final doneBnBtn = find.text('সম্পন্ন');
      await tester.ensureVisible(doneBnBtn);
      await tester.tap(doneBnBtn);
      await tester.pumpAndSettle();
      expect(find.text('নোটিশ'), findsOneWidget);
      expect(find.text('পরীক্ষার রুটিন প্রকাশিত হয়েছে'), findsOneWidget);

      await tester.tap(
        find.byKey(const ValueKey<String>('mark_all_read_button')),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey<String>('filter_chip_unread')),
      );
      await tester.pumpAndSettle();
      expect(find.text('সব নোটিশ পড়া হয়ে গেছে'), findsOneWidget);
    },
  );
}
