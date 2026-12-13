import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:notice_101/features/notices/domain/enums/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_board_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_board_notifier.g.dart';

/// Disables Riverpod 3's default automatic background retry so the Error State
/// remains visible until the user explicitly taps the Retry button.
Duration? _noAutoRetry(int retryCount, Object error) => null;

@Riverpod(retry: _noAutoRetry)
class NoticeBoardNotifier extends _$NoticeBoardNotifier {
  int _feedbackCounter = 0;
  bool _isRefreshing = false;

  @override
  Future<NoticeBoardState> build() async {
    final repository = ref.watch(noticeRepositoryProvider);
    final notices = await repository.fetchNotices();
    return NoticeBoardState(notices: notices);
  }

  /// Full reload showing skeleton loading state (used by Error Retry and Reset).
  Future<void> retry() async {
    if (_isRefreshing) return;
    _isRefreshing = true;
    final previous = state.asData?.value;
    state = const AsyncLoading<NoticeBoardState>();
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (!ref.mounted) return;
      state = AsyncData<NoticeBoardState>(
        NoticeBoardState(
          notices: notices,
          filter: previous?.filter ?? NoticeFilter.all,
          selectedCategory: previous?.selectedCategory,
        ),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = AsyncError<NoticeBoardState>(error, stackTrace);
    } finally {
      _isRefreshing = false;
    }
  }

  /// Pull-to-refresh handler. Surfaces Error State if load fails (offline or
  /// debug failure switch), otherwise refreshes the list while preserving filters.
  Future<void> refresh() async {
    if (_isRefreshing) return;
    _isRefreshing = true;
    final previous = state.asData?.value;
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (!ref.mounted) return;
      state = AsyncData<NoticeBoardState>(
        NoticeBoardState(
          notices: notices,
          filter: previous?.filter ?? NoticeFilter.all,
          selectedCategory: previous?.selectedCategory,
        ),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = AsyncError<NoticeBoardState>(error, stackTrace);
    } finally {
      _isRefreshing = false;
    }
  }

  void selectFilter(NoticeFilter filter) {
    final current = state.asData?.value;
    if (current == null) return;
    state = AsyncData<NoticeBoardState>(
      current.copyWith(
        filter: filter,
        selectedCategory: filter == NoticeFilter.all
            ? null
            : current.selectedCategory,
        expandedNoticeId: null,
        pinnedVisibleIds: const <String>{},
      ),
    );
  }

  void toggleCategory(NoticeCategory category) {
    final current = state.asData?.value;
    if (current == null) return;
    final nextCategory = current.selectedCategory == category ? null : category;
    state = AsyncData<NoticeBoardState>(
      current.copyWith(
        selectedCategory: nextCategory,
        expandedNoticeId: null,
        pinnedVisibleIds: const <String>{},
      ),
    );
  }

  /// Expands or collapses a notice in place. Opening an unread notice marks it
  /// read optimistically with double-tap protection and automatic rollback on failure.
  Future<void> onNoticeTapped(String id) async {
    final current = state.asData?.value;
    if (current == null) return;

    final targetIndex = current.notices.indexWhere((n) => n.id == id);
    if (targetIndex == -1) return;

    // Collapsing an already-expanded card never fires a network request.
    if (current.expandedNoticeId == id) {
      final updatedPinned = Set<String>.from(current.pinnedVisibleIds)
        ..remove(id);
      state = AsyncData<NoticeBoardState>(
        current.copyWith(
          expandedNoticeId: null,
          pinnedVisibleIds: updatedPinned,
        ),
      );
      return;
    }

    final notice = current.notices[targetIndex];
    final alreadyReadOrInFlight =
        notice.isRead ||
        current.inFlightNoticeIds.contains(id) ||
        current.isMarkingAll;

    if (alreadyReadOrInFlight) {
      state = AsyncData<NoticeBoardState>(
        current.copyWith(expandedNoticeId: id),
      );
      return;
    }

    // Keep the newly opened card visible while on the Unread tab so the user
    // can finish reading the expanded body before it disappears on collapse.
    final nextPinned = Set<String>.from(current.pinnedVisibleIds);
    if (current.filter == NoticeFilter.unread) {
      nextPinned.add(id);
    }

    final nextInFlight = Set<String>.from(current.inFlightNoticeIds)..add(id);
    final optimisticNotices = _replaceReadFlag(current.notices, id, true);

    state = AsyncData<NoticeBoardState>(
      current.copyWith(
        notices: optimisticNotices,
        expandedNoticeId: id,
        pinnedVisibleIds: nextPinned,
        inFlightNoticeIds: nextInFlight,
      ),
    );

    await _persistSingleReadState(
      id: id,
      targetRead: true,
      emitSwipeConfirmation: false,
    );
  }

