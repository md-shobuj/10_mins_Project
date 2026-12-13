import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/debug/mock_debug_controller.dart';
import 'package:notice_101/core/l10n/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/ui/app_haptics.dart';
import 'package:notice_101/core/ui/app_toast.dart';
import 'package:notice_101/features/notices/domain/enums/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_board_notifier.dart';
import 'package:notice_101/features/notices/presentation/providers/notice_board_state.dart';
import 'package:notice_101/features/notices/presentation/widgets/debug_controls_sheet.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_empty_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_error_view.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:url_launcher/url_launcher.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncBoard = ref.watch(noticeBoardProvider);
    final boardData = asyncBoard.asData?.value;
    final hasDebugOverride = ref.watch(
      mockDebugControllerProvider.select((state) => state.hasActiveOverride),
    );
    final colors = context.appColors;
    final spacing = context.appSpacing;

    ref.listen<NoticeFeedbackEvent?>(
      noticeBoardProvider.select(
        (async) => async.asData?.value.pendingFeedback,
      ),
      (previous, next) {
        if (next == null || next == previous) return;
        _handleFeedbackEvent(context, ref, next);
        ref.read(noticeBoardProvider.notifier).clearPendingFeedback();
      },
    );

    final canMarkAllRead =
        boardData != null && boardData.hasUnread && !boardData.isMarkingAll;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: spacing.md,
        title: Text(
          LocaleKeys.noticesTitle.tr(),
          overflow: TextOverflow.ellipsis,
        ),
        actions: <Widget>[
          if (boardData != null && !boardData.isEmptyFromServer)
            TextButton(
              key: const ValueKey<String>('mark_all_read_button'),
              onPressed: canMarkAllRead
                  ? () {
                      AppHaptics.medium();
                      unawaited(
                        ref.read(noticeBoardProvider.notifier).markAllAsRead(),
                      );
                    }
                  : null,
              child: Text(LocaleKeys.markAllRead.tr()),
            ),
          Padding(
            padding: EdgeInsets.only(right: spacing.xs),
            child: IconButton(
              key: const ValueKey<String>('debug_controls_button'),
              tooltip: LocaleKeys.tooltipDebug.tr(),
              visualDensity: VisualDensity.compact,
              onPressed: () {
                AppHaptics.selection();
                _openDebugSheet(context, ref);
              },
              icon: Stack(
                clipBehavior: Clip.none,
                children: <Widget>[
                  Icon(
                    Icons.tune_rounded,
                    size: 20,
                    color: hasDebugOverride
                        ? colors.primary
                        : colors.textSecondary,
                  ),
                  if (hasDebugOverride)
                    Positioned(
                      top: -2,
                      right: -2,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: colors.danger,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: asyncBoard.when(
        loading: () => const NoticeSkeletonList(),
        error: (_, _) => NoticeErrorView(
          onRetry: () {
            AppHaptics.light();
            unawaited(ref.read(noticeBoardProvider.notifier).retry());
          },
        ),
        data: (boardState) => _NoticesBoardBody(
          boardState: boardState,
          onAttachmentTap: (url) => unawaited(_openAttachment(context, url)),
        ),
      ),
    );
  }

  void _openDebugSheet(BuildContext context, WidgetRef ref) {
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        builder: (sheetContext) {
          return DebugControlsSheet(
            onRefreshRequested: () {
              AppHaptics.light();
              unawaited(ref.read(noticeBoardProvider.notifier).retry());
            },
            onResetReadsRequested: () {
              unawaited(_resetReadsAndNotify(context, ref));
            },
          );
        },
      ),
    );
  }

  Future<void> _resetReadsAndNotify(BuildContext context, WidgetRef ref) async {
    final succeeded = await ref
        .read(noticeBoardProvider.notifier)
        .resetPersistedReadsAndReload();
    if (!succeeded || !context.mounted) return;
    AppToast.show(
      context,
      message: LocaleKeys.debugResetDone.tr(),
      type: AppToastType.info,
      triggerHaptic: false,
    );
  }

  Future<void> _openAttachment(BuildContext context, String rawUrl) async {
    AppHaptics.light();
    final uri = Uri.tryParse(rawUrl.trim());
    if (uri == null ||
        (uri.scheme != 'https' && uri.scheme != 'http') ||
        !uri.hasAuthority ||
        uri.host.isEmpty) {
      if (!context.mounted) return;
      AppToast.show(
        context,
        message: LocaleKeys.snackbarAttachmentFailed.tr(),
        type: AppToastType.error,
      );
      return;
    }

    var launched = false;
    try {
      launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      launched = false;
    }

    if (!launched && context.mounted) {
      AppToast.show(
        context,
        message: LocaleKeys.snackbarAttachmentFailed.tr(),
        type: AppToastType.error,
      );
    }
  }

  void _handleFeedbackEvent(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedbackEvent event,
  ) {
    final notifier = ref.read(noticeBoardProvider.notifier);

    switch (event) {
      case MarkReadFailedEvent(:final noticeId):
        AppToast.show(
          context,
          message: LocaleKeys.snackbarMarkReadFailed.tr(),
          type: AppToastType.error,
          actionLabel: LocaleKeys.actionRetryCaps.tr(),
          onAction: () => unawaited(
            notifier.retrySingleMutation(id: noticeId, targetRead: true),
          ),
        );
      case MarkUnreadFailedEvent(:final noticeId):
        AppToast.show(
          context,
          message: LocaleKeys.snackbarMarkUnreadFailed.tr(),
          type: AppToastType.error,
          actionLabel: LocaleKeys.actionRetryCaps.tr(),
          onAction: () => unawaited(
            notifier.retrySingleMutation(id: noticeId, targetRead: false),
          ),
        );
      case MarkAllFailedEvent():
        AppToast.show(
          context,
          message: LocaleKeys.snackbarMarkAllFailed.tr(),
          type: AppToastType.error,
          actionLabel: LocaleKeys.actionRetryCaps.tr(),
          onAction: () => unawaited(notifier.markAllAsRead()),
        );
      case SwipedReadEvent(:final noticeId):
        AppToast.show(
          context,
          message: LocaleKeys.snackbarMarkedRead.tr(),
          type: AppToastType.success,
          actionLabel: LocaleKeys.actionUndo.tr(),
          onAction: () => unawaited(
            notifier.setReadStateForUndo(id: noticeId, targetRead: false),
          ),
        );
      case SwipedUnreadEvent(:final noticeId):
        AppToast.show(
          context,
          message: LocaleKeys.snackbarMarkedUnread.tr(),
          type: AppToastType.info,
          actionLabel: LocaleKeys.actionUndo.tr(),
          onAction: () => unawaited(
            notifier.setReadStateForUndo(id: noticeId, targetRead: true),
          ),
        );
      case MarkedAllReadEvent():
        AppToast.show(
          context,
          message: LocaleKeys.snackbarMarkedAllRead.tr(),
          type: AppToastType.success,
        );
    }
  }
}

class _NoticesBoardBody extends ConsumerWidget {
  const _NoticesBoardBody({
    required this.boardState,
    required this.onAttachmentTap,
  });

  final NoticeBoardState boardState;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(noticeBoardProvider.notifier);
    final spacing = context.appSpacing;
    final colors = context.appColors;
    final visible = boardState.visibleNotices;

    if (boardState.isEmptyFromServer) {
      return RefreshIndicator(
        color: colors.primary,
        onRefresh: notifier.refresh,
        child: const NoticeEmptyView(kind: NoticeEmptyKind.noNotices),
      );
    }

    return Column(
      children: <Widget>[
        NoticeFilterBar(
          activeFilter: boardState.filter,
          selectedCategory: boardState.selectedCategory,
          unreadCount: boardState.unreadCount,
          onFilterSelected: (filter) {
            AppHaptics.selection();
            notifier.selectFilter(filter);
          },
          onCategoryToggled: (category) {
            AppHaptics.selection();
            notifier.toggleCategory(category);
          },
        ),
        Expanded(
          child: RefreshIndicator(
            color: colors.primary,
            onRefresh: notifier.refresh,
            child: visible.isEmpty
                ? NoticeEmptyView(
                    kind:
                        boardState.selectedCategory != null &&
                            boardState.hasUnread
                        ? NoticeEmptyKind.noCategoryMatches
                        : boardState.filter == NoticeFilter.unread
                        ? NoticeEmptyKind.allCaughtUp
                        : NoticeEmptyKind.noCategoryMatches,
                  )
                : ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      spacing.md,
                      spacing.xxs,
                      spacing.md,
                      spacing.xl,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => SizedBox(height: spacing.sm),
                    itemBuilder: (context, index) {
                      final notice = visible[index];
                      return NoticeCard(
                        key: ValueKey<String>('notice_item_${notice.id}'),
                        notice: notice,
                        isExpanded: boardState.expandedNoticeId == notice.id,
                        isInFlight:
                            boardState.inFlightNoticeIds.contains(notice.id) ||
                            boardState.isMarkingAll,
                        onTap: () {
                          AppHaptics.light();
                          unawaited(notifier.onNoticeTapped(notice.id));
                        },
                        onSwipeToggle: () {
                          AppHaptics.light();
                          unawaited(notifier.toggleReadBySwipe(notice.id));
                        },
                        onAttachmentTap: onAttachmentTap,
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }
}
