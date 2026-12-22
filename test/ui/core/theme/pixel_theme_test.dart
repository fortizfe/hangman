import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  for (final (name, theme, palette, drawing) in [
    (
      'light',
      AppTheme.pixelLight(),
      AppPalette.pixelLight,
      PixelDrawingPalette.light,
    ),
    (
      'dark',
      AppTheme.pixelDark(),
      AppPalette.pixelDark,
      PixelDrawingPalette.dark,
    ),
  ]) {
    test('Píxel $name: palette, shape and drawing colours', () {
      expect(theme.extension<AppPalette>(), palette);
      expect(theme.extension<AppShape>(), AppShape.pixel);
      expect(theme.extension<PixelDrawingPalette>(), drawing);
    });

    test('Píxel $name: Jersey 10, bigger letters on the same lines', () {
      final blocks = AppTheme.light().textTheme;
      for (final (pixel, other) in [
        (theme.textTheme.headlineMedium!, blocks.headlineMedium!),
        (theme.textTheme.bodyLarge!, blocks.bodyLarge!),
      ]) {
        expect(pixel.fontFamily, 'Jersey 10');
        expect(pixel.fontSize, closeTo(other.fontSize! * 1.32, 1e-9));
        expect(
          pixel.fontSize! * pixel.height!,
          closeTo(other.fontSize! * other.height!, 1e-9),
        );
        expect(pixel.fontWeight, FontWeight.w400);
      }
    });
  }

  test('notched corners, a short edge and a dry press', () {
    const pixel = AppShape.pixel;
    expect(
      (pixel.outlineWidth, pixel.pieceDepth, pixel.buttonDepth),
      (3.0, 3.0, 5.0),
    );
    expect((pixel.stepped, pixel.pressDuration), (true, Duration.zero));
  });
}
