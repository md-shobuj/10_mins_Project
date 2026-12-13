import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

/// Consistent spacing, radius, and sizing tokens exposed through [ThemeData].
@immutable
final class AppSpacingExtension extends ThemeExtension<AppSpacingExtension> {
  const AppSpacingExtension({
    this.xxs = 4,
    this.xs = 8,
    this.sm = 12,
    this.md = 16,
    this.lg = 20,
    this.xl = 24,
    this.xxl = 32,
    this.radiusSm = 8,
    this.radiusMd = 14,
    this.radiusLg = 20,
    this.radiusPill = 999,
    this.iconTileSize = 44,
    this.statusIllustrationSize = 80,
    this.borderThin = 1,
    this.borderAccent = 1.5,
  });

  final double xxs;
  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;
  final double xxl;
  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusPill;
  final double iconTileSize;
  final double statusIllustrationSize;
  final double borderThin;
  final double borderAccent;

  static const AppSpacingExtension standard = AppSpacingExtension();

  @override
  AppSpacingExtension copyWith({
    double? xxs,
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? xxl,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusPill,
    double? iconTileSize,
    double? statusIllustrationSize,
    double? borderThin,
    double? borderAccent,
  }) {
    return AppSpacingExtension(
      xxs: xxs ?? this.xxs,
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      xxl: xxl ?? this.xxl,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusPill: radiusPill ?? this.radiusPill,
      iconTileSize: iconTileSize ?? this.iconTileSize,
      statusIllustrationSize:
          statusIllustrationSize ?? this.statusIllustrationSize,
      borderThin: borderThin ?? this.borderThin,
      borderAccent: borderAccent ?? this.borderAccent,
    );
  }

  @override
  AppSpacingExtension lerp(
    ThemeExtension<AppSpacingExtension>? other,
    double t,
  ) {
    if (other is! AppSpacingExtension) return this;
    return AppSpacingExtension(
      xxs: lerpDouble(xxs, other.xxs, t) ?? xxs,
      xs: lerpDouble(xs, other.xs, t) ?? xs,
      sm: lerpDouble(sm, other.sm, t) ?? sm,
      md: lerpDouble(md, other.md, t) ?? md,
      lg: lerpDouble(lg, other.lg, t) ?? lg,
      xl: lerpDouble(xl, other.xl, t) ?? xl,
      xxl: lerpDouble(xxl, other.xxl, t) ?? xxl,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t) ?? radiusSm,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t) ?? radiusMd,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t) ?? radiusLg,
      radiusPill: lerpDouble(radiusPill, other.radiusPill, t) ?? radiusPill,
      iconTileSize:
          lerpDouble(iconTileSize, other.iconTileSize, t) ?? iconTileSize,
      statusIllustrationSize:
          lerpDouble(statusIllustrationSize, other.statusIllustrationSize, t) ??
          statusIllustrationSize,
      borderThin: lerpDouble(borderThin, other.borderThin, t) ?? borderThin,
      borderAccent:
          lerpDouble(borderAccent, other.borderAccent, t) ?? borderAccent,
    );
  }
}
