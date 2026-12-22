import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/chalkboard_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const size = Size(390, 844);

  Iterable<Paint> paints0(ChalkDrawingPalette palette, Symbol method) {
    final canvas = TestRecordingCanvas();
    ChalkboardPainter(palette).paint(canvas, size);
    return [
      for (final call in canvas.invocations)
        if (call.invocation.memberName == method)
          call.invocation.positionalArguments.last as Paint,
    ];
  }

  test('a notebook: squares every 26 px and four doodles', () {
    const palette = ChalkDrawingPalette.light;

    // 14 upright lines and 32 across.
    expect(paints0(palette, #drawLine), hasLength(14 + 32));
    expect(paints0(palette, #drawPath), hasLength(4));
  });

  test('a chalkboard: three smudges, no squares and the same doodles', () {
    const palette = ChalkDrawingPalette.dark;

    expect(paints0(palette, #drawLine), isEmpty);
    expect(paints0(palette, #drawPath), hasLength(3 + 4));
  });

  test('the doodles are as faint as the palette says', () {
    const palette = ChalkDrawingPalette.light;

    for (final paint in paints0(palette, #drawPath)) {
      expect(paint.color.a, closeTo(palette.doodleOpacity, 0.01));
    }
  });

  test('every doodle keeps its centre inside any screen', () {
    const painter = ChalkboardPainter(ChalkDrawingPalette.light);
    for (final screen in const [Size(320, 320), Size(1180, 820)]) {
      for (final centre in painter.doodleCentres(screen)) {
        expect((Offset.zero & screen).contains(centre), isTrue);
      }
    }
  });

  test('repaints only when the palette changes', () {
    const painter = ChalkboardPainter(ChalkDrawingPalette.light);

    expect(
      painter.shouldRepaint(const ChalkboardPainter(ChalkDrawingPalette.light)),
      isFalse,
    );
    expect(
      painter.shouldRepaint(const ChalkboardPainter(ChalkDrawingPalette.dark)),
      isTrue,
    );
  });
}
