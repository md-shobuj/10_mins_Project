import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/storage/local_storage_provider.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class _GoldenAssetLoader extends AssetLoader {
  const _GoldenAssetLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    return const <String, dynamic>{
      'app_title': 'Notice 101',
      'notices_title': 'Notices',
      'mark_all_read': 'Mark all read',
      'filter_all': 'All',
      'filter_unread': 'Unread',
      'category_classes': 'Classes',
      'category_exams': 'Exams',
      'category_general': 'General',
      'badge_new': 'New',
      'semantic_unread_notice': 'Unread notice: {title}',
      'semantic_read_notice': 'Read notice: {title}',
      'semantic_expanded': 'Expanded',
      'semantic_collapsed': 'Collapsed',
      'semantic_unread_count': '{count} unread notices',
      'swipe_mark_read': 'Mark read',
      'swipe_mark_unread': 'Mark unread',
      'empty_title': 'No notices yet',
      'empty_subtitle': 'New notices from your school show up here',
      'empty_unread_title': "You're all caught up",
      'empty_unread_subtitle':
          'Every notice has been read. Check back later for new updates.',
      'empty_category_title': 'No notices in this category',
      'empty_category_subtitle': 'Switch filters or pull down to refresh.',
      'error_title': "Couldn't load notices",
      'error_subtitle': 'Check your connection and try again.',
      'action_retry': 'Retry',
      'action_retry_caps': 'RETRY',
      'action_undo': 'UNDO',
      'snackbar_mark_read_failed': "Couldn't mark as read",
      'snackbar_mark_unread_failed': "Couldn't mark as unread",
      'snackbar_mark_all_failed': "Couldn't mark all as read",
      'snackbar_marked_read': 'Marked as read',
      'snackbar_marked_unread': 'Marked as unread',
      'snackbar_marked_all_read': 'All notices marked as read',
      'snackbar_attachment_failed': "Couldn't open attachment link",
      'tooltip_language': 'Switch language',
      'tooltip_theme': 'Switch theme',
      'tooltip_debug': 'Preferences & test controls',
      'lang_switch_label': 'বাংলা',
    };
  }
}

final class _GoldenNoticeRepository implements NoticeRepository {
  _GoldenNoticeRepository({
    required this.notices,
    this.fetchCompleter,
    this.failFetchOnce = false,
    this.failSaveOnce = false,
  });

  List<Notice> notices;
  Completer<void>? fetchCompleter;
  bool failFetchOnce;
  bool failSaveOnce;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    if (fetchCompleter != null && !fetchCompleter!.isCompleted) {
      await fetchCompleter!.future;
    }
    if (failFetchOnce) {
      failFetchOnce = false;
      throw const NoticeFailure.network();
    }
    return List<Notice>.from(notices);
  }

  @override
  Future<void> markAsRead(String id) async {
    if (failSaveOnce) {
      failSaveOnce = false;
      throw const NoticeFailure.saveFailed();
    }
    notices = notices
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
  }

  @override
  Future<void> markAsUnread(String id) async {
    notices = notices
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }

  @override
  Future<int> markAllAsRead() async {
    final count = notices.where((n) => !n.isRead).length;
    notices = notices.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetPersistedReadStates() async {}
}

