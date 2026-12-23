import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/circus_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/circus_scenery_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const size = Size(390, 760);
  const insets = EdgeInsets.only(top: 47, bottom: 34);

  List<Invocation> calls(Size size, [EdgeInsets padding = EdgeInsets.zero]) {
    final canvas = TestRecordingCanvas();
    CircusSceneryPainter(
      CircusDrawingPalette.light,
      padding,
    ).paint(canvas, size);
    return [for (final call in canvas.invocations) call.invocation];
  }

  List<Rect> stripes(Size size, [EdgeInsets padding = EdgeInsets.zero]) => [
    for (final call in calls(size, padding))
      if (call.memberName == #drawPath)
        (call.positionalArguments[0] as Path).getBounds(),
  ];

  List<Offset> bulbs(Size size, [EdgeInsets padding = EdgeInsets.zero]) => [
    for (final call in calls(size, padding))
      if (call.memberName == #drawCircle) call.positionalArguments[0] as Offset,
  ];

  test('the awning hangs across the top, just under the safe area', () {
    final awning = stripes(size, insets);

    expect(awning, hasLength(10));
    expect(awning.first.left, 0);
    expect(awning.last.right, closeTo(390, 0.01));
    for (final stripe in awning) {
      expect(stripe.top, 0);
      expect(stripe.bottom, closeTo(47 + CircusSceneryPainter.drop, 0.5));
    }
  });

  test('stripes keep their width on a wider screen', () {
    expect(stripes(const Size(1180, 820)).first.width, closeTo(39, 1));
  });

  test('a row of bulbs sits just above the bottom safe area', () {
    final row = bulbs(size, insets);

    // Each bulb is filled and outlined.
    expect(row, hasLength(26));
    for (final bulb in row) {
      expect(bulb.dy, 760 - 34 - 12);
      expect(bulb.dx, inInclusiveRange(0, 390));
    }
  });

  test('the bulbs are whole and centred at any width', () {
    for (final width in [360.0, 377.0, 390.0, 1180.0]) {
      final row = bulbs(Size(width, 760));
      expect(row.first.dx, greaterThan(6), reason: '$width');
      expect(
        width - row.last.dx,
        closeTo(row.first.dx, 0.01),
        reason: '$width',
      );
    }
  });

  test('repaints when the palette or the safe area change', () {
    const painter = CircusSceneryPainter(
      CircusDrawingPalette.light,
      EdgeInsets.zero,
    );

    expect(
      painter.shouldRepaint(
        const CircusSceneryPainter(CircusDrawingPalette.light, EdgeInsets.zero),
      ),
      isFalse,
    );
    expect(
      painter.shouldRepaint(
        const CircusSceneryPainter(CircusDrawingPalette.dark, EdgeInsets.zero),
      ),
      isTrue,
    );
    expect(
      painter.shouldRepaint(
        const CircusSceneryPainter(CircusDrawingPalette.light, insets),
      ),
      isTrue,
    );
  });
}
