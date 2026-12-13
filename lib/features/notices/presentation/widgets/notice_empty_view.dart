import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme.dart';

enum NoticeEmptyKind { noNotices, allCaughtUp, noCategoryMatches }

/// Centered, scrollable empty view supporting pull-to-refresh across all empty
/// states: server empty ("No notices yet"), Unread empty ("You're all caught up"),
/// and category filter with zero matches.
class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({super.key, required this.kind});

  final NoticeEmptyKind kind;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;

    final (icon, titleKey, subtitleKey) = switch (kind) {
      NoticeEmptyKind.noNotices => (
        Icons.campaign_rounded,
        LocaleKeys.emptyTitle,
        LocaleKeys.emptySubtitle,
      ),
      NoticeEmptyKind.allCaughtUp => (
        Icons.check_circle_outline_rounded,
        LocaleKeys.emptyUnreadTitle,
        LocaleKeys.emptyUnreadSubtitle,
      ),
      NoticeEmptyKind.noCategoryMatches => (
        Icons.filter_list_off_rounded,
        LocaleKeys.emptyCategoryTitle,
        LocaleKeys.emptyCategorySubtitle,
      ),
    };

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xxl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: spacing.statusIllustrationSize,
                      height: spacing.statusIllustrationSize,
                      decoration: BoxDecoration(
                        color: colors.primarySoft,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 36, color: colors.primary),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      titleKey.tr(),
                      style: textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: spacing.xs),
                    Text(
                      subtitleKey.tr(),
                      style: textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
