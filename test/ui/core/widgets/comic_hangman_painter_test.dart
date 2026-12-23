import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/comic_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/comic_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const canvas = StagedHangmanPainter.designSize;

  ComicHangmanPainter comic(
    int stage, {
    HangmanMood mood = HangmanMood.happy,
    ComicDrawingPalette palette = ComicDrawingPalette.light,
    double grown = 1,
  }) => ComicHangmanPainter(
    stage: stage,
    palette: palette,
    mood: mood,
    newPieceGrown: grown,
  );

  List<Invocation> calls(ComicHangmanPainter painter) {
    final recording = TestRecordingCanvas();
    painter.paint(recording, canvas);
    return [for (final call in recording.invocations) call.invocation];
  }

  List<Invocation> drawn(ComicHangmanPainter painter) => [
    for (final call in calls(painter))
      if (call.memberName.toString().contains('draw')) call,
  ];

  test('each miss adds one more piece', () {
    var before = 0;
    for (var stage = 1; stage <= StagedHangmanPainter.stages; stage++) {
      final count = drawn(comic(stage)).length;
      expect(count, greaterThan(before), reason: 'stage $stage');
      before = count;
    }
  });

  test('the twelve pieces stay inside the canvas', () {
    for (final mood in HangmanMood.values) {
      for (final call in calls(
        comic(StagedHangmanPainter.stages, mood: mood),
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

  test('a half-grown piece is scaled about its own centre', () {
    List<Invocation> scales(double grown) => [
      for (final call in calls(comic(6, grown: grown)))
        if (call.memberName == #scale) call,
    ];
    // The first scale fits the design canvas; the second one grows the head.
    expect(scales(1), hasLength(1));
    expect(scales(0.5), hasLength(2));
    expect(scales(0.5).last.positionalArguments.first, 0.5);
  });

  test('asleep the eyes are closed curves', () {
    int circles(HangmanMood mood) =>
        calls(comic(7, mood: mood))
            .where((c) => c.memberName == #drawCircle)
            .length;

    expect(circles(HangmanMood.happy) - circles(HangmanMood.sleepy), 2);
  });

  test('repaints when the mood, the palette or the growth change', () {
    expect(comic(3).shouldRepaint(comic(3)), isFalse);
    expect(comic(3).shouldRepaint(comic(3, grown: 0.5)), isTrue);
    expect(comic(3).shouldRepaint(comic(3, mood: HangmanMood.sleepy)), isTrue);
    expect(
      comic(3).shouldRepaint(comic(3, palette: ComicDrawingPalette.dark)),
      isTrue,
    );
  });
}
