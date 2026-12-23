import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/reef_scenery_painter.dart';
import 'package:hangman/ui/core/widgets/clay_scenery_painter.dart';
import 'package:hangman/ui/core/theme/chalk_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/chalkboard_painter.dart';
import 'package:hangman/ui/core/theme/glass_drawing_palette.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/pixel_landscape_painter.dart';
import 'package:hangman/ui/core/widgets/screen_scaffold.dart';
import 'package:hangman/ui/core/widgets/sky_painter.dart';
import 'package:hangman/ui/core/widgets/stars_painter.dart';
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

  Finder sky() => find.byWidgetPredicate(
    (w) => w is CustomPaint && w.painter is SkyPainter,
  );

  Finder stars() => find.byWidgetPredicate(
    (w) => w is CustomPaint && w.painter is StarsPainter,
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

  for (final (name, theme) in [
    ('Bloques', AppTheme.light()),
    ('Papel', AppTheme.paperDark()),
  ]) {
    testWidgets('$name: a plain screen with no sky', (tester) async {
      await tester.pumpWidget(screen(theme));

      expect(own(Scaffold), findsOneWidget);
      expect(sky(), findsNothing);
      expect(stars(), findsNothing);
      expect(chalkboard(), findsNothing);
      expect(
        tester.widget<ColoredBox>(own(ColoredBox).first).color,
        theme.scaffoldBackgroundColor,
      );
    });
  }

  testWidgets('Cristal: three clouds over its own opaque background', (
    tester,
  ) async {
    await tester.pumpWidget(screen(AppTheme.glassLight()));

    const cloud = Color(0xD9FFFFFF);
    expect(
      tester.renderObject(sky()),
      paints
        ..path(color: cloud)
        ..path(color: cloud)
        ..path(color: cloud),
    );
    expect(tester.getSize(sky()), tester.getSize(find.byType(ScreenScaffold)));
    expect(
      tester.widget<Scaffold>(own(Scaffold)).backgroundColor,
      Colors.transparent,
    );
    // Opaque behind the clouds, or two screens would show during a transition.
    expect(
      tester
          .widget<ColoredBox>(
            find.ancestor(of: sky(), matching: find.byType(ColoredBox)).first,
          )
          .color,
      AppPalette.glassLight.background,
    );
  });

  testWidgets('Constelación: a still starry sky over its own background', (
    tester,
  ) async {
    await tester.pumpWidget(screen(AppTheme.constellationDark()));

    final sky = tester.renderObject(stars());
    const colour = Color(0x29FFFFFF);
    var pattern = paints..circle(color: colour, radius: 1.6);
    for (var i = 1; i < 28; i++) {
      pattern = pattern..circle(color: colour);
    }
    expect(sky, pattern);
    expect(
      tester.getSize(stars()),
      tester.getSize(find.byType(ScreenScaffold)),
    );
    expect(
      tester
          .widget<ColoredBox>(
            find.ancestor(of: stars(), matching: find.byType(ColoredBox)).first,
          )
          .color,
      AppPalette.constellationDark.background,
    );
  });

  test('every star is inside the screen, whatever its size', () {
    const painter = StarsPainter(Color(0xFFFFFFFF));
    for (final size in const [Size(320, 320), Size(1180, 820)]) {
      for (final centre in painter.centres(size)) {
        expect((Offset.zero & size).contains(centre), isTrue);
      }
    }
  });

  test('the stars repaint only when their colour changes', () {
    const a = StarsPainter(Color(0x29FFFFFF));

    expect(a.shouldRepaint(const StarsPainter(Color(0x29FFFFFF))), isFalse);
    expect(a.shouldRepaint(const StarsPainter(Color(0x244B3FD1))), isTrue);
  });

  testWidgets('the body is laid out the same with and without sky', (
    tester,
  ) async {
    await tester.pumpWidget(screen(AppTheme.light()));
    final plain = tester.getRect(find.byKey(bodyKey));

    await tester.pumpWidget(screen(AppTheme.glassLight()));
    await tester.pumpAndSettle();

    expect(tester.getRect(find.byKey(bodyKey)), plain);
  });

  testWidgets('no cloud spills outside its screen', (tester) async {
    await tester.pumpWidget(screen(AppTheme.glassLight()));

    expect(
      tester.renderObject(sky()),
      paints..clipRect(rect: Offset.zero & tester.getSize(sky())),
    );
  });

  test('repaints only when the cloud colour changes', () {
    final light = SkyPainter(GlassDrawingPalette.light.cloud);

    expect(
      light.shouldRepaint(SkyPainter(GlassDrawingPalette.light.cloud)),
      isFalse,
    );
    expect(
      light.shouldRepaint(SkyPainter(GlassDrawingPalette.dark.cloud)),
      isTrue,
    );
  });
}
