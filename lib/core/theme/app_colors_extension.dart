import 'package:flutter/material.dart';

/// Semantic color tokens for Notice 101 derived from the calm teal palette:
/// `#0891B2` (primary), `#E6F6FA` (soft tint), `#0F2530` (deep ink),
/// and `#E5484D` (error accent).
@immutable
final class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.primary,
    required this.primarySoft,
    required this.scaffoldBg,
    required this.cardUnread,
    required this.cardRead,
    required this.borderUnread,
    required this.borderRead,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.danger,
    required this.dangerSoft,
    required this.snackbarBg,
    required this.snackbarFg,
    required this.snackbarAction,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.iconTileUnread,
    required this.iconTileRead,
    required this.chipInactiveBg,
    required this.chipInactiveBorder,
    required this.swipeReadBg,
    required this.swipeUnreadBg,
    required this.onSwipe,
    required this.onAccent,
  });

  final Color primary;
  final Color primarySoft;
  final Color scaffoldBg;
  final Color cardUnread;
  final Color cardRead;
  final Color borderUnread;
  final Color borderRead;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color danger;
  final Color dangerSoft;
  final Color snackbarBg;
  final Color snackbarFg;
  final Color snackbarAction;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color iconTileUnread;
  final Color iconTileRead;
  final Color chipInactiveBg;
  final Color chipInactiveBorder;
  final Color swipeReadBg;
  final Color swipeUnreadBg;
  final Color onSwipe;
  final Color onAccent;

  static const AppColorsExtension light = AppColorsExtension(
    primary: Color(0xFF0891B2),
    primarySoft: Color(0xFFE6F6FA),
    scaffoldBg: Color(0xFFF8FBFD),
    cardUnread: Color(0xFFFFFFFF),
    cardRead: Color(0xFFF3F7F9),
    borderUnread: Color(0xFFB3E1EC),
    borderRead: Color(0xFFE2ECF0),
    textPrimary: Color(0xFF0F2530),
    textSecondary: Color(0xFF47606D),
    textMuted: Color(0xFF7D939E),
    danger: Color(0xFFE5484D),
    dangerSoft: Color(0xFFFCEBEB),
    snackbarBg: Color(0xFF0F2530),
    snackbarFg: Color(0xFFFFFFFF),
    snackbarAction: Color(0xFF38BDF8),
    skeletonBase: Color(0xFFE2EBEF),
    skeletonHighlight: Color(0xFFF2F7F9),
    iconTileUnread: Color(0xFFE6F6FA),
    iconTileRead: Color(0xFFEBF1F4),
    chipInactiveBg: Color(0xFFFFFFFF),
    chipInactiveBorder: Color(0xFFD0DFE5),
    swipeReadBg: Color(0xFF0891B2),
    swipeUnreadBg: Color(0xFF475569),
    onSwipe: Color(0xFFFFFFFF),
    onAccent: Color(0xFFFFFFFF),
  );

  static const AppColorsExtension dark = AppColorsExtension(
    primary: Color(0xFF22B8CF),
    primarySoft: Color(0xFF123440),
    scaffoldBg: Color(0xFF0A141A),
    cardUnread: Color(0xFF13242E),
    cardRead: Color(0xFF0E1A22),
    borderUnread: Color(0xFF1E5263),
    borderRead: Color(0xFF1C2E38),
    textPrimary: Color(0xFFF0F7FA),
    textSecondary: Color(0xFFA2BAC6),
    textMuted: Color(0xFF6B8491),
    danger: Color(0xFFF26D71),
    dangerSoft: Color(0xFF381A1F),
    snackbarBg: Color(0xFF1B3544),
    snackbarFg: Color(0xFFF0F7FA),
    snackbarAction: Color(0xFF56CCF2),
    skeletonBase: Color(0xFF192B35),
    skeletonHighlight: Color(0xFF243D4B),
    iconTileUnread: Color(0xFF163A47),
    iconTileRead: Color(0xFF14242D),
    chipInactiveBg: Color(0xFF12222B),
    chipInactiveBorder: Color(0xFF253D4A),
    swipeReadBg: Color(0xFF0E7490),
    swipeUnreadBg: Color(0xFF334155),
    onSwipe: Color(0xFFF0F7FA),
    onAccent: Color(0xFF06161C),
  );

  @override
  AppColorsExtension copyWith({
    Color? primary,
    Color? primarySoft,
    Color? scaffoldBg,
    Color? cardUnread,
    Color? cardRead,
    Color? borderUnread,
    Color? borderRead,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? danger,
    Color? dangerSoft,
    Color? snackbarBg,
    Color? snackbarFg,
    Color? snackbarAction,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? iconTileUnread,
    Color? iconTileRead,
    Color? chipInactiveBg,
    Color? chipInactiveBorder,
    Color? swipeReadBg,
    Color? swipeUnreadBg,
    Color? onSwipe,
    Color? onAccent,
  }) {
    return AppColorsExtension(
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      cardUnread: cardUnread ?? this.cardUnread,
      cardRead: cardRead ?? this.cardRead,
      borderUnread: borderUnread ?? this.borderUnread,
      borderRead: borderRead ?? this.borderRead,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarFg: snackbarFg ?? this.snackbarFg,
      snackbarAction: snackbarAction ?? this.snackbarAction,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      iconTileUnread: iconTileUnread ?? this.iconTileUnread,
      iconTileRead: iconTileRead ?? this.iconTileRead,
      chipInactiveBg: chipInactiveBg ?? this.chipInactiveBg,
      chipInactiveBorder: chipInactiveBorder ?? this.chipInactiveBorder,
      swipeReadBg: swipeReadBg ?? this.swipeReadBg,
      swipeUnreadBg: swipeUnreadBg ?? this.swipeUnreadBg,
      onSwipe: onSwipe ?? this.onSwipe,
      onAccent: onAccent ?? this.onAccent,
    );
  }

  @override
  AppColorsExtension lerp(ThemeExtension<AppColorsExtension>? other, double t) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t) ?? primarySoft,
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t) ?? scaffoldBg,
      cardUnread: Color.lerp(cardUnread, other.cardUnread, t) ?? cardUnread,
      cardRead: Color.lerp(cardRead, other.cardRead, t) ?? cardRead,
      borderUnread:
          Color.lerp(borderUnread, other.borderUnread, t) ?? borderUnread,
      borderRead: Color.lerp(borderRead, other.borderRead, t) ?? borderRead,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t) ?? textPrimary,
      textSecondary:
          Color.lerp(textSecondary, other.textSecondary, t) ?? textSecondary,
      textMuted: Color.lerp(textMuted, other.textMuted, t) ?? textMuted,
      danger: Color.lerp(danger, other.danger, t) ?? danger,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t) ?? dangerSoft,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t) ?? snackbarBg,
      snackbarFg: Color.lerp(snackbarFg, other.snackbarFg, t) ?? snackbarFg,
      snackbarAction:
          Color.lerp(snackbarAction, other.snackbarAction, t) ?? snackbarAction,
      skeletonBase:
          Color.lerp(skeletonBase, other.skeletonBase, t) ?? skeletonBase,
      skeletonHighlight:
          Color.lerp(skeletonHighlight, other.skeletonHighlight, t) ??
          skeletonHighlight,
      iconTileUnread:
          Color.lerp(iconTileUnread, other.iconTileUnread, t) ?? iconTileUnread,
      iconTileRead:
          Color.lerp(iconTileRead, other.iconTileRead, t) ?? iconTileRead,
      chipInactiveBg:
          Color.lerp(chipInactiveBg, other.chipInactiveBg, t) ?? chipInactiveBg,
      chipInactiveBorder:
          Color.lerp(chipInactiveBorder, other.chipInactiveBorder, t) ??
          chipInactiveBorder,
      swipeReadBg: Color.lerp(swipeReadBg, other.swipeReadBg, t) ?? swipeReadBg,
      swipeUnreadBg:
          Color.lerp(swipeUnreadBg, other.swipeUnreadBg, t) ?? swipeUnreadBg,
      onSwipe: Color.lerp(onSwipe, other.onSwipe, t) ?? onSwipe,
      onAccent: Color.lerp(onAccent, other.onAccent, t) ?? onAccent,
    );
  }
}
