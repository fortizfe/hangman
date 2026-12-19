import 'package:flutter/animation.dart';

/// Durations and curves; nothing outside the theme hardcodes motion.
abstract final class MotionTokens {
  static const Duration press = Duration(milliseconds: 120);
  static const Curve pressCurve = Curves.easeOut;
  static const double pressedScale = 0.97;
  static const double pressedOpacity = 0.7;

  /// Cross-fade for state changes (letters revealed, drawing stages).
  static const Duration fade = Duration(milliseconds: 200);

  /// A new drawing piece snapping into place after a miss: short, with a
  /// slight bounce because the miss carries momentum.
  static final SpringDescription blockSnap =
      SpringDescription.withDurationAndBounce(
        duration: const Duration(milliseconds: 350),
        bounce: 0.3,
      );

  /// The same new piece with reduced motion: a fade, no movement.
  static const Duration blockFade = fade;

  /// One-off celebration (winner confetti).
  static const Duration celebration = Duration(milliseconds: 1500);
  static const Curve celebrationCurve = Curves.easeOut;
}
