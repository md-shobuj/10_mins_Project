import 'dart:async';

import 'package:flutter/services.dart';

/// Centralized, lightweight haptic feedback helper (zero third-party packages).
/// Safely absorbs platform channel errors on devices without haptic hardware.
abstract final class AppHaptics {
  static void selection() =>
      unawaited(HapticFeedback.selectionClick().catchError((_) {}));

  static void light() =>
      unawaited(HapticFeedback.lightImpact().catchError((_) {}));

  static void medium() =>
      unawaited(HapticFeedback.mediumImpact().catchError((_) {}));
}
