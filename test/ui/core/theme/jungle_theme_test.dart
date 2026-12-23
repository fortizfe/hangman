import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/jungle_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  for (final (name, theme, palette, drawing) in [
    (
      'light',
      AppTheme.jungleLight(),
      AppPalette.jungleLight,
      JungleDrawingPalette.light,
    ),
    (
      'dark',
      AppTheme.jungleDark(),
      AppPalette.jungleDark,
      JungleDrawingPalette.dark,
    ),
  ]) {
    test('Selva $name: palette, shape, drawing and Chewy', () {
      expect(theme.extension<AppPalette>(), palette);
      expect(theme.extension<AppShape>(), AppShape.jungle);
      expect(theme.extension<JungleDrawingPalette>(), drawing);
      final text = theme.textTheme;
      for (final style in [
        text.displaySmall,
        text.headlineMedium,
        text.bodyLarge,
        text.labelLarge,
      ]) {
        expect(style!.fontFamily, 'Chewy');
        expect(style.fontWeight, FontWeight.w400);
      }
    });

    test('$name: text stands out over the big leaves', () {
      for (final colour in [palette.ink, palette.inkSoft, palette.error]) {
        expect(contrastRatio(colour, drawing.backdrop), greaterThan(4.5));
      }
    });

    // The line separates every part of the monkey and of the tree.
    test('$name: the line stands out from what it outlines', () {
      for (final colour in [
        palette.background,
        drawing.backdrop,
        drawing.bark,
        drawing.leaf,
      ]) {
        expect(
          contrastRatio(drawing.line, colour),
          greaterThan(3),
          reason: '$colour',
        );
      }
    });
  }

  // The accent is green, too close to the green outline to mark focus.
  test('light: focus is blue', () {
    expect(AppPalette.jungleLight.focusRing, AppPalette.jungleLight.cobalt);
  });

  test('leaf corners, a short edge and a press that sways 3 degrees', () {
    const shape = AppShape.jungle;
    expect(shape.outlineWidth, 2);
    expect(shape.pieceDepth, 4);
    expect(shape.buttonDepth, 4);
    for (final (radius, wide, tight) in [
      (shape.radiusControl, 22.0, 6.0),
      (shape.radiusButton, 30.0, 8.0),
    ]) {
      expect(radius.topLeft, Radius.circular(wide));
      expect(radius.topRight, Radius.circular(tight));
      expect(radius.bottomRight, Radius.circular(wide));
      expect(radius.bottomLeft, Radius.circular(tight));
    }
    expect(shape.pressedTilt, -3 * math.pi / 180);
    expect(shape.pressedScale, 1);
  });
}
