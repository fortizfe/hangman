import 'package:flutter/animation.dart';

/// Durations and curves; nothing outside the theme hardcodes motion.
abstract final class MotionTokens {
  static const Duration press = Duration(milliseconds: 120);
  static const Curve pressCurve = Curves.easeOut;
  static const double pressedOpacity = 0.7;

  /// Cross-fade for state changes (letters revealed, a new drawing piece
  /// with reduced motion).
  static const Duration fade = Duration(milliseconds: 200);

  /// A new drawing piece snapping into place after a miss: short, with a
  /// slight bounce because the miss carries momentum.
  static final SpringDescription blockSnap =
      SpringDescription.withDurationAndBounce(
        duration: const Duration(milliseconds: 350),
        bounce: 0.3,
      );

  /// A new piece swaying into place from where it hangs: enough bounce to be
  /// seen go past it.
  static final SpringDescription swing =
      SpringDescription.withDurationAndBounce(
        duration: const Duration(milliseconds: 600),
        bounce: 0.6,
      );

  /// A new piece rolling in over the snow or inflating under the tent.
  static const Duration arrive = Duration(milliseconds: 450);
  static const Curve arriveCurve = Curves.easeOut;

  /// A new hand-drawn piece being drawn after a miss.
  static const Duration draw = Duration(milliseconds: 500);
  static const Curve drawCurve = Curves.fastOutSlowIn;

  /// A new pixel-art piece coming down, one step at a time.
  static const Duration hop = Duration(milliseconds: 240);
  static const int hopSteps = 4;

  /// A new piece floating up into place under the sea.
  static const Duration rise = Duration(milliseconds: 700);
  static const Curve riseCurve = Cubic(0.22, 1, 0.36, 1);

  /// One-off celebration (winner confetti).
  static const Duration celebration = Duration(milliseconds: 1500);
  static const Curve celebrationCurve = Curves.easeOut;
}
