import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/storage/local_storage_provider.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

final class _InMemoryAssetLoader extends AssetLoader {
  const _InMemoryAssetLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    if (locale.languageCode == 'bn') {
      return const <String, dynamic>{
        'app_title': 'নোটিশ ১০১',
        'notices_title': 'নোটিশ',
        'mark_all_read': 'সব পড়েছি',
        'filter_all': 'সব',
        'filter_unread': 'অপঠিত',
        'category_classes': 'ক্লাস',
        'category_exams': 'পরীক্ষা',
        'category_general': 'সাধারণ',
        'badge_new': 'নতুন',
        'semantic_unread_notice': 'অপঠিত নোটিশ: {title}',
        'semantic_read_notice': 'পঠিত নোটিশ: {title}',
        'semantic_expanded': 'বিস্তারিত খোলা',
        'semantic_collapsed': 'সংকুচিত',
        'semantic_unread_count': '{count}টি অপঠিত নোটিশ',
        'swipe_mark_read': 'পঠিত করুন',
        'swipe_mark_unread': 'অপঠিত করুন',
        'empty_title': 'এখনও কোনো নোটিশ নেই',
        'empty_subtitle': 'আপনার স্কুলের নতুন নোটিশ এখানে দেখা যাবে',
        'empty_unread_title': 'সব নোটিশ পড়া হয়ে গেছে',
        'empty_unread_subtitle': 'কোনো অপঠিত নোটিশ বাকি নেই।',
        'empty_category_title': 'এই ক্যাটাগরিতে কোনো নোটিশ নেই',
        'empty_category_subtitle': 'অন্য ফিল্টার বেছে নিন।',
        'error_title': 'নোটিশ লোড করা যায়নি',
        'error_subtitle': 'সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।',
        'action_retry': 'আবার চেষ্টা করুন',
        'action_retry_caps': 'পুনরায়',
        'action_undo': 'পূর্বাবস্থায়',
        'snackbar_mark_read_failed': 'পঠিত হিসেবে সেভ করা যায়নি',
        'snackbar_mark_unread_failed': 'অপঠিত হিসেবে সেভ করা যায়নি',
        'snackbar_mark_all_failed': 'সবগুলো পঠিত হিসেবে সেভ করা যায়নি',
        'snackbar_marked_read': 'পঠিত হিসেবে চিহ্নিত হয়েছে',
        'snackbar_marked_unread': 'অপঠিত হিসেবে চিহ্নিত হয়েছে',
        'snackbar_marked_all_read': 'সব নোটিশ পঠিত হিসেবে চিহ্নিত হয়েছে',
        'snackbar_attachment_failed': 'সংযুক্ত লিংকটি খোলা যায়নি',
        'tooltip_debug': 'পছন্দ ও টেস্ট কন্ট্রোল',
        'lang_switch_label': 'EN',
      };
    }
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
      'empty_unread_subtitle': 'Every notice has been read.',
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
      'tooltip_debug': 'Preferences & test controls',
      'lang_switch_label': 'বাংলা',
    };
  }
}

