import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  for (final (name, theme, palette, drawing) in [
    (
      'light',
      AppTheme.clayLight(),
      AppPalette.clayLight,
      ClayDrawingPalette.light,
    ),
    ('dark', AppTheme.clayDark(), AppPalette.clayDark, ClayDrawingPalette.dark),
  ]) {
    test('Plastilina $name: palette, shape, drawing and Sniglet', () {
      expect(theme.extension<AppPalette>(), palette);
      expect(theme.extension<AppShape>(), AppShape.clay);
      expect(theme.extension<ClayDrawingPalette>(), drawing);
      expect(theme.textTheme.bodyLarge!.fontFamily, 'Sniglet');
    });

    test('Plastilina $name: heavy titles, everything else regular', () {
      final text = theme.textTheme;
      expect(text.displaySmall!.fontWeight, FontWeight.w800);
      expect(text.displayMedium!.fontWeight, FontWeight.w800);
      for (final style in [
        text.headlineMedium,
        text.headlineSmall,
        text.titleLarge,
        text.titleMedium,
        text.bodyLarge,
        text.labelLarge,
      ]) {
        expect(style!.fontWeight, FontWeight.w400);
      }
    });

    testWidgets('Plastilina $name: a button shines over all its face', (
      tester,
    ) async {
      await tester.pumpWidget(
        testApp(
          theme: theme,
          Center(
            child: FilledButton(onPressed: () {}, child: const Text('Pieza')),
          ),
        ),
      );

      final gloss = find.byWidgetPredicate(
        (w) =>
            w is DecoratedBox &&
            w.decoration is BoxDecoration &&
            (w.decoration as BoxDecoration).gradient != null,
      );
      final face = find.descendant(
        of: find.byType(FilledButton),
        matching: find.byType(Material),
      );
      expect(tester.getSize(gloss), tester.getSize(face));
    });
  }

  test('the other themes keep flat buttons', () {
    for (final theme in [AppTheme.light(), AppTheme.pixelLight()]) {
      expect(theme.filledButtonTheme.style!.backgroundBuilder, isNull);
    }
  });

  test('a squashing press on a short edge', () {
    const clay = AppShape.clay;
    expect(
      (clay.outlineWidth, clay.pieceDepth, clay.buttonDepth),
      (1.5, 4.0, 6.0),
    );
    expect((clay.pressedScale, clay.pressedScaleX), (0.88, 1.05));
  });
}
