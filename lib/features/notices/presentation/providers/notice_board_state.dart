import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:notice_101/features/notices/domain/enums/notice_filter.dart';

part 'notice_board_state.freezed.dart';

/// One-shot user feedback events rendered by the screen as localized toasts.
@freezed
sealed class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent.markReadFailed({
    required String noticeId,
    required int nonce,
  }) = MarkReadFailedEvent;

  const factory NoticeFeedbackEvent.markUnreadFailed({
    required String noticeId,
    required int nonce,
  }) = MarkUnreadFailedEvent;

  const factory NoticeFeedbackEvent.markAllFailed({required int nonce}) =
      MarkAllFailedEvent;

  const factory NoticeFeedbackEvent.swipedRead({
    required String noticeId,
    required int nonce,
  }) = SwipedReadEvent;

  const factory NoticeFeedbackEvent.swipedUnread({
    required String noticeId,
    required int nonce,
  }) = SwipedUnreadEvent;

  const factory NoticeFeedbackEvent.markedAllRead({required int nonce}) =
      MarkedAllReadEvent;
}

@freezed
abstract class NoticeBoardState with _$NoticeBoardState {
  const NoticeBoardState._();

  const factory NoticeBoardState({
    required List<Notice> notices,
    @Default(NoticeFilter.all) NoticeFilter filter,
    NoticeCategory? selectedCategory,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> pinnedVisibleIds,
    @Default(<String>{}) Set<String> inFlightNoticeIds,
    @Default(false) bool isMarkingAll,
    NoticeFeedbackEvent? pendingFeedback,
  }) = _NoticeBoardState;

  int get unreadCount => notices.where((notice) => !notice.isRead).length;

  bool get hasUnread => unreadCount > 0;

  bool get isEmptyFromServer => notices.isEmpty;

  List<Notice> get visibleNotices {
    return notices
        .where((notice) {
          if (filter == NoticeFilter.unread &&
              notice.isRead &&
              !pinnedVisibleIds.contains(notice.id)) {
            return false;
          }
          if (selectedCategory != null && notice.category != selectedCategory) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
  }
}
