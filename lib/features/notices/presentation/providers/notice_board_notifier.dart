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
  int _loadGeneration = 0;
  bool _isRefreshing = false;
  NoticeFilter _lastFilter = NoticeFilter.all;
  NoticeCategory? _lastCategory;

  @override
  Future<NoticeBoardState> build() async {
    final generation = ++_loadGeneration;
    final repository = ref.watch(noticeRepositoryProvider);
    final notices = await repository.fetchNotices();
    final existing = state.asData?.value;
    if (generation != _loadGeneration && existing != null) {
      return existing;
    }
    return NoticeBoardState(
      notices: notices,
      filter: _lastFilter,
      selectedCategory: _lastCategory,
    );
  }

  /// Full reload showing skeleton loading state (used by Error Retry and Reset).
  /// Returns `true` when the reload completed with data, `false` otherwise.
  Future<bool> retry() async {
    if (_isRefreshing) return false;
    _isRefreshing = true;
    final generation = ++_loadGeneration;
    final previous = state.asData?.value;
    if (previous != null) {
      _lastFilter = previous.filter;
      _lastCategory = previous.selectedCategory;
    }
    state = const AsyncLoading<NoticeBoardState>();
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (!ref.mounted || generation != _loadGeneration) return false;
      state = AsyncData<NoticeBoardState>(
        NoticeBoardState(
          notices: notices,
          filter: _lastFilter,
          selectedCategory: _lastCategory,
        ),
      );
      return true;
    } catch (error, stackTrace) {
      if (!ref.mounted || generation != _loadGeneration) return false;
      state = AsyncError<NoticeBoardState>(error, stackTrace);
      return false;
    } finally {
      _isRefreshing = false;
    }
  }

  /// Pull-to-refresh handler. Surfaces Error State if load fails (offline or
  /// debug failure switch), otherwise refreshes the list while preserving filters.
  Future<void> refresh() async {
    if (_isRefreshing) return;
    _isRefreshing = true;
    final generation = ++_loadGeneration;
    final previous = state.asData?.value;
    if (previous != null) {
      _lastFilter = previous.filter;
      _lastCategory = previous.selectedCategory;
    }
    try {
      final notices = await ref.read(noticeRepositoryProvider).fetchNotices();
      if (!ref.mounted || generation != _loadGeneration) return;
      state = AsyncData<NoticeBoardState>(
        NoticeBoardState(
          notices: notices,
          filter: _lastFilter,
          selectedCategory: _lastCategory,
        ),
      );
    } catch (error, stackTrace) {
      if (!ref.mounted || generation != _loadGeneration) return;
      state = AsyncError<NoticeBoardState>(error, stackTrace);
    } finally {
      _isRefreshing = false;
    }
  }

  void selectFilter(NoticeFilter filter) {
    final current = state.asData?.value;
    if (current == null) return;
    final nextCategory = filter == NoticeFilter.all
        ? null
        : current.selectedCategory;
    _lastFilter = filter;
    _lastCategory = nextCategory;
    state = AsyncData<NoticeBoardState>(
      current.copyWith(
        filter: filter,
        selectedCategory: nextCategory,
        expandedNoticeId: null,
        pinnedVisibleIds: const <String>{},
      ),
    );
  }

  void toggleCategory(NoticeCategory category) {
    final current = state.asData?.value;
    if (current == null) return;
    final nextCategory = current.selectedCategory == category ? null : category;
    _lastCategory = nextCategory;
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
      // Only keep the newly opened card pinned on the Unread tab so previously
      // collapsed read cards do not linger in the Unread view.
      final nextPinned =
          current.filter == NoticeFilter.unread &&
              current.pinnedVisibleIds.contains(id)
          ? <String>{id}
          : const <String>{};
      state = AsyncData<NoticeBoardState>(
        current.copyWith(expandedNoticeId: id, pinnedVisibleIds: nextPinned),
      );
      return;
    }

    // Keep only the newly opened card visible while on the Unread tab so the
    // user can read its expanded body while any previously collapsed card drops out.
    final nextPinned = current.filter == NoticeFilter.unread
        ? <String>{id}
        : const <String>{};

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

  /// Idempotent undo target used by Swipe SnackBar UNDO actions so tapping
  /// UNDO always restores the exact pre-swipe read flag rather than toggling.
  Future<void> setReadStateForUndo({
    required String id,
    required bool targetRead,
  }) async {
    final current = state.asData?.value;
    if (current == null) return;
    if (current.inFlightNoticeIds.contains(id) || current.isMarkingAll) return;

    final index = current.notices.indexWhere((n) => n.id == id);
    if (index == -1 || current.notices[index].isRead == targetRead) return;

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

  /// Optimistically marks every unread notice as read with double-tap guard,
  /// single-save concurrency guard, and targeted rollback.
  Future<void> markAllAsRead() async {
    final current = state.asData?.value;
    if (current == null ||
        !current.hasUnread ||
        current.isMarkingAll ||
        current.inFlightNoticeIds.isNotEmpty) {
      return;
    }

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
        expandedNoticeId: current.filter == NoticeFilter.unread
            ? null
            : current.expandedNoticeId,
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

  /// Clears saved local read overrides and reloads initial mock flags.
  /// Returns `true` if the reload succeeded.
  Future<bool> resetPersistedReadsAndReload() async {
    await ref.read(noticeRepositoryProvider).resetPersistedReadStates();
    if (!ref.mounted) return false;
    return retry();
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

      // Collapse the rolled-back card on mark-read failure to match the
      // wireframe and allow direct tap-to-retry in addition to the Retry toast.
      final nextExpanded = targetRead && latest.expandedNoticeId == id
          ? null
          : latest.expandedNoticeId;

      state = AsyncData<NoticeBoardState>(
        latest.copyWith(
          notices: _replaceReadFlag(latest.notices, id, !targetRead),
          expandedNoticeId: nextExpanded,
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
