import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/debug/mock_debug_controller.dart';
import 'package:notice_101/core/network/connectivity_service.dart';
import 'package:notice_101/features/notices/data/datasources/notice_dio_interceptor.dart';
import 'package:notice_101/features/notices/data/datasources/notice_local_storage.dart';
import 'package:notice_101/features/notices/data/datasources/notice_mock_adapter.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class _FakeConnectivityService implements ConnectivityService {
  final StreamController<bool> _controller = StreamController<bool>.broadcast();
  bool _online = true;

  bool get online => _online;

  set online(bool value) {
    _online = value;
    _controller.add(value);
  }

  @override
  Future<bool> hasConnection() async => _online;

  @override
  Stream<bool> get onConnectivityChanged => _controller.stream;

  void dispose() => unawaited(_controller.close());
}

const String _sampleMockJson = '''
{
  "notices": [
    {
      "id": "n_001",
      "category": "classes",
      "title_en": "Class rescheduled",
      "title_bn": "ক্লাসের সময় পরিবর্তন",
      "body_en": "Tomorrow's Math class moves from 4 PM to 5 PM.",
      "body_bn": "আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।",
      "published_at": "09:45:00",
      "is_read": false
    },
    {
      "id": "n_002",
      "category": "general",
      "title_en": "Holiday notice",
      "title_bn": "ছুটির বিজ্ঞপ্তি",
      "body_en": "Classes will be off on Monday for the national holiday.",
      "body_bn": "জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।",
      "published_at": "11:59:59",
      "is_read": true
    },
    {
      "id": "n_003",
      "category": "exams",
      "title_en": "Exam reminder",
      "title_bn": "পরীক্ষার অনুস্মারক",
      "body_en": "Model Test 2 starts tomorrow at 10 AM.",
      "body_bn": "মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে।",
      "published_at": "16:00:01",
      "is_read": false
    }
  ]
}
''';

