import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/clay_scenery_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  List<Invocation> calls(Symbol method, [Size size = const Size(390, 844)]) {
    final canvas = TestRecordingCanvas();
    const ClaySceneryPainter(ClayDrawingPalette.light).paint(canvas, size);
    return [
      for (final call in canvas.invocations)
        if (call.invocation.memberName == method) call.invocation,
    ];
  }

  test('two waves, a thread and four balls, each with its shade', () {
    expect(calls(#drawPath), hasLength(3));
    expect(calls(#drawCircle), hasLength(8));
    expect(calls(#drawOval), hasLength(4));
  });

  test('the waves reach both sides of any screen', () {
    for (final size in const [Size(320, 320), Size(1180, 820)]) {
      for (final call in calls(#drawPath, size).take(2)) {
        final bounds = (call.positionalArguments[0] as Path).getBounds();
        expect(bounds.left, lessThanOrEqualTo(0));
        expect(bounds.right, greaterThanOrEqualTo(size.width));
      }
    }
  });

  test('every ball keeps its centre inside any screen', () {
    for (final size in const [Size(320, 320), Size(1180, 820)]) {
      for (final call in calls(#drawCircle, size)) {
        expect(
          (Offset.zero & size).contains(call.positionalArguments[0] as Offset),
          isTrue,
        );
      }
    }
  });

  test('repaints only when the palette changes', () {
    const painter = ClaySceneryPainter(ClayDrawingPalette.light);

    expect(
      painter.shouldRepaint(const ClaySceneryPainter(ClayDrawingPalette.light)),
      isFalse,
    );
    expect(
      painter.shouldRepaint(const ClaySceneryPainter(ClayDrawingPalette.dark)),
      isTrue,
    );
  });
}
