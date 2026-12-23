import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/polar_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/polar_scenery_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  List<Invocation> calls(PolarDrawingPalette palette, Size size) {
    final canvas = TestRecordingCanvas();
    PolarSceneryPainter(palette).paint(canvas, size);
    return [for (final call in canvas.invocations) call.invocation];
  }

  int count(List<Invocation> drawn, Symbol name) =>
      drawn.where((c) => c.memberName == name).length;

  test('by day a hill and still flakes, at night the northern lights too', () {
    const size = Size(390, 760);
    final light = calls(PolarDrawingPalette.light, size);
    final dark = calls(PolarDrawingPalette.dark, size);

    expect(count(light, #drawCircle), PolarSceneryPainter.flakes);
    expect(count(dark, #drawCircle), PolarSceneryPainter.flakes);
    expect(count(light, #drawPath), 1);
    expect(count(dark, #drawPath), 3);
  });

  test('the flakes keep their size and spread over a wider screen', () {
    List<(Offset, double)> flakes(Size size) => [
      for (final call in calls(PolarDrawingPalette.light, size))
        if (call.memberName == #drawCircle)
          (
            call.positionalArguments[0] as Offset,
            call.positionalArguments[1] as double,
          ),
    ];
    final phone = flakes(const Size(390, 760));
    final tablet = flakes(const Size(1180, 820));

    for (var i = 0; i < phone.length; i++) {
      expect(tablet[i].$2, phone[i].$2);
    }
    expect(
      tablet.map((f) => f.$1.dx).reduce((a, b) => a > b ? a : b),
      greaterThan(1000),
    );
  });

  test('repaints only when the palette changes', () {
    const painter = PolarSceneryPainter(PolarDrawingPalette.light);

    expect(
      painter.shouldRepaint(
        const PolarSceneryPainter(PolarDrawingPalette.light),
      ),
      isFalse,
    );
    expect(
      painter.shouldRepaint(
        const PolarSceneryPainter(PolarDrawingPalette.dark),
      ),
      isTrue,
    );
  });
}
