import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:notice_101/features/notices/presentation/utils/notice_time_formatter.dart';

/// Notice card supporting:
/// - Non-color unread cues (bold title, "New" pill, unread dot, border weight, semantics)
/// - Smooth in-place expansion (no separate detail screen)
/// - Bonus swipe-to-toggle read/unread with non-destructive snap-back
/// - Bonus attachment chip when the notice carries a validated link
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isInFlight,
    required this.onTap,
    required this.onSwipeToggle,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isInFlight;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggle;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final languageCode = context.locale.languageCode;
    final title = notice.localizedTitle(languageCode);
    final body = notice.localizedBody(languageCode);
    final formattedTime = NoticeTimeFormatter.formatPublishedTime(
      notice.publishedAt,
      languageCode,
    );
    final isUnread = !notice.isRead;

    final semanticLabel =
        (isUnread
                ? LocaleKeys.semanticUnreadNotice
                : LocaleKeys.semanticReadNotice)
            .tr(namedArgs: <String, String>{'title': title});
    final semanticHint =
        (isExpanded
                ? LocaleKeys.semanticExpanded
                : LocaleKeys.semanticCollapsed)
            .tr();

    return Semantics(
      button: true,
      label: semanticLabel,
      value: semanticHint,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(spacing.radiusMd),
        child: Dismissible(
          key: ValueKey<String>('dismissible_${notice.id}'),
          direction: DismissDirection.horizontal,
          confirmDismiss: (_) async {
            if (!isInFlight) {
              onSwipeToggle();
            }
            return false;
          },
          background: _SwipeActionBackground(
            isUnread: isUnread,
            alignment: Alignment.centerLeft,
          ),
          secondaryBackground: _SwipeActionBackground(
            isUnread: isUnread,
            alignment: Alignment.centerRight,
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            decoration: BoxDecoration(
              color: isUnread ? colors.cardUnread : colors.cardRead,
              borderRadius: BorderRadius.circular(spacing.radiusMd),
              border: Border.all(
                color: isUnread ? colors.borderUnread : colors.borderRead,
                width: isUnread ? spacing.borderAccent : spacing.borderThin,
              ),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                key: ValueKey<String>('notice_card_${notice.id}'),
                onTap: onTap,
                borderRadius: BorderRadius.circular(spacing.radiusMd),
                child: Padding(
                  padding: EdgeInsets.all(spacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          _NoticeCategoryIcon(
                            category: notice.category,
                            isUnread: isUnread,
                          ),
                          SizedBox(width: spacing.sm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                ExcludeSemantics(
                                  child: Text(
                                    title,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          color: isUnread
                                              ? colors.textPrimary
                                              : colors.textMuted,
                                          fontWeight: isUnread
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                        ),
                                  ),
                                ),
                                SizedBox(height: spacing.xxs),
                                Text(
                                  '$formattedTime · ${notice.category.labelKey.tr()}',
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: isUnread
                                            ? colors.textSecondary
                                            : colors.textMuted,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(width: spacing.xs),
                          _NoticeTrailingIndicator(
                            noticeId: notice.id,
                            isUnread: isUnread,
                            isExpanded: isExpanded,
                          ),
                        ],
                      ),
                      AnimatedCrossFade(
                        firstChild: const SizedBox.shrink(),
                        secondChild: _ExpandedNoticeContent(
                          notice: notice,
                          body: body,
                          languageCode: languageCode,
                          onAttachmentTap: onAttachmentTap,
                        ),
                        crossFadeState: isExpanded
                            ? CrossFadeState.showSecond
                            : CrossFadeState.showFirst,
                        duration: const Duration(milliseconds: 220),
                        sizeCurve: Curves.easeOutCubic,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NoticeCategoryIcon extends StatelessWidget {
  const _NoticeCategoryIcon({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    final iconData = switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.article_rounded,
    };

    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        Container(
          width: spacing.iconTileSize,
          height: spacing.iconTileSize,
          decoration: BoxDecoration(
            color: isUnread ? colors.iconTileUnread : colors.iconTileRead,
            borderRadius: BorderRadius.circular(spacing.radiusSm),
          ),
          child: Icon(
            iconData,
            size: 22,
            color: isUnread ? colors.primary : colors.textMuted,
          ),
        ),
        if (isUnread)
          Positioned(
            top: -2,
            right: -2,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: colors.primary,
                shape: BoxShape.circle,
                border: Border.all(color: colors.cardUnread, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

class _NoticeTrailingIndicator extends StatelessWidget {
  const _NoticeTrailingIndicator({
    required this.noticeId,
    required this.isUnread,
    required this.isExpanded,
  });

  final String noticeId;
  final bool isUnread;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        if (isUnread)
          Container(
            key: ValueKey<String>('new_badge_$noticeId'),
            padding: EdgeInsets.symmetric(horizontal: spacing.xs, vertical: 2),
            decoration: BoxDecoration(
              color: colors.primarySoft,
              borderRadius: BorderRadius.circular(spacing.radiusPill),
              border: Border.all(
                color: colors.borderUnread,
                width: spacing.borderThin,
              ),
            ),
            child: Text(
              LocaleKeys.badgeNew.tr(),
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        SizedBox(height: isUnread ? spacing.xxs : 0),
        AnimatedRotation(
          turns: isExpanded ? 0.5 : 0,
          duration: const Duration(milliseconds: 200),
          child: Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 20,
            color: isUnread ? colors.textSecondary : colors.textMuted,
          ),
        ),
      ],
    );
  }
}

class _ExpandedNoticeContent extends StatelessWidget {
  const _ExpandedNoticeContent({
    required this.notice,
    required this.body,
    required this.languageCode,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final String body;
  final String languageCode;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final attachmentLabel = notice.localizedAttachmentLabel(languageCode);
    final attachmentUrl = notice.attachmentUrl;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Divider(),
        Text(
          body,
          key: ValueKey<String>('notice_body_${notice.id}'),
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: colors.textPrimary),
        ),
        if (notice.hasAttachment &&
            attachmentLabel != null &&
            attachmentUrl != null) ...<Widget>[
          SizedBox(height: spacing.sm),
          Material(
            color: colors.primarySoft,
            borderRadius: BorderRadius.circular(spacing.radiusPill),
            child: InkWell(
              key: ValueKey<String>('attachment_chip_${notice.id}'),
              onTap: () => onAttachmentTap(attachmentUrl),
              borderRadius: BorderRadius.circular(spacing.radiusPill),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.sm,
                  vertical: spacing.xs,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Icon(
                      Icons.attach_file_rounded,
                      size: 16,
                      color: colors.primary,
                    ),
                    SizedBox(width: spacing.xxs + 2),
                    Flexible(
                      child: Text(
                        attachmentLabel,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(
                              color: colors.primary,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    SizedBox(width: spacing.xxs),
                    Icon(
                      Icons.open_in_new_rounded,
                      size: 14,
                      color: colors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.isUnread,
    required this.alignment,
  });

  final bool isUnread;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.lg),
      color: isUnread ? colors.swipeReadBg : colors.swipeUnreadBg,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            isUnread
                ? Icons.mark_email_read_rounded
                : Icons.mark_email_unread_rounded,
            color: colors.onSwipe,
            size: 20,
          ),
          SizedBox(width: spacing.xs),
          Text(
            (isUnread ? LocaleKeys.swipeMarkRead : LocaleKeys.swipeMarkUnread)
                .tr(),
            style: Theme.of(
              context,
            ).textTheme.labelLarge?.copyWith(color: colors.onSwipe),
          ),
        ],
      ),
    );
  }
}
