import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/polar_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/polar_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const canvas = StagedHangmanPainter.designSize;

  PolarHangmanPainter polar(
    int stage, {
    HangmanMood mood = HangmanMood.happy,
    PolarDrawingPalette palette = PolarDrawingPalette.light,
    double rolled = 1,
    double opacity = 1,
  }) => PolarHangmanPainter(
    stage: stage,
    palette: palette,
    mood: mood,
    newPieceRolled: rolled,
    newPieceOpacity: opacity,
  );

  List<Invocation> calls(PolarHangmanPainter painter) {
    final recording = TestRecordingCanvas();
    painter.paint(recording, canvas);
    return [for (final call in recording.invocations) call.invocation];
  }

  List<Invocation> drawn(PolarHangmanPainter painter) => [
    for (final call in calls(painter))
      if (call.memberName.toString().contains('draw')) call,
  ];

  test('each miss adds one more piece', () {
    var before = 0;
    for (var stage = 1; stage <= StagedHangmanPainter.stages; stage++) {
      final count = drawn(polar(stage)).length;
      expect(count, greaterThan(before), reason: 'stage $stage');
      before = count;
    }
  });

  test('the twelve pieces stay inside the canvas', () {
    for (final mood in HangmanMood.values) {
      for (final call in calls(
        polar(StagedHangmanPainter.stages, mood: mood),
      )) {
        if (call.memberName != #drawPath) continue;
        final path = call.positionalArguments[0] as Path;
        final paint = call.positionalArguments[1] as Paint;
        final bounds = path.getBounds().inflate(
          paint.style == PaintingStyle.stroke ? paint.strokeWidth / 2 : 0,
        );
        expect(
          (Offset.zero & canvas).expandToInclude(bounds),
          Offset.zero & canvas,
          reason: '$mood $bounds',
        );
      }
    }
  });

  test('a rolling piece comes from the left, turned about its centre', () {
    List<Invocation> turns(double rolled) => [
      for (final call in calls(polar(6, rolled: rolled)))
        if (call.memberName == #rotate) call,
    ];
    // Nothing else turns the canvas.
    expect(turns(1), isEmpty);
    expect(turns(0), hasLength(1));
    expect(
      turns(0).single.positionalArguments.first,
      closeTo(PolarHangmanPainter.rollTurn, 1e-9),
    );
    final moves = [
      for (final call in calls(polar(6, rolled: 0)))
        if (call.memberName == #translate) call.positionalArguments,
    ];
    // About the middle of the head, and from the left.
    expect(moves, contains(equals([136.0, 84.0])));
    expect(moves, contains(equals([-PolarHangmanPainter.rollFrom, 0.0])));
  });

  test('asleep the eyes are closed curves', () {
    int circles(HangmanMood mood) =>
        calls(polar(7, mood: mood))
            .where((c) => c.memberName == #drawCircle)
            .length;

    expect(circles(HangmanMood.happy) - circles(HangmanMood.sleepy), 2);
  });

  test('repaints when the mood, the palette or the arrival change', () {
    expect(polar(3).shouldRepaint(polar(3)), isFalse);
    expect(polar(3).shouldRepaint(polar(3, rolled: 0.5)), isTrue);
    expect(polar(3).shouldRepaint(polar(3, opacity: 0.5)), isTrue);
    expect(polar(3).shouldRepaint(polar(3, mood: HangmanMood.sleepy)), isTrue);
    expect(
      polar(3).shouldRepaint(polar(3, palette: PolarDrawingPalette.dark)),
      isTrue,
    );
  });
}