final class _WidgetTestNoticeRepository implements NoticeRepository {
  _WidgetTestNoticeRepository({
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
    if (failSaveOnce) {
      failSaveOnce = false;
      throw const NoticeFailure.saveFailed();
    }
    notices = notices
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }

  @override
  Future<int> markAllAsRead() async {
    if (failSaveOnce) {
      failSaveOnce = false;
      throw const NoticeFailure.saveFailed();
    }
    final count = notices.where((n) => !n.isRead).length;
    notices = notices.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetPersistedReadStates() async {}
}

List<Notice> _sampleNotices() => const <Notice>[
  Notice(
    id: 'n_1',
    category: NoticeCategory.exams,
    titleEn: 'Exam routine published',
    titleBn: 'পরীক্ষার রুটিন প্রকাশিত হয়েছে',
    bodyEn: 'Download the final term exam schedule before Thursday.',
    bodyBn: 'বৃহস্পতিবারের আগে রুটিন ডাউনলোড করুন।',
    publishedAt: '08:30:00',
    isRead: false,
    attachmentUrl: 'https://10minuteschool.com/',
    attachmentLabelEn: 'Exam Routine PDF',
    attachmentLabelBn: 'পরীক্ষার রুটিন পিডিএফ',
  ),
  Notice(
    id: 'n_2',
    category: NoticeCategory.classes,
    titleEn: 'New live class added',
    titleBn: 'নতুন লাইভ ক্লাস যুক্ত হয়েছে',
    bodyEn: 'Physics live class on Friday at 8 PM.',
    bodyBn: 'শুক্রবার রাত ৮টায় পদার্থবিজ্ঞান ক্লাস।',
    publishedAt: '10:15:00',
    isRead: false,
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

  Widget buildSubject(
    _WidgetTestNoticeRepository repo, {
    Locale startLocale = const Locale('en'),
    ThemeMode themeMode = ThemeMode.light,
  }) {
    return EasyLocalization(
      supportedLocales: const <Locale>[Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      startLocale: startLocale,
      assetLoader: const _InMemoryAssetLoader(),
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          noticeRepositoryProvider.overrideWithValue(repo),
        ],
        child: Builder(
          builder: (context) => MaterialApp(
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
    );
  }

  testWidgets('renders skeleton loading state while fetching notices', (
    tester,
  ) async {
    final completer = Completer<void>();
    final repo = _WidgetTestNoticeRepository(
      notices: _sampleNotices(),
      fetchCompleter: completer,
    );

    await tester.pumpWidget(buildSubject(repo));
    await tester.pump();

    expect(find.byType(NoticeSkeletonList), findsOneWidget);

    completer.complete();
    await tester.pumpAndSettle();

    expect(find.byType(NoticeSkeletonList), findsNothing);
    expect(find.text('Exam routine published'), findsOneWidget);
  });

  testWidgets('renders error state and recovers cleanly when Retry is tapped', (
    tester,
  ) async {
    final repo = _WidgetTestNoticeRepository(
      notices: _sampleNotices(),
      failFetchOnce: true,
    );

    await tester.pumpWidget(buildSubject(repo));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load notices"), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey<String>('error_retry_button')));
    await tester.pumpAndSettle();

    expect(find.text('Exam routine published'), findsOneWidget);
  });

  testWidgets('renders empty state when server returns zero notices', (
    tester,
  ) async {
    final repo = _WidgetTestNoticeRepository(notices: const <Notice>[]);

    await tester.pumpWidget(buildSubject(repo));
    await tester.pumpAndSettle();

    expect(find.text('No notices yet'), findsOneWidget);
  });

  testWidgets(
    'expands notice in place, shows attachment chip, decrements badge, and shows caught-up view',
    (tester) async {
      final repo = _WidgetTestNoticeRepository(notices: _sampleNotices());

      await tester.pumpWidget(buildSubject(repo));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey<String>('new_badge_n_1')),
        findsOneWidget,
      );
      expect(find.text('2'), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_1')));
      await tester.pumpAndSettle();

      expect(
        find.text('Download the final term exam schedule before Thursday.'),
        findsOneWidget,
      );
      expect(
        find.byKey(const ValueKey<String>('attachment_chip_n_1')),
        findsOneWidget,
      );
      expect(find.byKey(const ValueKey<String>('new_badge_n_1')), findsNothing);
      expect(find.text('1'), findsOneWidget);

      await tester.tap(
        find.byKey(const ValueKey<String>('mark_all_read_button')),
      );
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const ValueKey<String>('filter_chip_unread')),
      );
      await tester.pumpAndSettle();

      expect(find.text("You're all caught up"), findsOneWidget);
    },
  );

  testWidgets(
    'rolls back failed save and shows Retry toast without raw error',
    (tester) async {
      final repo = _WidgetTestNoticeRepository(
        notices: _sampleNotices(),
        failSaveOnce: true,
      );

      await tester.pumpWidget(buildSubject(repo));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_1')));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey<String>('new_badge_n_1')),
        findsOneWidget,
      );
      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(find.text('RETRY'), findsOneWidget);

      await tester.tap(find.text('RETRY'));
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey<String>('new_badge_n_1')), findsNothing);
    },
  );

  testWidgets(
    'swipe toggles read state with Undo toast restoring unread state',
    (tester) async {
      final repo = _WidgetTestNoticeRepository(notices: _sampleNotices());

      await tester.pumpWidget(buildSubject(repo));
      await tester.pumpAndSettle();

      await tester.drag(
        find.byKey(const ValueKey<String>('notice_card_n_2')),
        const Offset(500, 0),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const ValueKey<String>('new_badge_n_2')), findsNothing);
      expect(find.text('Marked as read'), findsOneWidget);
      expect(find.text('UNDO'), findsOneWidget);

      await tester.tap(find.text('UNDO'));
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey<String>('new_badge_n_2')),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'renders Bangla dark mode cleanly on 360dp phone with category filter',
    (tester) async {
      tester.view.physicalSize = const Size(360, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final repo = _WidgetTestNoticeRepository(notices: _sampleNotices());

      await tester.pumpWidget(
        buildSubject(
          repo,
          startLocale: const Locale('bn'),
          themeMode: ThemeMode.dark,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('নোটিশ'), findsOneWidget);
      expect(find.text('পরীক্ষার রুটিন প্রকাশিত হয়েছে'), findsOneWidget);
      expect(find.text('নতুন'), findsNWidgets(2));

      await tester.tap(
        find.byKey(const ValueKey<String>('category_chip_exams')),
      );
      await tester.pumpAndSettle();

      expect(find.text('পরীক্ষার রুটিন প্রকাশিত হয়েছে'), findsOneWidget);
      expect(find.text('নতুন লাইভ ক্লাস যুক্ত হয়েছে'), findsNothing);
    },
  );

  testWidgets(
    'shows category empty view (not all-caught-up) when Unread + Category has no matches but other unreads exist',
    (tester) async {
      final repo = _WidgetTestNoticeRepository(notices: _sampleNotices());

      await tester.pumpWidget(buildSubject(repo));
      await tester.pumpAndSettle();

      // Mark the Exams notice read while Classes notice remains unread.
      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_1')));
      await tester.pumpAndSettle();

      await tester.tap(
        find.byKey(const ValueKey<String>('filter_chip_unread')),
      );
      await tester.pumpAndSettle();
      await tester.tap(
        find.byKey(const ValueKey<String>('category_chip_exams')),
      );
      await tester.pumpAndSettle();

      expect(find.text('No notices in this category'), findsOneWidget);
      expect(find.text("You're all caught up"), findsNothing);
    },
  );

  testWidgets(
    'shows localized error toast when attachment launch fails gracefully',
    (tester) async {
      const urlChannel = MethodChannel('plugins.flutter.io/url_launcher');
      var launchAttempted = false;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        urlChannel,
        (call) async {
          launchAttempted = true;
          return false;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          urlChannel,
          null,
        ),
      );

      final repo = _WidgetTestNoticeRepository(notices: _sampleNotices());

      await tester.pumpWidget(buildSubject(repo));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey<String>('notice_card_n_1')));
      await tester.pumpAndSettle();

      final chip = find.byKey(const ValueKey<String>('attachment_chip_n_1'));
      expect(chip, findsOneWidget);
      await tester.ensureVisible(chip);
      await tester.tap(chip);
      await tester.pumpAndSettle();

      expect(launchAttempted, isTrue);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text("Couldn't open attachment link"), findsOneWidget);
    },
  );
}
