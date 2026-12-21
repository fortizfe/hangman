import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/widgets/block_button.dart';
import 'package:hangman/ui/core/widgets/block_pressable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/shape_theme.dart';
import '../../../helpers/test_app.dart';

void main() {
  const palette = AppPalette.light;

  ButtonStyle styleOf(WidgetTester tester) =>
      tester.widget<FilledButton>(find.byType(FilledButton)).style!;

  testWidgets('main block: accent fill, its text colour, icon and label', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      testApp(
        BlockButton(
          color: palette.accent,
          icon: Icons.star_rounded,
          label: const Text('Hola'),
          onPressed: () => taps++,
        ),
      ),
    );

    expect(find.byType(BlockPressable), findsOneWidget);
    expect(find.byIcon(Icons.star_rounded), findsOneWidget);
    expect(styleOf(tester).backgroundColor!.resolve({}), palette.accent);
    expect(styleOf(tester).foregroundColor!.resolve({}), palette.onAccent);
    await tester.tap(find.text('Hola'));
    expect(taps, 1);
  });

  testWidgets('a piece-coloured block writes in onPiece', (tester) async {
    await tester.pumpWidget(
      testApp(
        BlockButton(
          color: palette.mint,
          icon: Icons.play_arrow_rounded,
          label: const Text('Empezar'),
          onPressed: () {},
        ),
      ),
    );

    expect(styleOf(tester).backgroundColor!.resolve({}), palette.mint);
    expect(styleOf(tester).foregroundColor!.resolve({}), palette.onPiece);
  });

  testWidgets('a chunky block: 3 px outline, radius 20, at least 64 tall', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        BlockButton(
          color: palette.accent,
          icon: Icons.star_rounded,
          label: const Text('Hola'),
          onPressed: () {},
        ),
      ),
    );

    final button = find.byType(FilledButton);
    expect(tester.getSize(button).height, greaterThanOrEqualTo(64));
    final shape =
        Theme.of(tester.element(button)).filledButtonTheme.style!.shape!
                .resolve({})!
            as RoundedRectangleBorder;
    expect(shape.borderRadius, BorderRadius.circular(AppSpacing.radiusButton));
    expect(
      tester.widget<BlockPressable>(find.byType(BlockPressable)).borderRadius,
      BorderRadius.circular(AppSpacing.radiusButton),
    );
    expect(
      Theme.of(tester.element(button)).filledButtonTheme.style!.side!
          .resolve({}),
      BorderSide(color: palette.outline, width: AppSpacing.outlineWidth),
    );
  });

  testWidgets('secondary: surface with ink and the 3 px outline', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      testApp(
        BlockButton.secondary(
          icon: Icons.home_rounded,
          label: const Text('Menú'),
          onPressed: () => taps++,
        ),
      ),
    );

    final style = styleOf(tester);
    expect(find.byType(BlockPressable), findsOneWidget);
    expect(style.backgroundColor!.resolve({}), palette.surface);
    expect(style.foregroundColor!.resolve({}), palette.ink);
    expect(
      style.side!.resolve({}),
      BorderSide(color: palette.outline, width: AppSpacing.outlineWidth),
    );
    expect(
      style.side!.resolve({WidgetState.focused}),
      BorderSide(color: palette.outline, width: AppSpacing.outlineWidth),
    );
    await tester.tap(find.text('Menú'));
    expect(taps, 1);
  });

  testWidgets('no ink splash: the block itself gives the feedback', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        BlockButton(
          color: palette.accent,
          icon: Icons.star_rounded,
          label: const Text('Hola'),
          onPressed: () {},
        ),
      ),
    );

    expect(styleOf(tester).splashFactory, NoSplash.splashFactory);
  });

  testWidgets('works from the keyboard with Enter', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      testApp(
        BlockButton(
          color: palette.accent,
          icon: Icons.star_rounded,
          label: const Text('Hola'),
          onPressed: () => taps++,
        ),
      ),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(taps, 1);
  });

  testWidgets('focus given by code under a finger keeps the outline, no ring', (
    tester,
  ) async {
    // Like «Otra palabra» or «Revancha», focused when they appear.
    final focus = FocusNode();
    addTearDown(focus.dispose);
    await tester.pumpWidget(
      testApp(
        BlockButton(
          color: palette.accent,
          icon: Icons.refresh_rounded,
          label: const Text('Otra palabra'),
          onPressed: () {},
          focusNode: focus,
        ),
      ),
    );
    await tester.tap(find.text('Otra palabra'));
    focus.requestFocus();
    await tester.pumpAndSettle();
    expect(FocusManager.instance.highlightMode, FocusHighlightMode.touch);

    final button = find.byType(FilledButton);
    final side = tester.widget<FilledButton>(button).style!.side!.resolve({
      WidgetState.focused,
    });
    expect(side!.color, palette.outline);
    expect(find.byKey(BlockPressable.focusRingKey), findsNothing);
  });

  testWidgets('keyboard focus shows the ring around the block', (tester) async {
    await tester.pumpWidget(
      testApp(
        BlockButton(
          color: palette.accent,
          icon: Icons.star_rounded,
          label: const Text('Hola'),
          onPressed: () {},
        ),
      ),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(find.byKey(BlockPressable.focusRingKey), findsOneWidget);
  });

  testWidgets('with the Papel shape: radius 20, 2 px outline, shadow of 5', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        theme: themeWith(AppShape.paper),
        BlockButton(
          color: palette.accent,
          icon: Icons.star_rounded,
          label: const Text('Hola'),
          onPressed: () {},
        ),
      ),
    );

    expect(
      styleOf(tester).side!.resolve({}),
      BorderSide(color: palette.outline, width: 2),
    );
    expect(
      tester.widget<BlockPressable>(find.byType(BlockPressable)).depth,
      AppShape.paper.buttonDepth,
    );
    expect(
      tester.getRect(find.byKey(BlockPressable.shadowKey)).top -
          tester.getRect(find.byType(FilledButton)).top,
      5,
    );
  });
}