  /// Retries marking a notice read or unread after a failed save rollback.
  Future<void> retrySingleMutation({
    required String id,
    required bool targetRead,
  }) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isMarkingAll) return;

    final exists = current.notices.any((n) => n.id == id);
    if (!exists) return;

    final nextInFlight = Set<String>.from(current.inFlightNoticeIds)..add(id);
    final nextPinned = Set<String>.from(current.pinnedVisibleIds);
    if (targetRead &&
        current.filter == NoticeFilter.unread &&
        current.expandedNoticeId == id) {
      nextPinned.add(id);
    }

    state = AsyncData<NoticeBoardState>(
      current.copyWith(
        notices: _replaceReadFlag(current.notices, id, targetRead),
        inFlightNoticeIds: nextInFlight,
        pinnedVisibleIds: nextPinned,
      ),
    );

    await _persistSingleReadState(
      id: id,
      targetRead: targetRead,
      emitSwipeConfirmation: false,
    );
  }

  /// Bonus: Swipe to toggle read/unread with Undo and rollback protection.
  Future<void> toggleReadBySwipe(
    String id, {
    bool emitUndoSnackbar = true,
  }) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isMarkingAll) return;

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1) return;

    final targetRead = !current.notices[index].isRead;
    final nextInFlight = Set<String>.from(current.inFlightNoticeIds)..add(id);
    final nextPinned = Set<String>.from(current.pinnedVisibleIds)..remove(id);

    state = AsyncData<NoticeBoardState>(
      current.copyWith(
        notices: _replaceReadFlag(current.notices, id, targetRead),
        inFlightNoticeIds: nextInFlight,
        pinnedVisibleIds: nextPinned,
        expandedNoticeId: current.expandedNoticeId == id
            ? null
            : current.expandedNoticeId,
      ),
    );

    await _persistSingleReadState(
      id: id,
      targetRead: targetRead,
      emitSwipeConfirmation: emitUndoSnackbar,
    );
  }

  /// Optimistically marks every unread notice as read with double-tap guard
  /// and targeted rollback (restores only notices that were unread before tap).
  Future<void> markAllAsRead() async {
    final current = state.asData?.value;
    if (current == null || !current.hasUnread || current.isMarkingAll) return;

    final previouslyUnreadIds = current.notices
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toSet();

    final optimisticNotices = current.notices
        .map((n) => n.isRead ? n : n.copyWith(isRead: true))
        .toList(growable: false);

    state = AsyncData<NoticeBoardState>(
      current.copyWith(
        notices: optimisticNotices,
        isMarkingAll: true,
        pinnedVisibleIds: const <String>{},
      ),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllAsRead();
      if (!ref.mounted) return;
      final latest = state.asData?.value;
      if (latest == null) return;
      state = AsyncData<NoticeBoardState>(
        latest.copyWith(
          isMarkingAll: false,
          pendingFeedback: NoticeFeedbackEvent.markedAllRead(
            nonce: ++_feedbackCounter,
          ),
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      final latest = state.asData?.value;
      if (latest == null) return;
      final rolledBack = latest.notices
          .map(
            (n) => previouslyUnreadIds.contains(n.id)
                ? n.copyWith(isRead: false)
                : n,
          )
          .toList(growable: false);
      state = AsyncData<NoticeBoardState>(
        latest.copyWith(
          notices: rolledBack,
          isMarkingAll: false,
          pendingFeedback: NoticeFeedbackEvent.markAllFailed(
            nonce: ++_feedbackCounter,
          ),
        ),
      );
    }
  }

  Future<void> resetPersistedReadsAndReload() async {
    await ref.read(noticeRepositoryProvider).resetPersistedReadStates();
    if (!ref.mounted) return;
    await retry();
  }

  void clearPendingFeedback() {
    final current = state.asData?.value;
    if (current == null || current.pendingFeedback == null) return;
    state = AsyncData<NoticeBoardState>(
      current.copyWith(pendingFeedback: null),
    );
  }

  Future<void> _persistSingleReadState({
    required String id,
    required bool targetRead,
    required bool emitSwipeConfirmation,
  }) async {
    try {
      final repository = ref.read(noticeRepositoryProvider);
      if (targetRead) {
        await repository.markAsRead(id);
      } else {
        await repository.markAsUnread(id);
      }
      if (!ref.mounted) return;
      final latest = state.asData?.value;
      if (latest == null) return;

      final remainingInFlight = Set<String>.from(latest.inFlightNoticeIds)
        ..remove(id);
      final feedback = emitSwipeConfirmation
          ? (targetRead
                ? NoticeFeedbackEvent.swipedRead(
                    noticeId: id,
                    nonce: ++_feedbackCounter,
                  )
                : NoticeFeedbackEvent.swipedUnread(
                    noticeId: id,
                    nonce: ++_feedbackCounter,
                  ))
          : latest.pendingFeedback;

      state = AsyncData<NoticeBoardState>(
        latest.copyWith(
          inFlightNoticeIds: remainingInFlight,
          pendingFeedback: feedback,
        ),
      );
    } catch (_) {
      if (!ref.mounted) return;
      final latest = state.asData?.value;
      if (latest == null) return;

      final remainingInFlight = Set<String>.from(latest.inFlightNoticeIds)
        ..remove(id);
      final remainingPinned = Set<String>.from(latest.pinnedVisibleIds)
        ..remove(id);

      state = AsyncData<NoticeBoardState>(
        latest.copyWith(
          notices: _replaceReadFlag(latest.notices, id, !targetRead),
          inFlightNoticeIds: remainingInFlight,
          pinnedVisibleIds: remainingPinned,
          pendingFeedback: targetRead
              ? NoticeFeedbackEvent.markReadFailed(
                  noticeId: id,
                  nonce: ++_feedbackCounter,
                )
              : NoticeFeedbackEvent.markUnreadFailed(
                  noticeId: id,
                  nonce: ++_feedbackCounter,
                ),
        ),
      );
    }
  }

  List<Notice> _replaceReadFlag(List<Notice> notices, String id, bool isRead) {
    return notices
        .map((n) => n.id == id ? n.copyWith(isRead: isRead) : n)
        .toList(growable: false);
  }
}
