import 'package:flutter/animation.dart';

/// Durations and curves; nothing outside the theme hardcodes motion.
abstract final class MotionTokens {
  static const Duration press = Duration(milliseconds: 120);
  static const Curve pressCurve = Curves.easeOut;
  static const double pressedScale = 0.97;
  static const double pressedOpacity = 0.7;

  /// Cross-fade for state changes (letters revealed, drawing stages).
  static const Duration fade = Duration(milliseconds: 200);

  /// One-off celebration (winner confetti).
  static const Duration celebration = Duration(milliseconds: 1500);
  static const Curve celebrationCurve = Curves.easeOut;
}
