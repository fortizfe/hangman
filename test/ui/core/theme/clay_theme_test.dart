import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';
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

    // FilledButton never clips, so the shine takes the button's own shape.
    testWidgets(
      'Plastilina $name: the shine fills the button, corners and all',
      (tester) async {
        const corners = BorderRadius.all(Radius.circular(9));
        await tester.pumpWidget(
          testApp(
            theme: theme,
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FilledButton(onPressed: () {}, child: const Text('Botón')),
                  FilledButton(
                    onPressed: () {},
                    style: const ButtonStyle(
                      shape: WidgetStatePropertyAll(
                        RoundedRectangleBorder(borderRadius: corners),
                      ),
                    ),
                    child: const Text('Tecla'),
                  ),
                ],
              ),
            ),
          ),
        );

        for (final (label, radius) in [
          ('Botón', AppShape.clay.radiusButton),
          ('Tecla', corners),
        ]) {
          final button = find.widgetWithText(FilledButton, label);
          final shine = find.descendant(
            of: button,
            matching: find.byWidgetPredicate(
              (w) =>
                  w is DecoratedBox &&
                  w.decoration is ShapeDecoration &&
                  (w.decoration as ShapeDecoration).gradient != null,
            ),
          );
          final decoration =
              tester.widget<DecoratedBox>(shine).decoration as ShapeDecoration;
          expect(
            decoration.shape,
            RoundedRectangleBorder(borderRadius: radius),
          );
          expect(
            tester.getSize(shine),
            tester.getSize(
              find.descendant(of: button, matching: find.byType(Material)),
            ),
          );
        }
      },
    );
  }

  // At 200 % a label takes two lines and fills the button: in a 106 px one its
  // letters start 10 px from the top and end 10 px from the foot.
  const letters = 10 / 106;

  for (final (name, theme, p) in [
    ('light', AppTheme.clayLight(), AppPalette.clayLight),
    ('dark', AppTheme.clayDark(), AppPalette.clayDark),
  ]) {
    testWidgets('Plastilina $name: text reads under the shine and the shade', (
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
      final gradient =
          tester
                  .widgetList<DecoratedBox>(
                    find.descendant(
                      of: find.byType(FilledButton),
                      matching: find.byType(DecoratedBox),
                    ),
                  )
                  .map((box) => box.decoration)
                  .whereType<ShapeDecoration>()
                  .single
                  .gradient!
              as LinearGradient;

      /// The colour the gradient paints [t] down the button.
      Color at(double t) {
        final stops = gradient.stops!;
        var i = 0;
        while (i < stops.length - 2 && t > stops[i + 1]) {
          i++;
        }
        return Color.lerp(
          gradient.colors[i],
          gradient.colors[i + 1],
          (t - stops[i]) / (stops[i + 1] - stops[i]),
        )!;
      }

      for (final (text, fill) in [
        (p.onAccent, p.accent),
        (p.ink, p.surface),
        (p.ink, p.muted),
        (p.onHit, p.hit),
        (p.onPiece, p.sunflower),
      ]) {
        for (final t in [letters, 1 - letters]) {
          expect(
            contrastRatio(text, Color.alphaBlend(at(t), fill)),
            greaterThan(4.5),
            reason: '$text on $fill at $t',
          );
        }
      }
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
