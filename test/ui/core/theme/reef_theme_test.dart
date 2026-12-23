import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final (name, theme, palette, drawing) in [
    (
      'light',
      AppTheme.reefLight(),
      AppPalette.reefLight,
      ReefDrawingPalette.light,
    ),
    ('dark', AppTheme.reefDark(), AppPalette.reefDark, ReefDrawingPalette.dark),
  ]) {
    test('Arrecife $name: palette, shape, drawing and Quicksand', () {
      expect(theme.extension<AppPalette>(), palette);
      expect(theme.extension<AppShape>(), AppShape.reef);
      expect(theme.extension<ReefDrawingPalette>(), drawing);
      final text = theme.textTheme;
      for (final style in [
        text.displaySmall,
        text.headlineMedium,
        text.bodyLarge,
        text.labelLarge,
      ]) {
        expect(style!.fontFamily, 'Quicksand');
        expect(style.fontWeight, FontWeight.w700);
      }
    });
  }

  test('round keys, pill buttons, no edge and a press that shrinks', () {
    const shape = AppShape.reef;
    expect(shape.outlineWidth, 1.5);
    expect(shape.pieceDepth, 0);
    expect(shape.buttonDepth, 0);
    // Half the biggest key, so every key is a circle.
    expect(shape.radiusControl, BorderRadius.circular(28));
    expect(shape.radiusButton, BorderRadius.circular(32));
    expect(shape.pressedScale, 0.92);
    expect(shape.pressedScaleX, 0.92);
  });
}
