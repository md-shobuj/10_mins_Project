import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:notice_101/features/notices/domain/enums/notice_filter.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_board_notifier.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_board_state.dart';
import 'package:notice_101/features/notices/presentation/utils/notice_time_formatter.dart';

final class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository(this.seedNotices);

  List<Notice> seedNotices;
  bool failNextFetch = false;
  bool failNextSave = false;

  int fetchCalls = 0;
  int markReadCalls = 0;
  int markUnreadCalls = 0;
  int markAllCalls = 0;

  Completer<void>? markReadCompleter;
  Completer<void>? markAllCompleter;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    fetchCalls++;
    if (failNextFetch) {
      failNextFetch = false;
      throw const NoticeFailure.network();
    }
    return unreadOnly
        ? seedNotices.where((n) => !n.isRead).toList()
        : List<Notice>.from(seedNotices);
  }

  @override
  Future<void> markAsRead(String id) async {
    markReadCalls++;
    if (markReadCompleter != null) {
      await markReadCompleter!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeFailure.saveFailed();
    }
    seedNotices = seedNotices
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
  }

  @override
  Future<void> markAsUnread(String id) async {
    markUnreadCalls++;
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeFailure.saveFailed();
    }
    seedNotices = seedNotices
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }

  @override
  Future<int> markAllAsRead() async {
    markAllCalls++;
    if (markAllCompleter != null) {
      await markAllCompleter!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeFailure.saveFailed();
    }
    final count = seedNotices.where((n) => !n.isRead).length;
    seedNotices = seedNotices.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetPersistedReadStates() async {}
}

List<Notice> _seedNotices() => const <Notice>[
  Notice(
    id: 'n_1',
    category: NoticeCategory.exams,
    titleEn: 'Exam routine',
    titleBn: 'পরীক্ষার রুটিন',
    bodyEn: 'Routine is out.',
    bodyBn: 'রুটিন প্রকাশিত।',
    publishedAt: '08:30:00',
    isRead: false,
  ),
  Notice(
    id: 'n_2',
    category: NoticeCategory.classes,
    titleEn: 'Live class',
    titleBn: 'লাইভ ক্লাস',
    bodyEn: 'Class starts at 5 PM.',
    bodyBn: 'ক্লাস ৫টায় শুরু।',
    publishedAt: '17:00:00',
    isRead: false,
  ),
  Notice(
    id: 'n_3',
    category: NoticeCategory.general,
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'School closed Monday.',
    bodyBn: 'সোমবার বন্ধ।',
    publishedAt: '12:00:00',
    isRead: true,
  ),
];

