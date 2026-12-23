import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/comic_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  for (final (name, theme, palette, drawing) in [
    (
      'light',
      AppTheme.comicLight(),
      AppPalette.comicLight,
      ComicDrawingPalette.light,
    ),
    (
      'dark',
      AppTheme.comicDark(),
      AppPalette.comicDark,
      ComicDrawingPalette.dark,
    ),
  ]) {
    test('Cómic $name: palette, shape, drawing and Comic Neue', () {
      expect(theme.extension<AppPalette>(), palette);
      expect(theme.extension<AppShape>(), AppShape.comic);
      expect(theme.extension<ComicDrawingPalette>(), drawing);
      final text = theme.textTheme;
      for (final style in [
        text.displaySmall,
        text.headlineMedium,
        text.bodyLarge,
        text.labelLarge,
      ]) {
        expect(style!.fontFamily, 'Comic Neue');
        expect(style.fontWeight, FontWeight.w700);
      }
    });

    // The ink outlines every piece of the drawing and the text sits on the
    // dots of the background.
    test('$name: ink and text stand out over the halftone dots', () {
      expect(contrastRatio(drawing.ink, drawing.dot), greaterThan(3));
      expect(contrastRatio(drawing.ink, palette.background), greaterThan(3));
      for (final colour in [palette.ink, palette.inkSoft, palette.error]) {
        expect(contrastRatio(colour, drawing.dot), greaterThan(4.5));
      }
    });
  }

  // A red ring would read as a mistake in the field being typed in.
  test('light: focus is blue, unlike the red of an error', () {
    expect(AppPalette.comicLight.focusRing, AppPalette.comicLight.cobalt);
  });

  test('nearly square pieces, a thick outline and a slanted shadow', () {
    const shape = AppShape.comic;
    expect(shape.outlineWidth, 3.5);
    expect(shape.radiusControl, BorderRadius.circular(4));
    expect(shape.radiusButton, BorderRadius.circular(6));
    expect(shape.sink(shape.pieceDepth), const Offset(2, 4));
    expect(shape.sink(shape.buttonDepth), const Offset(3, 6));
  });
}
