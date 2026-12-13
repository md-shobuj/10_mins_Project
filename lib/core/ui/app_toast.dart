import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/ui/app_haptics.dart';

enum AppToastType { success, info, error }

/// Production-grade floating toast/snackbar helper styled exclusively from
/// [AppColorsExtension] and [AppSpacingExtension]. Safely guards mounted state
/// and replaces any active toast so notifications never stack up.
abstract final class AppToast {
  static void show(
    BuildContext context, {
    required String message,
    AppToastType type = AppToastType.info,
    String? actionLabel,
    VoidCallback? onAction,
    Duration duration = const Duration(seconds: 4),
    bool triggerHaptic = true,
  }) {
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    if (triggerHaptic) {
      switch (type) {
        case AppToastType.error:
          AppHaptics.medium();
        case AppToastType.success:
          AppHaptics.light();
        case AppToastType.info:
          AppHaptics.selection();
      }
    }

    final colors = context.appColors;
    final spacing = context.appSpacing;

    final (iconData, iconColor) = switch (type) {
      AppToastType.success => (Icons.check_circle_rounded, colors.primary),
      AppToastType.error => (Icons.error_outline_rounded, colors.danger),
      AppToastType.info => (Icons.info_outline_rounded, colors.snackbarAction),
    };

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: duration,
          backgroundColor: colors.snackbarBg,
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.fromLTRB(spacing.md, 0, spacing.md, spacing.md),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.radiusMd),
          ),
          content: Row(
            children: <Widget>[
              Icon(iconData, size: 18, color: iconColor),
              SizedBox(width: spacing.xs),
              Expanded(
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: colors.snackbarFg,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          action: actionLabel != null && onAction != null
              ? SnackBarAction(
                  label: actionLabel,
                  textColor: colors.snackbarAction,
                  onPressed: () {
                    AppHaptics.selection();
                    onAction();
                  },
                )
              : null,
        ),
      );
  }
}
