import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/reef_scenery_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  List<Invocation> calls(
    Symbol method, {
    Size size = const Size(390, 844),
    ReefDrawingPalette palette = ReefDrawingPalette.light,
  }) {
    final canvas = TestRecordingCanvas();
    ReefSceneryPainter(palette).paint(canvas, size);
    return [
      for (final call in canvas.invocations)
        if (call.invocation.memberName == method) call.invocation,
    ];
  }

  test('water, three shafts of light, four weeds, three fish and bubbles', () {
    expect(calls(#drawRect), hasLength(1));
    expect(calls(#drawPath), hasLength(3 + 4 + 3));
    // Three eyes and five bubbles.
    expect(calls(#drawCircle), hasLength(3 + 5));
  });

  test('only the deep has points of light', () {
    expect(
      calls(#drawCircle, palette: ReefDrawingPalette.dark),
      hasLength(3 + 5 + 8),
    );
  });

  test('every fish and bubble keeps its centre inside any screen', () {
    for (final size in const [Size(320, 320), Size(1180, 820)]) {
      for (final method in [#translate, #drawCircle]) {
        for (final call in calls(method, size: size)) {
          final at = method == #translate
              ? Offset(
                  call.positionalArguments[0] as double,
                  call.positionalArguments[1] as double,
                )
              : call.positionalArguments[0] as Offset;
          // A fish's eye is measured from the fish itself.
          if (at == const Offset(8, -2)) continue;
          expect((Offset.zero & size).contains(at), isTrue, reason: '$at');
        }
      }
    }
  });

  test('repaints only when the palette changes', () {
    const painter = ReefSceneryPainter(ReefDrawingPalette.light);

    expect(
      painter.shouldRepaint(const ReefSceneryPainter(ReefDrawingPalette.light)),
      isFalse,
    );
    expect(
      painter.shouldRepaint(const ReefSceneryPainter(ReefDrawingPalette.dark)),
      isTrue,
    );
  });
}
