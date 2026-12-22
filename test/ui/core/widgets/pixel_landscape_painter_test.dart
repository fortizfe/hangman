import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/pixel_landscape_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  List<Object?> drawn(
    PixelDrawingPalette palette,
    Symbol method, [
    Size size = const Size(390, 844),
  ]) {
    final canvas = TestRecordingCanvas();
    PixelLandscapePainter(palette).paint(canvas, size);
    return [
      for (final call in canvas.invocations)
        if (call.invocation.memberName == method)
          call.invocation.positionalArguments.first,
    ];
  }

  test('by day, a sun and a cloud; by night, a moon and nine stars', () {
    expect(drawn(PixelDrawingPalette.light, #drawPath), hasLength(2));
    expect(drawn(PixelDrawingPalette.dark, #drawPath), hasLength(1 + 9));
  });

  test('columns of hills cover the whole width down to the bottom', () {
    for (final size in const [Size(320, 320), Size(1180, 820)]) {
      final hills = drawn(
        PixelDrawingPalette.light,
        #drawRect,
        size,
      ).cast<Rect>();

      expect(hills.first.left, 0);
      expect(hills.last.right, greaterThanOrEqualTo(size.width));
      for (var i = 0; i < hills.length; i++) {
        expect(hills[i].bottom, size.height);
        expect(hills[i].top, inInclusiveRange(0, size.height));
        // No step of more than one block, also where the profile turns back.
        if (i > 0) {
          expect(
            (hills[i].top - hills[i - 1].top).abs(),
            lessThanOrEqualTo(10),
          );
        }
      }
    }
  });

  test('every piece of the sky stays inside any screen', () {
    for (final palette in [
      PixelDrawingPalette.light,
      PixelDrawingPalette.dark,
    ]) {
      for (final size in const [Size(320, 320), Size(1180, 820)]) {
        for (final path in drawn(palette, #drawPath, size).cast<Path>()) {
          final bounds = path.getBounds();
          expect(
            (Offset.zero & size).expandToInclude(bounds),
            Offset.zero & size,
            reason: '$size $bounds',
          );
        }
      }
    }
  });

  test('repaints only when the palette changes', () {
    const painter = PixelLandscapePainter(PixelDrawingPalette.light);

    expect(
      painter.shouldRepaint(
        const PixelLandscapePainter(PixelDrawingPalette.light),
      ),
      isFalse,
    );
    expect(
      painter.shouldRepaint(
        const PixelLandscapePainter(PixelDrawingPalette.dark),
      ),
      isTrue,
    );
  });
}
