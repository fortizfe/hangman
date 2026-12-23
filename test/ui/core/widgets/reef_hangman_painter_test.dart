import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/reef_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const canvas = StagedHangmanPainter.designSize;

  ReefHangmanPainter reef(
    int stage, {
    HangmanMood mood = HangmanMood.happy,
    ReefDrawingPalette palette = ReefDrawingPalette.light,
    double drop = 0,
  }) => ReefHangmanPainter(
    stage: stage,
    palette: palette,
    mood: mood,
    newPieceDrop: drop,
  );

  List<Invocation> paths(ReefHangmanPainter painter) {
    final recording = TestRecordingCanvas();
    painter.paint(recording, canvas);
    return [
      for (final call in recording.invocations)
        if (call.invocation.memberName == #drawPath) call.invocation,
    ];
  }

  test('each miss adds the coral or the diver of one more piece', () {
    var before = 0;
    for (var stage = 1; stage <= StagedHangmanPainter.stages; stage++) {
      final count = paths(reef(stage)).length;
      expect(count, greaterThan(before), reason: 'stage $stage');
      before = count;
    }
  });

  test('the twelve pieces stay inside the canvas', () {
    for (final mood in HangmanMood.values) {
      for (final call in paths(reef(StagedHangmanPainter.stages, mood: mood))) {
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

  test('asleep the eyes are closed curves', () {
    int filled(HangmanMood mood) => paths(reef(7, mood: mood))
        .where(
          (c) =>
              (c.positionalArguments[1] as Paint).style == PaintingStyle.fill,
        )
        .length;

    expect(filled(HangmanMood.happy) - filled(HangmanMood.sleepy), 4);
  });

  test('repaints when the mood, the palette or the rise change', () {
    expect(reef(3).shouldRepaint(reef(3)), isFalse);
    expect(reef(3).shouldRepaint(reef(3, drop: -5)), isTrue);
    expect(reef(3).shouldRepaint(reef(3, mood: HangmanMood.sleepy)), isTrue);
    expect(
      reef(3).shouldRepaint(reef(3, palette: ReefDrawingPalette.dark)),
      isTrue,
    );
  });
}
