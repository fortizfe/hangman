import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  for (final (name, drawing, palette) in [
    ('light', ChalkDrawingPalette.light, AppPalette.chalkLight),
    ('dark', ChalkDrawingPalette.dark, AppPalette.chalkDark),
  ]) {
    test('$name: every stroke of the drawing stands out (3:1)', () {
      for (final colour in [
        drawing.line,
        drawing.yellow,
        drawing.red,
        drawing.blue,
      ]) {
        expect(contrastRatio(colour, palette.background), greaterThan(3));
      }
    });

    test('$name: text reads on the scenery, doodles included (4.5:1)', () {
      final ground = Color.alphaBlend(drawing.smudge, palette.background);
      final grid = Color.alphaBlend(drawing.grid, ground);
      final backdrops = [
        ground,
        grid,
        for (final doodle in [drawing.doodle, drawing.yellow, drawing.red])
          Color.alphaBlend(
            doodle.withValues(alpha: drawing.doodleOpacity),
            grid,
          ),
      ];

      for (final backdrop in backdrops) {
        for (final text in [palette.ink, palette.inkSoft, palette.error]) {
          expect(
            contrastRatio(text, backdrop),
            greaterThan(4.5),
            reason: '$text on $backdrop',
          );
        }
        expect(contrastRatio(palette.focusRing, backdrop), greaterThan(3));
      }
    });
  }

  test('copyWith changes one colour and keeps the rest', () {
    const red = Color(0xFFFF0000);
    final changed = ChalkDrawingPalette.light.copyWith(line: red);

    expect(changed.line, red);
    expect(changed.grid, ChalkDrawingPalette.light.grid);
  });

  test('lerp goes from one palette to the other', () {
    const light = ChalkDrawingPalette.light;
    const dark = ChalkDrawingPalette.dark;

    expect(light.lerp(dark, 0).line, light.line);
    expect(light.lerp(dark, 1).doodleOpacity, dark.doodleOpacity);
    expect(light.lerp(null, .5), light);
  });
}
