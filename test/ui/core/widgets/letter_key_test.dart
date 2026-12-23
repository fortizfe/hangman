import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/widgets/block_pressable.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/shape_theme.dart';
import '../../../helpers/test_app.dart';

void main() {
  const palette = AppPalette.light;

  Widget key(LetterState state, {double size = 52, VoidCallback? onPressed}) =>
      testApp(
        Center(
          child: LetterKey(
            letter: 'M',
            state: state,
            size: size,
            onPressed: onPressed ?? () {},
          ),
        ),
      );

  ButtonStyle styleOf(WidgetTester tester) =>
      tester.widget<FilledButton>(find.byType(FilledButton)).style!;

  testWidgets('an untried key is a block that sinks and guesses', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(key(LetterState.untried, onPressed: () => taps++));

    final block = tester.widget<BlockPressable>(find.byType(BlockPressable));
    expect(block.enabled, isTrue);
    expect(styleOf(tester).backgroundColor!.resolve({}), palette.surface);
    expect(styleOf(tester).foregroundColor!.resolve({}), palette.ink);
    await tester.tap(find.text('M'));
    expect(taps, 1);
  });

  testWidgets('a round key still answers on the corners of its square', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      testApp(
        theme: AppTheme.reefLight(),
        Center(
          child: LetterKey(
            letter: 'M',
            state: LetterState.untried,
            size: LetterKey.minSize,
            onPressed: () => taps++,
          ),
        ),
      ),
    );

    final square = tester.getRect(find.byType(FilledButton));
    for (final corner in [
      square.topLeft + const Offset(2, 2),
      square.topRight + const Offset(-2, 2),
      square.bottomLeft + const Offset(2, -2),
      square.bottomRight + const Offset(-2, -2),
    ]) {
      await tester.tapAt(corner);
    }
    expect(taps, 4);
  });

  testWidgets('the key takes the size the keyboard gives it', (tester) async {
    await tester.pumpWidget(key(LetterState.untried, size: 49));
    expect(tester.getSize(find.byType(FilledButton)), const Size.square(49));
  });

  testWidgets('a hit is sunflower with a ✓ and no longer sinks', (
    tester,
  ) async {
    await tester.pumpWidget(key(LetterState.hit));

    expect(styleOf(tester).backgroundColor!.resolve({}), palette.sunflower);
    expect(styleOf(tester).foregroundColor!.resolve({}), palette.onPiece);
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    expect(
      tester.widget<BlockPressable>(find.byType(BlockPressable)).enabled,
      isFalse,
    );
  });

  testWidgets('the mark on a translucent theme is drawn with an opaque fill', (
    tester,
  ) async {
    const glass = AppPalette.glassLight;
    await tester.pumpWidget(
      testApp(
        theme: themeWith(AppShape.glass, palette: glass),
        Center(
          child: LetterKey(
            letter: 'M',
            state: LetterState.hit,
            onPressed: () {},
          ),
        ),
      ),
    );

    final mark = tester.widget<Icon>(find.byIcon(Icons.check_rounded));
    expect(mark.color, glass.solidSurface);
  });

  testWidgets('a miss is grey, crossed out, with a ✗', (tester) async {
    await tester.pumpWidget(key(LetterState.miss));

    expect(styleOf(tester).backgroundColor!.resolve({}), palette.muted);
    expect(find.byIcon(Icons.close_rounded), findsOneWidget);
    final letter = tester.widget<Text>(find.text('M'));
    expect(letter.style!.decoration, TextDecoration.lineThrough);
    expect(
      tester.widget<BlockPressable>(find.byType(BlockPressable)).enabled,
      isFalse,
    );
  });

  for (final (state, icon) in [
    (LetterState.hit, Icons.check_rounded),
    (LetterState.miss, Icons.close_rounded),
  ]) {
    testWidgets('${state.name}: the mark is a corner badge, off the letter', (
      tester,
    ) async {
      await tester.pumpWidget(key(state));

      final keyRect = tester.getRect(find.byType(FilledButton));
      final letter = tester.getRect(find.text('M'));
      final mark = tester.getRect(find.byIcon(icon));
      expect(letter.overlaps(mark), isFalse);
      expect(mark.center.dx, greaterThan(letter.right));
      expect(mark.center.dy, lessThan(letter.top));
      expect(mark.center.dx, lessThanOrEqualTo(keyRect.right));
    });
  }

  testWidgets('keys use the control radius of the theme', (tester) async {
    await tester.pumpWidget(key(LetterState.untried));

    final shape = styleOf(tester).shape!.resolve({})! as RoundedRectangleBorder;
    expect(shape.borderRadius, BorderRadius.circular(AppSpacing.radiusControl));
    expect(
      tester.widget<BlockPressable>(find.byType(BlockPressable)).borderRadius,
      BorderRadius.circular(AppSpacing.radiusControl),
    );
  });

  testWidgets('the outline stays; keyboard focus shows the block ring', (
    tester,
  ) async {
    await tester.pumpWidget(key(LetterState.untried));

    expect(
      styleOf(tester).side!.resolve({WidgetState.focused}),
      BorderSide(color: palette.outline, width: AppSpacing.outlineWidth),
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    expect(find.byKey(BlockPressable.focusRingKey), findsOneWidget);
  });

  testWidgets('screen readers hear the letter and its state', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(key(LetterState.miss));
    expect(
      tester.getSemantics(find.byType(LetterKey)),
      isSemantics(label: 'M', value: 'fallo', isButton: true),
    );
    handle.dispose();
  });

  testWidgets('a hit takes the hit colours of the palette', (tester) async {
    const hit = Color(0xFF23786A);
    const onHit = Color(0xFFFFFFFF);
    await tester.pumpWidget(
      testApp(
        theme: themeWith(
          AppShape.blocks,
          palette: palette.copyWith(hit: hit, onHit: onHit),
        ),
        Center(
          child: LetterKey(
            letter: 'M',
            state: LetterState.hit,
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(styleOf(tester).backgroundColor!.resolve({}), hit);
    expect(styleOf(tester).foregroundColor!.resolve({}), onHit);
  });

  testWidgets('with the Papel shape: radius 12, 2 px outline, shadow of 3', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        theme: themeWith(AppShape.paper),
        Center(
          child: LetterKey(
            letter: 'M',
            state: LetterState.untried,
            onPressed: () {},
          ),
        ),
      ),
    );

    final shape = styleOf(tester).shape!.resolve({})! as RoundedRectangleBorder;
    expect(shape.borderRadius, BorderRadius.circular(12));
    expect(
      styleOf(tester).side!.resolve({}),
      BorderSide(color: palette.outline, width: 2),
    );
    expect(
      tester.widget<BlockPressable>(find.byType(BlockPressable)).depth,
      isNull,
    );
    expect(
      tester.getRect(find.byKey(BlockPressable.shadowKey)).top -
          tester.getRect(find.byType(FilledButton)).top,
      3,
    );
  });
}