List<Notice> _goldenNotices() => const <Notice>[
  Notice(
    id: 'n_006',
    category: NoticeCategory.exams,
    titleEn: 'Exam routine published',
    titleBn: 'পরীক্ষার রুটিন প্রকাশিত হয়েছে',
    bodyEn:
        'The final term exam routine is now live. Download the PDF schedule before Thursday.',
    bodyBn: 'চূড়ান্ত পরীক্ষার রুটিন প্রকাশিত হয়েছে।',
    publishedAt: '08:30:00',
    isRead: false,
    attachmentUrl: 'https://10minuteschool.com/',
    attachmentLabelEn: 'Exam Routine PDF',
    attachmentLabelBn: 'পরীক্ষার রুটিন পিডিএফ',
  ),
  Notice(
    id: 'n_007',
    category: NoticeCategory.classes,
    titleEn: 'New live class added',
    titleBn: 'নতুন লাইভ ক্লাস যুক্ত হয়েছে',
    bodyEn: 'Physics problem-solving live session added for Friday 8 PM.',
    bodyBn: 'শুক্রবার রাত ৮টায় পদার্থবিজ্ঞান লাইভ ক্লাস।',
    publishedAt: '10:15:00',
    isRead: false,
  ),
  Notice(
    id: 'n_002',
    category: NoticeCategory.general,
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'Classes will be off on Monday for the national holiday.',
    bodyBn: 'সোমবার ক্লাস বন্ধ থাকবে।',
    publishedAt: '11:59:59',
    isRead: true,
  ),
  Notice(
    id: 'n_011',
    category: NoticeCategory.general,
    titleEn: 'Fee reminder',
    titleBn: 'মাসিক ফি অনুস্মারক',
    bodyEn: 'Complete your monthly subscription renewal by the 10th.',
    bodyBn: '১০ তারিখের মধ্যে মাসিক ফি পরিশোধ করুন।',
    publishedAt: '15:25:00',
    isRead: true,
  ),
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late SharedPreferences prefs;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await EasyLocalization.ensureInitialized();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    prefs = await SharedPreferences.getInstance();
  });

  Future<void> pumpGoldenSurface(
    WidgetTester tester,
    _GoldenNoticeRepository repo, {
    ThemeMode themeMode = ThemeMode.light,
  }) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const <Locale>[Locale('en'), Locale('bn')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        startLocale: const Locale('en'),
        assetLoader: const _GoldenAssetLoader(),
        child: ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            noticeRepositoryProvider.overrideWithValue(repo),
          ],
          child: Builder(
            builder: (context) => MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light(),
              darkTheme: AppTheme.dark(),
              themeMode: themeMode,
              localizationsDelegates: context.localizationDelegates,
              supportedLocales: context.supportedLocales,
              locale: context.locale,
              home: const NoticesScreen(),
            ),
          ),
        ),
      ),
    );
  }

  group('Notice 101 pixel-exact golden tests', () {
    testWidgets('01 - Loading State (Skeleton)', (tester) async {
      final completer = Completer<void>();
      final repo = _GoldenNoticeRepository(
        notices: _goldenNotices(),
        fetchCompleter: completer,
      );

      await pumpGoldenSurface(tester, repo);
      await tester.pump(const Duration(milliseconds: 300));

      await expectLater(
        find.byType(NoticesScreen),
        matchesGoldenFile('baselines/01_loading_skeleton.png'),
      );

      completer.complete();
      await tester.pumpAndSettle();
    });

    testWidgets('02 - Success State (Light Mode Notices List)', (tester) async {
      final repo = _GoldenNoticeRepository(notices: _goldenNotices());

      await pumpGoldenSurface(tester, repo);
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(NoticesScreen),
        matchesGoldenFile('baselines/02_notices_light.png'),
      );
    });

    testWidgets('03 - Notice Opened In Place (Expanded + Attachment)', (
      tester,
    ) async {
      final repo = _GoldenNoticeRepository(notices: _goldenNotices());

      await pumpGoldenSurface(tester, repo);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_006')));
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(NoticesScreen),
        matchesGoldenFile('baselines/03_notice_expanded_in_place.png'),
      );
    });

    testWidgets('04 - Save Failed Rollback + Retry Toast', (tester) async {
      final repo = _GoldenNoticeRepository(
        notices: _goldenNotices(),
        failSaveOnce: true,
      );

      await pumpGoldenSurface(tester, repo);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_006')));
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(NoticesScreen),
        matchesGoldenFile('baselines/04_save_failed_rollback.png'),
      );
    });

    testWidgets('05 - Empty State (No notices yet)', (tester) async {
      final repo = _GoldenNoticeRepository(notices: const <Notice>[]);

      await pumpGoldenSurface(tester, repo);
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(NoticesScreen),
        matchesGoldenFile('baselines/05_empty_no_notices.png'),
      );
    });

    testWidgets('06 - Empty Unread Filter (You are all caught up)', (
      tester,
    ) async {
      final allRead = _goldenNotices()
          .map((n) => n.copyWith(isRead: true))
          .toList();
      final repo = _GoldenNoticeRepository(notices: allRead);

      await pumpGoldenSurface(tester, repo);
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const ValueKey<String>('filter_chip_unread')),
      );
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(NoticesScreen),
        matchesGoldenFile('baselines/06_empty_all_caught_up.png'),
      );
    });

    testWidgets("07 - Error State (Couldn't load notices)", (tester) async {
      final repo = _GoldenNoticeRepository(
        notices: _goldenNotices(),
        failFetchOnce: true,
      );

      await pumpGoldenSurface(tester, repo);
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(NoticesScreen),
        matchesGoldenFile('baselines/07_error_state.png'),
      );
    });

    testWidgets('08 - Success State (Dark Mode)', (tester) async {
      final repo = _GoldenNoticeRepository(notices: _goldenNotices());

      await pumpGoldenSurface(tester, repo, themeMode: ThemeMode.dark);
      await tester.pumpAndSettle();

      await expectLater(
        find.byType(NoticesScreen),
        matchesGoldenFile('baselines/08_notices_dark.png'),
      );
    });
  });
}