void main() {
  late ProviderContainer container;
  late _FakeConnectivityService connectivity;
  late SharedPreferences prefs;

  NoticeRepositoryImpl buildRepository() {
    final storage = NoticeLocalStorage(prefs);
    final adapter = NoticeMockAdapter(
      localStorage: storage,
      connectivityService: connectivity,
      readDebugController: () =>
          container.read(mockDebugControllerProvider.notifier),
      jsonLoader: () async => _sampleMockJson,
      fetchDelayOverride: Duration.zero,
      mutationDelayOverride: Duration.zero,
    );
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
      ..httpClientAdapter = adapter
      ..interceptors.add(
        NoticeDioInterceptor(connectivityService: connectivity),
      );
    return NoticeRepositoryImpl(dio: dio, mockAdapter: adapter);
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    prefs = await SharedPreferences.getInstance();
    connectivity = _FakeConnectivityService();
    container = ProviderContainer();
  });

  tearDown(() {
    connectivity.dispose();
    container.dispose();
  });

  group('NoticeMockAdapter, NoticeDioInterceptor & NoticeRepositoryImpl', () {
    test(
      'GET /notices and GET /notices?filter=unread return expected shapes',
      () async {
        final repo = buildRepository();

        final all = await repo.fetchNotices();
        expect(all.length, 3);
        expect(all.where((n) => !n.isRead).length, 2);

        final unreadOnly = await repo.fetchNotices(unreadOnly: true);
        expect(unreadOnly.length, 2);
        expect(unreadOnly.every((n) => !n.isRead), isTrue);
      },
    );

    test(
      'POST /notices/{id}/read updates in-memory state and survives restart',
      () async {
        final repoBeforeRestart = buildRepository();
        await repoBeforeRestart.markAsRead('n_001');

        final afterRead = await repoBeforeRestart.fetchNotices();
        expect(afterRead.firstWhere((n) => n.id == 'n_001').isRead, isTrue);

        final unreadAfterRead = await repoBeforeRestart.fetchNotices(
          unreadOnly: true,
        );
        expect(unreadAfterRead.map((n) => n.id), equals(<String>['n_003']));

        // Simulate cold app restart by constructing a brand-new adapter/repo.
        final repoAfterRestart = buildRepository();
        final restartedList = await repoAfterRestart.fetchNotices();
        expect(restartedList.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
        expect(
          restartedList.firstWhere((n) => n.id == 'n_003').isRead,
          isFalse,
        );
      },
    );

    test(
      'POST /notices/{id}/unread persists marking initially-read notice unread',
      () async {
        final repo = buildRepository();
        await repo.markAsUnread('n_002');

        final restartedRepo = buildRepository();
        final notices = await restartedRepo.fetchNotices();
        expect(notices.firstWhere((n) => n.id == 'n_002').isRead, isFalse);
      },
    );

    test(
      'POST /notices/read-all marks all unread notices and returns count',
      () async {
        final repo = buildRepository();
        final updatedCount = await repo.markAllAsRead();
        expect(updatedCount, 2);

        final restartedRepo = buildRepository();
        final notices = await restartedRepo.fetchNotices();
        expect(notices.every((n) => n.isRead), isTrue);
      },
    );

    test(
      'offline connectivity fails cleanly and recovers after reconnect',
      () async {
        final repo = buildRepository();
        connectivity.online = false;

        await expectLater(
          repo.fetchNotices(),
          throwsA(isA<NetworkNoticeFailure>()),
        );

        connectivity.online = true;
        final recovered = await repo.fetchNotices();
        expect(recovered.length, 3);
      },
    );

    test('deterministic debug switches fail once and auto-reset', () async {
      final repo = buildRepository();
      final debug = container.read(mockDebugControllerProvider.notifier);

      debug.setFailNextLoadOnce(true);
      await expectLater(
        repo.fetchNotices(),
        throwsA(isA<NetworkNoticeFailure>()),
      );
      expect(
        container.read(mockDebugControllerProvider).failNextLoadOnce,
        isFalse,
      );
      expect((await repo.fetchNotices()).length, 3);

      debug.setFailNextSaveOnce(true);
      await expectLater(
        repo.markAsRead('n_001'),
        throwsA(isA<SaveFailedNoticeFailure>()),
      );
      expect(
        container.read(mockDebugControllerProvider).failNextSaveOnce,
        isFalse,
      );
      await repo.markAsRead('n_001');
      expect(
        (await repo.fetchNotices()).firstWhere((n) => n.id == 'n_001').isRead,
        isTrue,
      );

      debug.setForceEmptyOnce(true);
      expect(await repo.fetchNotices(), isEmpty);
      expect((await repo.fetchNotices()).length, 3);
    });

    test(
      'resetPersistedReadStates restores original mock read flags',
      () async {
        final repo = buildRepository();
        await repo.markAllAsRead();
        expect((await repo.fetchNotices()).every((n) => n.isRead), isTrue);

        await repo.resetPersistedReadStates();
        final restored = await repo.fetchNotices();
        expect(restored.where((n) => !n.isRead).length, 2);
        expect(
          jsonDecode(prefs.getString(NoticeLocalStorage.storageKey) ?? '{}'),
          isEmpty,
        );
      },
    );

    test(
      'NoticeDioInterceptor attaches headers and rejects offline requests',
      () async {
        final storage = NoticeLocalStorage(prefs);
        final adapter = NoticeMockAdapter(
          localStorage: storage,
          connectivityService: connectivity,
          readDebugController: () =>
              container.read(mockDebugControllerProvider.notifier),
          jsonLoader: () async => _sampleMockJson,
          fetchDelayOverride: Duration.zero,
          mutationDelayOverride: Duration.zero,
        );
        final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'))
          ..httpClientAdapter = adapter
          ..interceptors.add(
            NoticeDioInterceptor(connectivityService: connectivity),
          );

        final response = await dio.get<Map<String, dynamic>>('/notices');
        expect(response.statusCode, 200);
        expect(response.requestOptions.headers['X-Client-App'], 'notice_101');
        expect(response.requestOptions.headers['X-Request-Id'], 'req_1');

        connectivity.online = false;
        await expectLater(
          dio.get<Map<String, dynamic>>('/notices'),
          throwsA(isA<DioException>()),
        );
      },
    );
  });
}
