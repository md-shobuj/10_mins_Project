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
      expect(AppTheme.light(), same(AppTheme.light()));
      expect(AppTheme.dark(), same(AppTheme.dark()));

      // Verify Dark Mode swipe text/icon meets WCAG AA contrast (>= 4.5:1)
      // against both swipeReadBg and swipeUnreadBg.
      double contrastRatio(Color fg, Color bg) {
        final l1 = fg.computeLuminance();
        final l2 = bg.computeLuminance();
        final lighter = l1 > l2 ? l1 : l2;
        final darker = l1 > l2 ? l2 : l1;
        return (lighter + 0.05) / (darker + 0.05);
      }

      expect(
        contrastRatio(colors!.onSwipe, colors.swipeReadBg),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        contrastRatio(colors.onSwipe, colors.swipeUnreadBg),
        greaterThanOrEqualTo(4.5),
      );
    });
  });
}
