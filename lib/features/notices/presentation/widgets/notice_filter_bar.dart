import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_101/core/l10n/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/enums/notice_category.dart';
import 'package:notice_101/features/notices/domain/enums/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/utils/notice_time_formatter.dart';

/// Filter chips matching the wireframe: All, Unread (with live unread count
/// badge), and bonus category filter chips (Exams, Classes, General).
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.activeFilter,
    required this.selectedCategory,
    required this.unreadCount,
    required this.onFilterSelected,
    required this.onCategoryToggled,
  });

  final NoticeFilter activeFilter;
  final NoticeCategory? selectedCategory;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onFilterSelected;
  final ValueChanged<NoticeCategory> onCategoryToggled;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;
    final languageCode = context.locale.languageCode;
    final isAllActive =
        activeFilter == NoticeFilter.all && selectedCategory == null;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.md,
        spacing.xs,
        spacing.md,
        spacing.sm,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Wrap(
          spacing: spacing.xs,
          runSpacing: spacing.xs,
          children: <Widget>[
            _NoticePillChip(
              key: const ValueKey<String>('filter_chip_all'),
              label: NoticeFilter.all.labelKey.tr(),
              selected: isAllActive,
              onTap: () => onFilterSelected(NoticeFilter.all),
            ),
            Semantics(
              label: LocaleKeys.semanticUnreadCount.tr(
                namedArgs: <String, String>{
                  'count': NoticeTimeFormatter.localizeNumber(
                    unreadCount,
                    languageCode,
                  ),
                },
              ),
              child: _NoticePillChip(
                key: const ValueKey<String>('filter_chip_unread'),
                label: NoticeFilter.unread.labelKey.tr(),
                selected: activeFilter == NoticeFilter.unread,
                badgeText: unreadCount > 0
                    ? NoticeTimeFormatter.localizeNumber(
                        unreadCount,
                        languageCode,
                      )
                    : null,
                onTap: () => onFilterSelected(NoticeFilter.unread),
              ),
            ),
            for (final category in NoticeCategory.values)
              _NoticePillChip(
                key: ValueKey<String>('category_chip_${category.apiValue}'),
                label: category.labelKey.tr(),
                selected: selectedCategory == category,
                onTap: () => onCategoryToggled(category),
              ),
          ],
        ),
      ),
    );
  }
}

class _NoticePillChip extends StatelessWidget {
  const _NoticePillChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeText,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? badgeText;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    final backgroundColor = selected ? colors.primary : colors.chipInactiveBg;
    final borderColor = selected ? colors.primary : colors.chipInactiveBorder;
    final foregroundColor = selected ? colors.onAccent : colors.textSecondary;

    return Material(
      color: backgroundColor,
      shape: StadiumBorder(
        side: BorderSide(color: borderColor, width: spacing.borderThin),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.sm + spacing.xxs,
            vertical: spacing.xs,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: foregroundColor,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
              if (badgeText != null) ...<Widget>[
                SizedBox(width: spacing.xxs + 2),
                Container(
                  key: const ValueKey<String>('unread_count_badge'),
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.xxs + 2,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? colors.onAccent.withValues(alpha: 0.22)
                        : colors.primarySoft,
                    borderRadius: BorderRadius.circular(spacing.radiusPill),
                  ),
                  child: Text(
                    badgeText!,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: selected ? colors.onAccent : colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
