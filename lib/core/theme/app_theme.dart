import 'package:flutter/material.dart';
import 'package:notice_101/core/theme/app_colors_extension.dart';
import 'package:notice_101/core/theme/app_spacing_extension.dart';

abstract final class AppTheme {
  static final ThemeData _lightTheme = _build(
    brightness: Brightness.light,
    colors: AppColorsExtension.light,
    spacing: AppSpacingExtension.standard,
  );

  static final ThemeData _darkTheme = _build(
    brightness: Brightness.dark,
    colors: AppColorsExtension.dark,
    spacing: AppSpacingExtension.standard,
  );

  static ThemeData light() => _lightTheme;

  static ThemeData dark() => _darkTheme;

  static ThemeData _build({
    required Brightness brightness,
    required AppColorsExtension colors,
    required AppSpacingExtension spacing,
  }) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.primary,
      brightness: brightness,
      primary: colors.primary,
      onPrimary: colors.onAccent,
      surface: colors.scaffoldBg,
      onSurface: colors.textPrimary,
      error: colors.danger,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.scaffoldBg,
      extensions: <ThemeExtension<Object?>>[colors, spacing],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.scaffoldBg,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: colors.textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      textTheme: TextTheme(
        titleLarge: TextStyle(
          color: colors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w700,
          height: 1.25,
        ),
        titleMedium: TextStyle(
          color: colors.textPrimary,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          height: 1.3,
        ),
        bodyLarge: TextStyle(
          color: colors.textPrimary,
          fontSize: 15,
          fontWeight: FontWeight.w400,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          color: colors.textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 1.45,
        ),
        labelLarge: TextStyle(
          color: colors.primary,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
        labelMedium: TextStyle(
          color: colors.textSecondary,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        labelSmall: TextStyle(
          color: colors.textMuted,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colors.primary,
          foregroundColor: colors.onAccent,
          padding: EdgeInsets.symmetric(
            horizontal: spacing.xl,
            vertical: spacing.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.radiusPill),
          ),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.primary,
          side: BorderSide(
            color: colors.borderUnread,
            width: spacing.borderThin,
          ),
          padding: EdgeInsets.symmetric(
            horizontal: spacing.lg,
            vertical: spacing.sm,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.radiusPill),
          ),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.primary,
          padding: EdgeInsets.symmetric(
            horizontal: spacing.xs,
            vertical: spacing.xxs,
          ),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.snackbarBg,
        contentTextStyle: TextStyle(
          color: colors.snackbarFg,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: colors.snackbarAction,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(spacing.radiusMd),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.borderRead,
        thickness: spacing.borderThin,
        space: spacing.md,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.cardUnread,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(spacing.radiusLg),
          ),
        ),
      ),
    );
  }
}

extension AppThemeContextExtension on BuildContext {
  AppColorsExtension get appColors =>
      Theme.of(this).extension<AppColorsExtension>() ??
      AppColorsExtension.light;

  AppSpacingExtension get appSpacing =>
      Theme.of(this).extension<AppSpacingExtension>() ??
      AppSpacingExtension.standard;
}
