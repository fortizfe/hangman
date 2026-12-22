import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/widgets/clay_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const canvas = StagedHangmanPainter.designSize;

  ClayHangmanPainter clay(
    int stage, {
    HangmanMood mood = HangmanMood.happy,
    double drop = 0,
  }) => ClayHangmanPainter(stage: stage, mood: mood, newPieceDrop: drop);

  List<Invocation> calls(ClayHangmanPainter painter, Symbol method) {
    final recording = TestRecordingCanvas();
    painter.paint(recording, canvas);
    return [
      for (final call in recording.invocations)
        if (call.invocation.memberName == method) call.invocation,
    ];
  }

  test('each miss adds the clay of one more piece', () {
    var before = 0;
    for (var stage = 1; stage <= StagedHangmanPainter.stages; stage++) {
      final count = calls(clay(stage), #drawPath).length;
      expect(count, greaterThan(before), reason: 'stage $stage');
      before = count;
    }
  });

  test('the twelve pieces stay inside the canvas', () {
    for (final mood in HangmanMood.values) {
      for (final call in calls(
        clay(StagedHangmanPainter.stages, mood: mood),
        #drawPath,
      )) {
        final path = call.positionalArguments[0] as Path;
        final paint = call.positionalArguments[1] as Paint;
        final bounds = path.getBounds().inflate(paint.strokeWidth / 2);
        expect(
          (Offset.zero & canvas).expandToInclude(bounds),
          Offset.zero & canvas,
          reason: '$mood $bounds',
        );
      }
    }
  });

  test('asleep the eyes are closed curves', () {
    int filled(HangmanMood mood) => calls(clay(7, mood: mood), #drawPath)
        .where(
          (c) =>
              (c.positionalArguments[1] as Paint).style == PaintingStyle.fill,
        )
        .length;

    expect(filled(HangmanMood.happy) - filled(HangmanMood.sleepy), 4);
  });

  test('the falling piece is long and thin, and at rest its own shape', () {
    // The first scale fits the canvas.
    expect(calls(clay(4), #scale), hasLength(1));

    final falling = calls(
      clay(4, drop: ClayHangmanPainter.fallDistance),
      #scale,
    );
    expect(falling, hasLength(2));
    final [x, y, ...] = falling.last.positionalArguments;
    expect(x, closeTo(0.9, 1e-9));
    expect(y, closeTo(1.12, 1e-9));
  });

  test('past its place the piece squashes', () {
    final [x, y, ...] = calls(
      clay(4, drop: -13),
      #scale,
    ).last.positionalArguments;
    expect(x, greaterThan(1));
    expect(y, lessThan(1));
  });

  test('repaints when the mood or the fall changes', () {
    expect(clay(3).shouldRepaint(clay(3)), isFalse);
    expect(clay(3).shouldRepaint(clay(3, drop: 5)), isTrue);
    expect(clay(3).shouldRepaint(clay(3, mood: HangmanMood.sleepy)), isTrue);
  });
}
