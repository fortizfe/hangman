import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/jungle_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/jungle_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const canvas = StagedHangmanPainter.designSize;

  JungleHangmanPainter jungle(
    int stage, {
    HangmanMood mood = HangmanMood.happy,
    JungleDrawingPalette palette = JungleDrawingPalette.light,
    double swung = 1,
  }) => JungleHangmanPainter(
    stage: stage,
    palette: palette,
    mood: mood,
    newPieceSwung: swung,
  );

  List<Invocation> calls(JungleHangmanPainter painter) {
    final recording = TestRecordingCanvas();
    painter.paint(recording, canvas);
    return [for (final call in recording.invocations) call.invocation];
  }

  List<Invocation> drawn(JungleHangmanPainter painter) => [
    for (final call in calls(painter))
      if (call.memberName.toString().contains('draw')) call,
  ];

  test('each miss adds one more piece', () {
    var before = 0;
    for (var stage = 1; stage <= StagedHangmanPainter.stages; stage++) {
      final count = drawn(jungle(stage)).length;
      expect(count, greaterThan(before), reason: 'stage $stage');
      before = count;
    }
  });

  test('the twelve pieces stay inside the canvas', () {
    for (final mood in HangmanMood.values) {
      for (final call in calls(
        jungle(StagedHangmanPainter.stages, mood: mood),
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

  test('a swinging piece turns about where it hangs from', () {
    List<Invocation> turns(double swung) => [
      for (final call in calls(jungle(9, swung: swung)))
        if (call.memberName == #rotate) call,
    ];
    // Nothing else turns the canvas.
    expect(turns(1), isEmpty);
    expect(turns(0), hasLength(1));
    expect(
      turns(0).single.positionalArguments.first,
      closeTo(JungleHangmanPainter.swingFrom, 1e-9),
    );
    final shoulder = [
      for (final call in calls(jungle(9, swung: 0)))
        if (call.memberName == #translate) call.positionalArguments,
    ];
    expect(shoulder, contains(equals([118.0, 124.0])));
  });

  test('asleep the eyes are closed curves', () {
    int circles(HangmanMood mood) =>
        calls(jungle(7, mood: mood))
            .where((c) => c.memberName == #drawCircle)
            .length;

    expect(circles(HangmanMood.happy) - circles(HangmanMood.sleepy), 2);
  });

  test('repaints when the mood, the palette or the growth change', () {
    expect(jungle(3).shouldRepaint(jungle(3)), isFalse);
    expect(jungle(3).shouldRepaint(jungle(3, swung: 0.5)), isTrue);
    expect(
      jungle(3).shouldRepaint(jungle(3, mood: HangmanMood.sleepy)),
      isTrue,
    );
    expect(
      jungle(3).shouldRepaint(jungle(3, palette: JungleDrawingPalette.dark)),
      isTrue,
    );
  });
}
