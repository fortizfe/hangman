import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/polar_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  for (final (name, theme, palette, drawing) in [
    (
      'light',
      AppTheme.polarLight(),
      AppPalette.polarLight,
      PolarDrawingPalette.light,
    ),
    (
      'dark',
      AppTheme.polarDark(),
      AppPalette.polarDark,
      PolarDrawingPalette.dark,
    ),
  ]) {
    test('Polo Norte $name: palette, shape, drawing and Baloo 2', () {
      expect(theme.extension<AppPalette>(), palette);
      expect(theme.extension<AppShape>(), AppShape.polar);
      expect(theme.extension<PolarDrawingPalette>(), drawing);
      final text = theme.textTheme;
      for (final style in [
        text.displaySmall,
        text.headlineMedium,
        text.bodyLarge,
        text.labelLarge,
      ]) {
        expect(style!.fontFamily, 'Baloo 2');
        expect(style.fontWeight, FontWeight.w700);
      }
    });

    // Aurora only shows at night; a clear colour is nothing to sit on.
    final scenery = [
      drawing.hill,
      drawing.flake,
      for (final aurora in [drawing.aurora, drawing.auroraAlt])
        if (aurora.a > 0) aurora,
    ];

    test('$name: text and outlines stand out over the snow and the sky', () {
      for (final backdrop in scenery) {
        for (final colour in [palette.ink, palette.inkSoft, palette.error]) {
          expect(
            contrastRatio(colour, backdrop),
            greaterThan(4.5),
            reason: '$colour on $backdrop',
          );
        }
        for (final colour in [palette.outline, palette.focusRing]) {
          expect(
            contrastRatio(colour, backdrop),
            greaterThan(3),
            reason: '$colour on $backdrop',
          );
        }
      }
    });

    // The line separates every part of the penguin and of the gallows.
    test('$name: the line stands out from what it outlines', () {
      for (final colour in [
        palette.background,
        drawing.hill,
        drawing.ice,
        drawing.suit,
        PolarDrawingPalette.snow,
      ]) {
        expect(
          contrastRatio(drawing.line, colour),
          greaterThan(3),
          reason: '$colour',
        );
      }
    });
  }

  // The accent is the same blue as the outline, too close to mark focus.
  test('light: focus is navy', () {
    expect(AppPalette.polarLight.focusRing, AppPalette.polarLight.ink);
  });

  test('round corners, a short edge and a press that snaps down', () {
    const shape = AppShape.polar;
    expect(
      (shape.outlineWidth, shape.pieceDepth, shape.buttonDepth),
      (2.0, 4.0, 4.0),
    );
    expect(shape.radiusControl, BorderRadius.circular(16));
    expect(shape.radiusButton, BorderRadius.circular(24));
    expect(shape.pressDuration, Duration.zero);
    expect((shape.pressedScale, shape.pressedTilt), (1.0, 0.0));
  });
}
