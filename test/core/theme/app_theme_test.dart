import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/theme/app_colors_extension.dart';
import 'package:notice_101/core/theme/app_spacing_extension.dart';
import 'package:notice_101/core/theme/app_theme.dart';

void main() {
  group('AppTheme & ThemeExtensions', () {
    test('light theme exposes the exact suggested Notice 101 palette', () {
      final theme = AppTheme.light();
      final colors = theme.extension<AppColorsExtension>();
      final spacing = theme.extension<AppSpacingExtension>();

      expect(theme.brightness, Brightness.light);
      expect(colors, isNotNull);
      expect(spacing, isNotNull);
      expect(colors!.primary, const Color(0xFF0891B2));
      expect(colors.primarySoft, const Color(0xFFE6F6FA));
      expect(colors.textPrimary, const Color(0xFF0F2530));
      expect(colors.danger, const Color(0xFFE5484D));
    });

    test('dark theme exposes dark extensions and supports smooth lerping', () {
      final dark = AppTheme.dark();
      final colors = dark.extension<AppColorsExtension>();
      final spacing = dark.extension<AppSpacingExtension>();

      expect(dark.brightness, Brightness.dark);
      expect(colors, isNotNull);
      expect(spacing, isNotNull);

      final midColors = AppColorsExtension.light.lerp(colors, 0.5);
      final copiedSpacing = spacing!.copyWith(md: 20);
      final midSpacing = spacing.lerp(copiedSpacing, 0.5);

      expect(midColors.primary, isNotNull);
      expect(midSpacing.md, 18);
    });
  });
}
