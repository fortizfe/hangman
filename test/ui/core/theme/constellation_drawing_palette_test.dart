import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/constellation_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  for (final (name, drawing, palette) in [
    ('light', ConstellationDrawingPalette.light, AppPalette.constellationLight),
    ('dark', ConstellationDrawingPalette.dark, AppPalette.constellationDark),
  ]) {
    test('$name: lines and stars stand out, on the head too (3:1)', () {
      final head = Color.alphaBlend(drawing.face, palette.background);
      for (final backdrop in [palette.background, head]) {
        for (final colour in [drawing.line, drawing.star]) {
          expect(contrastRatio(colour, backdrop), greaterThan(3));
        }
      }
    });

    test('$name: text still reads on top of a star of the sky (4.5:1)', () {
      final star = Color.alphaBlend(drawing.sky, palette.background);
      final onSurface = Color.alphaBlend(palette.surface, star);
      for (final backdrop in [star, onSurface]) {
        for (final text in [palette.ink, palette.inkSoft]) {
          expect(contrastRatio(text, backdrop), greaterThan(4.5));
        }
      }
      expect(contrastRatio(palette.accent, star), greaterThan(4.5));
      expect(contrastRatio(palette.error, star), greaterThan(4.5));
    });
  }

  test('copyWith changes one colour and keeps the rest', () {
    const red = Color(0xFFFF0000);
    final changed = ConstellationDrawingPalette.light.copyWith(star: red);

    expect(changed.star, red);
    expect(changed.line, ConstellationDrawingPalette.light.line);
  });

  test('lerp goes from one palette to the other', () {
    const light = ConstellationDrawingPalette.light;
    const dark = ConstellationDrawingPalette.dark;

    expect(light.lerp(dark, 0).line, light.line);
    expect(light.lerp(dark, 1).line, dark.line);
    expect(light.lerp(null, .5), light);
  });
}
