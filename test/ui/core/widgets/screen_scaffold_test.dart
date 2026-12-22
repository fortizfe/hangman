import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/glass_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/screen_scaffold.dart';
import 'package:hangman/ui/core/widgets/sky_painter.dart';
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

  for (final (name, theme) in [
    ('Bloques', AppTheme.light()),
    ('Papel', AppTheme.paperDark()),
  ]) {
    testWidgets('$name: a plain screen with no sky', (tester) async {
      await tester.pumpWidget(screen(theme));

      expect(own(Scaffold), findsOneWidget);
      expect(sky(), findsNothing);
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
