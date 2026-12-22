import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/chalk_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const light = ChalkDrawingPalette.light;
  const dark = ChalkDrawingPalette.dark;

  ChalkHangmanPainter chalk(
    int stage, {
    ChalkDrawingPalette palette = light,
    HangmanMood mood = HangmanMood.happy,
    double drawn = 1,
  }) => ChalkHangmanPainter(
    stage: stage,
    palette: palette,
    mood: mood,
    newPieceDrawn: drawn,
  );

  void Function(Canvas) painting(ChalkHangmanPainter painter) =>
      (canvas) => painter.paint(canvas, StagedHangmanPainter.designSize);

  test('every stroke gets a second pass with the pen', () {
    expect(painting(chalk(1)), paintsExactlyCountTimes(#drawPath, 2));
    // Hair on top of the head.
    expect(painting(chalk(6)), paintsExactlyCountTimes(#drawPath, 14));
  });

  test('the complete child is made of all the strokes', () {
    expect(
      painting(chalk(StagedHangmanPainter.stages)),
      paintsExactlyCountTimes(#drawPath, 36),
    );
  });

  test('chalk carries grain over each pen stroke', () {
    expect(
      painting(chalk(1, palette: dark)),
      paintsExactlyCountTimes(#drawPath, 4),
    );
  });

  /// The paint of every path, in the order they are drawn.
  List<Paint> paintsOf(ChalkHangmanPainter painter) {
    final canvas = TestRecordingCanvas();
    painter.paint(canvas, StagedHangmanPainter.designSize);
    return [
      for (final call in canvas.invocations)
        if (call.invocation.memberName == #drawPath)
          call.invocation.positionalArguments[1] as Paint,
    ];
  }

  test('awake the eyes are filled, asleep they are closed curves', () {
    bool filled(Paint paint) => paint.style == PaintingStyle.fill;

    expect(paintsOf(chalk(7)).where(filled), hasLength(2));
    expect(paintsOf(chalk(7, mood: HangmanMood.sleepy)).where(filled), isEmpty);
  });

  test('the twelve pieces stay inside the canvas', () {
    const canvas = StagedHangmanPainter.designSize;

    for (final mood in HangmanMood.values) {
      final recording = TestRecordingCanvas();
      chalk(StagedHangmanPainter.stages, mood: mood).paint(recording, canvas);
      for (final call in recording.invocations) {
        if (call.invocation.memberName != #drawPath) continue;
        final path = call.invocation.positionalArguments.first as Path;
        final paint = call.invocation.positionalArguments[1] as Paint;
        final bounds = path.getBounds().inflate(paint.strokeWidth / 2);
        expect(
          (Offset.zero & canvas).expandToInclude(bounds),
          Offset.zero & canvas,
          reason: '$mood $bounds',
        );
      }
    }
  });

  test('the new piece is drawn stroke by stroke, in order', () {
    // Stage 12 is a leg and then its shoe, each with two passes.
    int paths(double drawn) => paintsOf(chalk(12, drawn: drawn)).length;

    expect(paths(1) - paths(0), 4);
    expect(paths(.5) - paths(0), 2);
  });

  test('the earlier pieces stay whole while the new one is drawn', () {
    expect(paintsOf(chalk(2, drawn: 0)), hasLength(2));
  });

  test('repaints when the progress, mood or palette changes', () {
    expect(chalk(3).shouldRepaint(chalk(3)), isFalse);
    expect(chalk(3).shouldRepaint(chalk(3, drawn: .5)), isTrue);
    expect(chalk(3).shouldRepaint(chalk(3, palette: dark)), isTrue);
    expect(chalk(3).shouldRepaint(chalk(3, mood: HangmanMood.sleepy)), isTrue);
  });
}
