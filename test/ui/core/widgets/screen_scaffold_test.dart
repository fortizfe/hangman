import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';
import 'package:hangman/ui/core/theme/comic_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/halftone_painter.dart';
import 'package:hangman/ui/core/theme/jungle_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/jungle_scenery_painter.dart';
import 'package:hangman/ui/core/theme/polar_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/polar_scenery_painter.dart';
import 'package:hangman/ui/core/widgets/reef_scenery_painter.dart';
import 'package:hangman/ui/core/widgets/clay_scenery_painter.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/chalkboard_painter.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/pixel_landscape_painter.dart';
import 'package:hangman/ui/core/widgets/screen_scaffold.dart';
import 'package:hangman/ui/core/theme/circus_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/circus_scenery_painter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  const bodyKey = ValueKey('body');

  Widget screen(ThemeData theme) => testApp(
    theme: theme,
    const ScreenScaffold(body: SizedBox(key: bodyKey, width: 100, height: 100)),
  );

  Finder own(Type type) => find.descendant(
    of: find.byType(ScreenScaffold),
    matching: find.byType(type),
  );

  Finder chalkboard() => find.byWidgetPredicate(
    (w) => w is CustomPaint && w.painter is ChalkboardPainter,
  );

  testWidgets('Pizarra: the notebook or board behind the screen', (
    tester,
  ) async {
    for (final (theme, palette) in [
      (AppTheme.chalkLight(), ChalkDrawingPalette.light),
      (AppTheme.chalkDark(), ChalkDrawingPalette.dark),
    ]) {
      await tester.pumpWidget(screen(theme));
      await tester.pumpAndSettle();

      expect(
        tester.widget<CustomPaint>(chalkboard()).painter,
        isA<ChalkboardPainter>().having((p) => p.palette, 'palette', palette),
      );
      expect(
        tester.widget<Scaffold>(own(Scaffold)).backgroundColor,
        Colors.transparent,
      );
    }
  });

  testWidgets('Píxel: the pixel landscape behind the screen', (tester) async {
    for (final (theme, palette) in [
      (AppTheme.pixelLight(), PixelDrawingPalette.light),
      (AppTheme.pixelDark(), PixelDrawingPalette.dark),
    ]) {
      await tester.pumpWidget(screen(theme));
      await tester.pumpAndSettle();

      final landscape = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is PixelLandscapePainter,
      );
      expect(
        tester.widget<CustomPaint>(landscape).painter,
        isA<PixelLandscapePainter>().having(
          (p) => p.palette,
          'palette',
          palette,
        ),
      );
    }
  });

  testWidgets('Plastilina: waves of clay behind the screen', (tester) async {
    for (final (theme, palette) in [
      (AppTheme.clayLight(), ClayDrawingPalette.light),
      (AppTheme.clayDark(), ClayDrawingPalette.dark),
    ]) {
      await tester.pumpWidget(screen(theme));
      await tester.pumpAndSettle();

      final scenery = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is ClaySceneryPainter,
      );
      expect(
        tester.widget<CustomPaint>(scenery).painter,
        isA<ClaySceneryPainter>().having((p) => p.palette, 'palette', palette),
      );
    }
  });

  testWidgets('Arrecife: the sea behind the screen', (tester) async {
    for (final (theme, palette) in [
      (AppTheme.reefLight(), ReefDrawingPalette.light),
      (AppTheme.reefDark(), ReefDrawingPalette.dark),
    ]) {
      await tester.pumpWidget(screen(theme));
      await tester.pumpAndSettle();

      final scenery = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is ReefSceneryPainter,
      );
      expect(
        tester.widget<CustomPaint>(scenery).painter,
        isA<ReefSceneryPainter>().having((p) => p.palette, 'palette', palette),
      );
    }
  });

  testWidgets('Cómic: halftone dots behind the screen', (tester) async {
    for (final (theme, palette) in [
      (AppTheme.comicLight(), ComicDrawingPalette.light),
      (AppTheme.comicDark(), ComicDrawingPalette.dark),
    ]) {
      await tester.pumpWidget(screen(theme));
      await tester.pumpAndSettle();

      final dots = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is HalftonePainter,
      );
      expect(
        tester.widget<CustomPaint>(dots).painter,
        isA<HalftonePainter>().having((p) => p.colour, 'colour', palette.dot),
      );
    }
  });

  testWidgets('Polo Norte: snow behind the screen', (tester) async {
    for (final (theme, palette) in [
      (AppTheme.polarLight(), PolarDrawingPalette.light),
      (AppTheme.polarDark(), PolarDrawingPalette.dark),
    ]) {
      await tester.pumpWidget(screen(theme));
      await tester.pumpAndSettle();

      final snow = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is PolarSceneryPainter,
      );
      expect(
        tester.widget<CustomPaint>(snow).painter,
        isA<PolarSceneryPainter>().having((p) => p.palette, 'palette', palette),
      );
    }
  });

  testWidgets('Circo: the awning and bulbs keep to the safe area', (
    tester,
  ) async {
    const insets = EdgeInsets.only(top: 47, bottom: 34);
    for (final (theme, palette) in [
      (AppTheme.circusLight(), CircusDrawingPalette.light),
      (AppTheme.circusDark(), CircusDrawingPalette.dark),
    ]) {
      await tester.pumpWidget(
        MediaQuery(
          data: const MediaQueryData(padding: insets),
          child: screen(theme),
        ),
      );
      await tester.pumpAndSettle();
      final paint = tester.widget<CustomPaint>(
        find.byWidgetPredicate(
          (w) => w is CustomPaint && w.painter is CircusSceneryPainter,
        ),
      );
      final painter = paint.painter! as CircusSceneryPainter;
      expect(painter.palette, palette);
      expect(painter.safeArea, insets);
    }
  });

  testWidgets('Selva: big leaves behind the screen', (tester) async {
    for (final (theme, palette) in [
      (AppTheme.jungleLight(), JungleDrawingPalette.light),
      (AppTheme.jungleDark(), JungleDrawingPalette.dark),
    ]) {
      await tester.pumpWidget(screen(theme));
      await tester.pumpAndSettle();

      final leaves = find.byWidgetPredicate(
        (w) => w is CustomPaint && w.painter is JungleSceneryPainter,
      );
      expect(
        tester.widget<CustomPaint>(leaves).painter,
        isA<JungleSceneryPainter>().having(
          (p) => p.colour,
          'colour',
          palette.backdrop,
        ),
      );
    }
  });

  for (final (name, theme) in [
    ('Bloques', AppTheme.light()),
    ('Bloques dark', AppTheme.dark()),
  ]) {
    testWidgets('$name: a plain screen with no scenery', (tester) async {
      await tester.pumpWidget(screen(theme));

      expect(own(Scaffold), findsOneWidget);
      expect(chalkboard(), findsNothing);
      expect(
        tester.widget<ColoredBox>(own(ColoredBox).first).color,
        theme.scaffoldBackgroundColor,
      );
    });
  }

  testWidgets('the body is laid out the same with and without scenery', (
    tester,
  ) async {
    await tester.pumpWidget(screen(AppTheme.light()));
    final plain = tester.getRect(find.byKey(bodyKey));

    await tester.pumpWidget(screen(AppTheme.chalkLight()));
    await tester.pumpAndSettle();

    expect(tester.getRect(find.byKey(bodyKey)), plain);
  });
}
