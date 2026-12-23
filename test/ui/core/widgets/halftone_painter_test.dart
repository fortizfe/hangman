import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/widgets/halftone_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const dot = Color(0xFFF0DFB0);

  List<Invocation> draws(Size size) {
    final canvas = TestRecordingCanvas();
    const HalftonePainter(dot).paint(canvas, size);
    return [
      for (final call in canvas.invocations)
        if (call.invocation.memberName == #drawPoints) call.invocation,
    ];
  }

  List<Offset> centres(Size size) =>
      draws(size).single.positionalArguments[1] as List<Offset>;

  test('a dot every 14 px, from the corner to the far edges', () {
    final dots = centres(const Size(42, 28));

    expect(dots, hasLength(3 * 2));
    expect(dots.first, const Offset(7, 7));
    expect(dots.last, const Offset(35, 21));
  });

  test('all the dots go in one draw call', () {
    expect(draws(const Size(390, 844)), hasLength(1));
  });

  test('repaints only when the colour changes', () {
    const painter = HalftonePainter(dot);

    expect(painter.shouldRepaint(const HalftonePainter(dot)), isFalse);
    expect(
      painter.shouldRepaint(const HalftonePainter(Color(0xFF2A2450))),
      isTrue,
    );
  });
}
