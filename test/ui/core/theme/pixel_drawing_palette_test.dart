import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  for (final (name, palette, drawing) in [
    ('light', AppPalette.pixelLight, PixelDrawingPalette.light),
    ('dark', AppPalette.pixelDark, PixelDrawingPalette.dark),
  ]) {
    final sky = palette.background;

    test('$name: text reads over the hills, clouds, moon and stars', () {
      final backdrops = [
        for (final scenery in [drawing.cloud, drawing.moon])
          Color.alphaBlend(scenery, sky),
        for (final ground in [sky, drawing.hill])
          Color.alphaBlend(drawing.star, ground),
      ];
      for (final text in [palette.ink, palette.inkSoft, palette.error]) {
        for (final backdrop in backdrops) {
          expect(
            contrastRatio(text, backdrop),
            greaterThan(4.5),
            reason: '$text on $backdrop',
          );
        }
      }
    });

    test('$name: the drawing stands out from the sky and the hills (3:1)', () {
      for (final part in [
        drawing.wood,
        drawing.brace,
        drawing.chain,
        drawing.metal,
        drawing.chest,
        PixelDrawingPalette.soil,
      ]) {
        for (final backdrop in [sky, drawing.hill]) {
          expect(
            contrastRatio(part, backdrop),
            greaterThan(3),
            reason: '$part on $backdrop',
          );
        }
      }
    });
  }

  test('the palette switches at once between themes', () {
    const light = PixelDrawingPalette.light;
    const dark = PixelDrawingPalette.dark;

    expect(light.lerp(dark, 0.4), same(light));
    expect(light.lerp(dark, 0.6), same(dark));
  });
}
