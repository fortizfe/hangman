import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/circus_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  for (final (name, theme, palette, drawing) in [
    (
      'light',
      AppTheme.circusLight(),
      AppPalette.circusLight,
      CircusDrawingPalette.light,
    ),
    (
      'dark',
      AppTheme.circusDark(),
      AppPalette.circusDark,
      CircusDrawingPalette.dark,
    ),
  ]) {
    test('Circo $name: palette, shape, drawing and Lilita One', () {
      expect(theme.extension<AppPalette>(), palette);
      expect(theme.extension<AppShape>(), AppShape.circus);
      expect(theme.extension<CircusDrawingPalette>(), drawing);
      final text = theme.textTheme;
      for (final style in [
        text.displaySmall,
        text.headlineMedium,
        text.bodyLarge,
        text.labelLarge,
      ]) {
        expect(style!.fontFamily, 'Lilita One');
        expect(style.fontWeight, FontWeight.w400);
      }
    });

    // The awning stripes are under the top bar, the bulbs under the bottom
    // controls. The white and the surface stripes are the surface.
    test('$name: text and outlines stand out over the tent', () {
      for (final backdrop in [drawing.awning, drawing.bulb]) {
        for (final colour in [palette.ink, palette.inkSoft]) {
          expect(
            contrastRatio(colour, backdrop),
            greaterThan(4.5),
            reason: '$colour on $backdrop',
          );
        }
        expect(
          contrastRatio(palette.outline, backdrop),
          greaterThan(3),
          reason: '$backdrop',
        );
      }
    });

    // The line separates every part of the elephant and of the tent pole.
    test('$name: the line stands out from what it outlines', () {
      for (final colour in [
        CircusDrawingPalette.red,
        CircusDrawingPalette.yellow,
        CircusDrawingPalette.white,
        drawing.skin,
        drawing.ear,
      ]) {
        expect(
          contrastRatio(drawing.line, colour),
          greaterThan(3),
          reason: '$colour',
        );
      }
    });
  }

  // The accent is too close to the outline to mark focus.
  test('light: focus is turquoise', () {
    expect(AppPalette.circusLight.focusRing, const Color(0xFF1C7C8C));
  });

  test('pill buttons, an edge and a press that squashes like a drum', () {
    const shape = AppShape.circus;
    expect(
      (shape.outlineWidth, shape.pieceDepth, shape.buttonDepth),
      (2.5, 5.0, 5.0),
    );
    expect(shape.radiusControl, BorderRadius.circular(12));
    expect(
      shape.radiusButton,
      BorderRadius.circular(AppSpacing.buttonHeight / 2),
    );
    expect((shape.pressedScale, shape.pressedScaleX), (0.9, 1.05));
  });
}
