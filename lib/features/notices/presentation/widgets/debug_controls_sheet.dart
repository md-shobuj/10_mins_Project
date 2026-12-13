import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/debug/mock_debug_controller.dart';
import 'package:notice_101/core/l10n/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/theme_mode_provider.dart';
import 'package:notice_101/core/ui/app_haptics.dart';

/// Preferences (Language & Light/Dark mode) and deterministic Mock API controls
/// so reviewers can verify every state cleanly without cluttering the AppBar.
class DebugControlsSheet extends ConsumerWidget {
  const DebugControlsSheet({
    super.key,
    required this.onRefreshRequested,
    required this.onResetReadsRequested,
  });

  final VoidCallback onRefreshRequested;
  final VoidCallback onResetReadsRequested;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final debugState = ref.watch(mockDebugControllerProvider);
    final debugNotifier = ref.read(mockDebugControllerProvider.notifier);
    final themeMode = ref.watch(appThemeModeProvider);
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;
    final isBangla = context.locale.languageCode == 'bn';

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          spacing.lg,
          spacing.sm,
          spacing.lg,
          spacing.lg,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: colors.borderRead,
                    borderRadius: BorderRadius.circular(spacing.radiusPill),
                  ),
                ),
              ),
              SizedBox(height: spacing.md),
              Text(
                LocaleKeys.debugSheetTitle.tr(),
                style: textTheme.titleLarge,
              ),
              SizedBox(height: spacing.xxs),
              Text(
                LocaleKeys.debugSheetSubtitle.tr(),
                style: textTheme.bodyMedium,
              ),
              SizedBox(height: spacing.md),
              Text(
                LocaleKeys.debugSectionPreferences.tr(),
                style: textTheme.labelLarge,
              ),
              SizedBox(height: spacing.xs),
              Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      LocaleKeys.prefLanguageLabel.tr(),
                      style: textTheme.bodyLarge,
                    ),
                  ),
                  FilledButton.tonal(
                    key: const ValueKey<String>('language_toggle_button'),
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.primarySoft,
                      foregroundColor: colors.primary,
                      side: BorderSide(
                        color: colors.borderUnread,
                        width: spacing.borderThin,
                      ),
                    ),
                    onPressed: () {
                      AppHaptics.selection();
                      unawaited(
                        context.setLocale(
                          isBangla ? const Locale('en') : const Locale('bn'),
                        ),
                      );
                    },
                    child: Text(LocaleKeys.langSwitchLabel.tr()),
                  ),
                ],
              ),
              SwitchListTile.adaptive(
                key: const ValueKey<String>('theme_toggle_button'),
                contentPadding: EdgeInsets.zero,
                activeTrackColor: colors.primary,
                title: Text(LocaleKeys.prefThemeLabel.tr()),
                value: themeMode == ThemeMode.dark,
                onChanged: (_) {
                  AppHaptics.selection();
                  unawaited(ref.read(appThemeModeProvider.notifier).toggle());
                },
              ),
              const Divider(),
              Text(
                LocaleKeys.debugSectionMockApi.tr(),
                style: textTheme.labelLarge,
              ),
              SwitchListTile.adaptive(
                key: const ValueKey<String>('debug_switch_fail_load'),
                contentPadding: EdgeInsets.zero,
                activeTrackColor: colors.primary,
                title: Text(LocaleKeys.debugFailNextLoad.tr()),
                subtitle: Text(LocaleKeys.debugFailNextLoadDesc.tr()),
                value: debugState.failNextLoadOnce,
                onChanged: (value) {
                  AppHaptics.selection();
                  debugNotifier.setFailNextLoadOnce(value);
                },
              ),
              SwitchListTile.adaptive(
                key: const ValueKey<String>('debug_switch_fail_save'),
                contentPadding: EdgeInsets.zero,
                activeTrackColor: colors.primary,
                title: Text(LocaleKeys.debugFailNextSave.tr()),
                subtitle: Text(LocaleKeys.debugFailNextSaveDesc.tr()),
                value: debugState.failNextSaveOnce,
                onChanged: (value) {
                  AppHaptics.selection();
                  debugNotifier.setFailNextSaveOnce(value);
                },
              ),
              SwitchListTile.adaptive(
                key: const ValueKey<String>('debug_switch_force_empty'),
                contentPadding: EdgeInsets.zero,
                activeTrackColor: colors.primary,
                title: Text(LocaleKeys.debugForceEmpty.tr()),
                subtitle: Text(LocaleKeys.debugForceEmptyDesc.tr()),
                value: debugState.forceEmptyOnce,
                onChanged: (value) {
                  AppHaptics.selection();
                  debugNotifier.setForceEmptyOnce(value);
                },
              ),
              SwitchListTile.adaptive(
                key: const ValueKey<String>('debug_switch_delay_5s'),
                contentPadding: EdgeInsets.zero,
                activeTrackColor: colors.primary,
                title: Text(LocaleKeys.debugDelay5s.tr()),
                subtitle: Text(LocaleKeys.debugDelay5sDesc.tr()),
                value: debugState.useSpecFiveSecondDelay,
                onChanged: (value) {
                  AppHaptics.selection();
                  debugNotifier.setUseSpecFiveSecondDelay(value);
                },
              ),
              const Divider(),
              ListTile(
                key: const ValueKey<String>('debug_reset_reads_tile'),
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.restart_alt_rounded, color: colors.danger),
                title: Text(
                  LocaleKeys.debugResetReads.tr(),
                  style: textTheme.bodyLarge?.copyWith(color: colors.danger),
                ),
                subtitle: Text(LocaleKeys.debugResetReadsDesc.tr()),
                onTap: () {
                  AppHaptics.medium();
                  Navigator.of(context).pop();
                  onResetReadsRequested();
                },
              ),
              SizedBox(height: spacing.md),
              Row(
                children: <Widget>[
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        onRefreshRequested();
                      },
                      child: Text(LocaleKeys.debugApplyRefresh.tr()),
                    ),
                  ),
                  SizedBox(width: spacing.sm),
                  Expanded(
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(LocaleKeys.debugClose.tr()),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
