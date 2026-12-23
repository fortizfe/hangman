import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/circus_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/circus_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const canvas = StagedHangmanPainter.designSize;

  CircusHangmanPainter circus(
    int stage, {
    HangmanMood mood = HangmanMood.happy,
    CircusDrawingPalette palette = CircusDrawingPalette.light,
    double inflated = 1,
    double opacity = 1,
  }) => CircusHangmanPainter(
    stage: stage,
    palette: palette,
    mood: mood,
    newPieceInflated: inflated,
    newPieceOpacity: opacity,
  );

  List<Invocation> calls(CircusHangmanPainter painter) {
    final recording = TestRecordingCanvas();
    painter.paint(recording, canvas);
    return [for (final call in recording.invocations) call.invocation];
  }

  List<Invocation> drawn(CircusHangmanPainter painter) => [
    for (final call in calls(painter))
      if (call.memberName.toString().contains('draw')) call,
  ];

  test('each miss adds one more piece', () {
    var before = 0;
    for (var stage = 1; stage <= StagedHangmanPainter.stages; stage++) {
      final count = drawn(circus(stage)).length;
      expect(count, greaterThan(before), reason: 'stage $stage');
      before = count;
    }
  });

  test('the twelve pieces stay inside the canvas', () {
    for (final mood in HangmanMood.values) {
      for (final call in calls(
        circus(StagedHangmanPainter.stages, mood: mood),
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

  test('a new piece inflates from small about its centre', () {
    List<Invocation> scales(double inflated) => [
      for (final call in calls(circus(6, inflated: inflated)))
        if (call.memberName == #scale) call,
    ];
    // The canvas is scaled once to fit.
    expect(scales(1), hasLength(1));
    expect(scales(0), hasLength(2));
    expect(scales(0).last.positionalArguments, [0.4, 0.2]);
    final moves = [
      for (final call in calls(circus(6, inflated: 0)))
        if (call.memberName == #translate) call.positionalArguments,
    ];
    expect(moves, contains(equals([136.0, 72.0])));
  });

  test('asleep the eyes are closed curves', () {
    int circles(HangmanMood mood) =>
        calls(circus(7, mood: mood))
            .where((c) => c.memberName == #drawCircle)
            .length;

    expect(circles(HangmanMood.happy) - circles(HangmanMood.sleepy), 2);
  });

  test('repaints when the mood, the palette or the arrival change', () {
    expect(circus(3).shouldRepaint(circus(3)), isFalse);
    expect(circus(3).shouldRepaint(circus(3, inflated: 0.5)), isTrue);
    expect(circus(3).shouldRepaint(circus(3, opacity: 0.5)), isTrue);
    expect(
      circus(3).shouldRepaint(circus(3, mood: HangmanMood.sleepy)),
      isTrue,
    );
    expect(
      circus(3).shouldRepaint(circus(3, palette: CircusDrawingPalette.dark)),
      isTrue,
    );
  });

  /// The paths a stage adds to the one before, with their paint.
  List<(Rect, Paint)> added(int stage) => [
    for (final call in calls(
      circus(stage),
    ).skip(calls(circus(stage - 1)).length - 1))
      if (call.memberName == #drawPath)
        (
          (call.positionalArguments[0] as Path).getBounds(),
          call.positionalArguments[1] as Paint,
        ),
  ];

  test('the rope does not poke into the beam', () {
    final rope = added(5);
    expect(rope, isNotEmpty);
    for (final (bounds, paint) in rope) {
      expect(bounds.top - paint.strokeWidth / 2, greaterThanOrEqualTo(36));
    }
  });

  test('the stripes of the beam slant as much as those of the pole', () {
    for (final stage in [2, 3]) {
      final stripes = [
        for (final (bounds, paint) in added(stage))
          if (paint.strokeWidth == 6) bounds,
      ];
      expect(stripes, isNotEmpty);
      for (final stripe in stripes) {
        expect(stripe.height, 9, reason: 'stage $stage');
      }
    }
  });
}