void main() {
  late _FakeNoticeRepository fakeRepo;
  late ProviderContainer container;

  setUp(() {
    fakeRepo = _FakeNoticeRepository(_seedNotices());
    container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(fakeRepo)],
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('NoticeBoardNotifier', () {
    test('loads notices and exposes accurate unread count', () async {
      final state = await container.read(noticeBoardProvider.future);
      expect(state.notices.length, 3);
      expect(state.unreadCount, 2);
      expect(state.hasUnread, isTrue);
    });

    test(
      'tapping unread notice expands in place and marks read optimistically',
      () async {
        await container.read(noticeBoardProvider.future);
        final completer = Completer<void>();
        fakeRepo.markReadCompleter = completer;

        final notifier = container.read(noticeBoardProvider.notifier);
        final future = notifier.onNoticeTapped('n_1');

        final optimistic = container.read(noticeBoardProvider).requireValue;
        expect(optimistic.expandedNoticeId, 'n_1');
        expect(optimistic.notices.first.isRead, isTrue);
        expect(optimistic.unreadCount, 1);
        expect(optimistic.inFlightNoticeIds, contains('n_1'));

        // Double-tap while in-flight only toggles collapse and never duplicates POST.
        await notifier.onNoticeTapped('n_1');
        await notifier.onNoticeTapped('n_1');
        expect(fakeRepo.markReadCalls, 1);

        completer.complete();
        await future;

        final settled = container.read(noticeBoardProvider).requireValue;
        expect(settled.inFlightNoticeIds, isEmpty);
        expect(settled.unreadCount, 1);
      },
    );

    test(
      'failed save rolls back read state, restores count, and allows retry',
      () async {
        await container.read(noticeBoardProvider.future);
        fakeRepo.failNextSave = true;

        final notifier = container.read(noticeBoardProvider.notifier);
        await notifier.onNoticeTapped('n_1');

        final rolledBack = container.read(noticeBoardProvider).requireValue;
        expect(rolledBack.notices.first.isRead, isFalse);
        expect(rolledBack.expandedNoticeId, isNull);
        expect(rolledBack.unreadCount, 2);
        expect(
          rolledBack.pendingFeedback,
          isA<MarkReadFailedEvent>().having((e) => e.noticeId, 'id', 'n_1'),
        );

        await notifier.retrySingleMutation(id: 'n_1', targetRead: true);
        final retried = container.read(noticeBoardProvider).requireValue;
        expect(retried.notices.first.isRead, isTrue);
        expect(retried.unreadCount, 1);
      },
    );

    test(
      'markAllAsRead is double-tap guarded and rolls back only prior unreads',
      () async {
        await container.read(noticeBoardProvider.future);
        final completer = Completer<void>();
        fakeRepo
          ..markAllCompleter = completer
          ..failNextSave = true;

        final notifier = container.read(noticeBoardProvider.notifier);
        final firstCall = notifier.markAllAsRead();
        await notifier.markAllAsRead();
        expect(fakeRepo.markAllCalls, 1);

        final optimistic = container.read(noticeBoardProvider).requireValue;
        expect(optimistic.unreadCount, 0);
        expect(optimistic.isMarkingAll, isTrue);

        completer.complete();
        await firstCall;

        final rolledBack = container.read(noticeBoardProvider).requireValue;
        expect(rolledBack.isMarkingAll, isFalse);
        expect(rolledBack.unreadCount, 2);
        expect(
          rolledBack.notices.firstWhere((n) => n.id == 'n_3').isRead,
          isTrue,
        );
        expect(rolledBack.pendingFeedback, isA<MarkAllFailedEvent>());
      },
    );

    test('keeps expanded card visible on Unread tab until collapsed', () async {
      await container.read(noticeBoardProvider.future);
      final notifier = container.read(noticeBoardProvider.notifier);

      notifier.selectFilter(NoticeFilter.unread);
      await notifier.onNoticeTapped('n_1');

      final whileExpanded = container.read(noticeBoardProvider).requireValue;
      expect(whileExpanded.unreadCount, 1);
      expect(whileExpanded.visibleNotices.map((n) => n.id), contains('n_1'));

      await notifier.onNoticeTapped('n_1');
      final afterCollapse = container.read(noticeBoardProvider).requireValue;
      expect(
        afterCollapse.visibleNotices.map((n) => n.id),
        equals(<String>['n_2']),
      );
    });

    test(
      'category filter chips and swipe toggle with undo work accurately',
      () async {
        await container.read(noticeBoardProvider.future);
        final notifier = container.read(noticeBoardProvider.notifier);

        notifier.toggleCategory(NoticeCategory.exams);
        expect(
          container
              .read(noticeBoardProvider)
              .requireValue
              .visibleNotices
              .map((n) => n.id),
          equals(<String>['n_1']),
        );

        notifier.toggleCategory(NoticeCategory.exams);
        expect(
          container
              .read(noticeBoardProvider)
              .requireValue
              .visibleNotices
              .length,
          3,
        );

        await notifier.toggleReadBySwipe('n_2');
        final afterSwipe = container.read(noticeBoardProvider).requireValue;
        expect(
          afterSwipe.notices.firstWhere((n) => n.id == 'n_2').isRead,
          isTrue,
        );
        expect(afterSwipe.pendingFeedback, isA<SwipedReadEvent>());

        await notifier.setReadStateForUndo(id: 'n_2', targetRead: false);
        final afterUndo = container.read(noticeBoardProvider).requireValue;
        expect(
          afterUndo.notices.firstWhere((n) => n.id == 'n_2').isRead,
          isFalse,
        );

        // Calling undo again is idempotent and does not flip state back to read.
        final callsBefore = fakeRepo.markUnreadCalls;
        await notifier.setReadStateForUndo(id: 'n_2', targetRead: false);
        expect(fakeRepo.markUnreadCalls, callsBefore);
        expect(
          container
              .read(noticeBoardProvider)
              .requireValue
              .notices
              .firstWhere((n) => n.id == 'n_2')
              .isRead,
          isFalse,
        );
      },
    );

    test(
      'opening a second card on Unread tab drops the prior collapsed read card',
      () async {
        await container.read(noticeBoardProvider.future);
        final notifier = container.read(noticeBoardProvider.notifier);

        notifier.selectFilter(NoticeFilter.unread);
        await notifier.onNoticeTapped('n_1');
        expect(
          container
              .read(noticeBoardProvider)
              .requireValue
              .visibleNotices
              .map((n) => n.id),
          equals(<String>['n_1', 'n_2']),
        );

        await notifier.onNoticeTapped('n_2');
        final afterSecond = container.read(noticeBoardProvider).requireValue;
        expect(afterSecond.expandedNoticeId, 'n_2');
        expect(
          afterSecond.visibleNotices.map((n) => n.id),
          equals(<String>['n_2']),
        );
      },
    );

    test(
      'guards markAllAsRead while a single save is in flight and preserves filter across Error retry',
      () async {
        await container.read(noticeBoardProvider.future);
        final completer = Completer<void>();
        fakeRepo.markReadCompleter = completer;

        final notifier = container.read(noticeBoardProvider.notifier);
        final singleFuture = notifier.onNoticeTapped('n_1');

        await notifier.markAllAsRead();
        expect(fakeRepo.markAllCalls, 0);

        completer.complete();
        await singleFuture;

        // Preserve active filter & category across pull-to-refresh error -> retry.
        notifier.selectFilter(NoticeFilter.unread);
        notifier.toggleCategory(NoticeCategory.classes);
        fakeRepo.failNextFetch = true;
        await notifier.refresh();
        expect(container.read(noticeBoardProvider).hasError, isTrue);

        final recovered = await notifier.retry();
        expect(recovered, isTrue);
        final postRetry = container.read(noticeBoardProvider).requireValue;
        expect(postRetry.filter, NoticeFilter.unread);
        expect(postRetry.selectedCategory, NoticeCategory.classes);
      },
    );

    test(
      'time formatter renders clean English, Bangla, and malformed fallback',
      () {
        expect(
          NoticeTimeFormatter.formatPublishedTime('09:45:00', 'en'),
          '9:45 AM',
        );
        expect(
          NoticeTimeFormatter.formatPublishedTime('16:00:01', 'en'),
          '4:00 PM',
        );
        expect(
          NoticeTimeFormatter.formatPublishedTime('09:45:00', 'bn'),
          'সকাল ৯:৪৫',
        );
        expect(
          NoticeTimeFormatter.formatPublishedTime('invalid', 'en'),
          'invalid',
        );
        expect(
          NoticeTimeFormatter.formatPublishedTime('25:99:00', 'en'),
          '25:99:00',
        );
        expect(NoticeTimeFormatter.localizeNumber(12, 'bn'), '১২');
      },
    );
  });
}
