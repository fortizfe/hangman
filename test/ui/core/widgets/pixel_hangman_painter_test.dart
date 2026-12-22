import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/pixel_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const light = PixelDrawingPalette.light;
  const canvas = StagedHangmanPainter.designSize;

  PixelHangmanPainter pixel(
    int stage, {
    PixelDrawingPalette palette = light,
    HangmanMood mood = HangmanMood.happy,
  }) => PixelHangmanPainter(stage: stage, palette: palette, mood: mood);

  List<(Rect, Paint)> rectsOf(PixelHangmanPainter painter) {
    final recording = TestRecordingCanvas();
    painter.paint(recording, canvas);
    return [
      for (final call in recording.invocations)
        if (call.invocation.memberName == #drawRect)
          (
            call.invocation.positionalArguments[0] as Rect,
            call.invocation.positionalArguments[1] as Paint,
          ),
    ];
  }

  test('each miss adds the blocks of one more piece', () {
    var before = 0;
    for (var stage = 1; stage <= StagedHangmanPainter.stages; stage++) {
      final count = rectsOf(pixel(stage)).length;
      expect(count, greaterThan(before), reason: 'stage $stage');
      before = count;
    }
  });

  test('the twelve pieces stay inside the canvas, without smoothing', () {
    for (final mood in HangmanMood.values) {
      for (final (rect, paint) in rectsOf(
        pixel(StagedHangmanPainter.stages, mood: mood),
      )) {
        expect(
          (Offset.zero & canvas).expandToInclude(rect),
          Offset.zero & canvas,
          reason: '$mood $rect',
        );
        expect(paint.isAntiAlias, isFalse);
      }
    }
  });

  test('asleep the eyes are two shut bars', () {
    Iterable<double> eyes(HangmanMood mood) =>
        rectsOf(pixel(7, mood: mood))
            .map((r) => r.$1)
            .where((r) => r.left == 120 && r.width == 10 && r.top < 100)
            .map((r) => r.height);

    expect(eyes(HangmanMood.happy), [15]);
    expect(eyes(HangmanMood.sleepy), [5]);
  });

  test('repaints when the mood or palette changes', () {
    expect(pixel(3).shouldRepaint(pixel(3)), isFalse);
    expect(
      pixel(3).shouldRepaint(pixel(3, palette: PixelDrawingPalette.dark)),
      isTrue,
    );
    expect(pixel(3).shouldRepaint(pixel(3, mood: HangmanMood.sleepy)), isTrue);
  });
}
