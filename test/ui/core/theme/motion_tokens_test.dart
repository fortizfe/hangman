import 'package:flutter/physics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/motion_tokens.dart';

void main() {
  test('a block snaps into place with a short, slight bounce', () {
    final snap = SpringSimulation(MotionTokens.blockSnap, 0, 1, 0);
    final peak = [for (var ms = 0; ms <= 600; ms += 5) snap.x(ms / 1000)]
        .reduce((a, b) => a > b ? a : b);

    // Overshoots a little (the bounce), never wildly.
    expect(peak, greaterThan(1.01));
    expect(peak, lessThan(1.2));
    // Settled in well under half a second.
    expect((snap.x(0.45) - 1).abs(), lessThan(0.02));
  });

  test('with reduced motion the block fades in as fast as other changes', () {
    expect(MotionTokens.blockFade, MotionTokens.fade);
  });
}
