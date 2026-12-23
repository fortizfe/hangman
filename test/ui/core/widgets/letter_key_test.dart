import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/alphabet.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/ticket_border.dart';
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

  // At 200 % the tail of Quicksand's Q would hang out of the circle.
  testWidgets('no letter sticks out of a round key with large text', (
    tester,
  ) async {
    const size = LetterKey.minSize;
    const scale = 4.0;
    final ink = AppPalette.reefLight.ink.toARGB32() & 0xFFFFFF;
    for (final letter in alphabetFor('es')) {
      final boundary = GlobalKey();
      await tester.pumpWidget(
        testApp(
          theme: AppTheme.reefLight(),
          textScaler: const TextScaler.linear(2),
          Center(
            child: RepaintBoundary(
              key: boundary,
              child: LetterKey(
                letter: letter,
                state: LetterState.untried,
                size: size,
                onPressed: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      var farthest = 0.0;
      await tester.runAsync(() async {
        final render =
            boundary.currentContext!.findRenderObject()!
                as RenderRepaintBoundary;
        final image = await render.toImage(pixelRatio: scale);
        final pixels = (await image.toByteData())!;
        for (var i = 0; i < pixels.lengthInBytes; i += 4) {
          if (pixels.getUint32(i) >> 8 != ink) continue;
          final at = Offset(
            (i ~/ 4 % image.width + 0.5) / scale,
            (i ~/ 4 ~/ image.width + 0.5) / scale,
          );
          farthest = math.max(
            farthest,
            (at - const Offset(size / 2, size / 2)).distance,
          );
        }
        image.dispose();
      });
      expect(farthest, greaterThan(0), reason: letter);
      expect(farthest, lessThan(size / 2), reason: letter);
    }
  });

  testWidgets('keys of the other themes grow with the text up to 200 %', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        textScaler: const TextScaler.linear(2),
        Center(
          child: LetterKey(
            letter: 'Q',
            state: LetterState.untried,
            onPressed: () {},
          ),
        ),
      ),
    );

    final text = tester.widget<RichText>(
      find.descendant(
        of: find.byType(LetterKey),
        matching: find.byType(RichText),
      ),
    );
    expect(text.textScaler.scale(10), 20);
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

  testWidgets('with another shape: radius 12, 2 px outline, shadow of 3', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        theme: themeWith(otherShape),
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

  testWidgets('in Circo only a hit key is punched, and it keeps its edge', (
    tester,
  ) async {
    for (final state in LetterState.values) {
      await tester.pumpWidget(
        testApp(
          theme: AppTheme.circusLight(),
          Center(
            child: LetterKey(letter: 'M', state: state, onPressed: () {}),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        styleOf(tester).shape!.resolve({}),
        state == LetterState.hit
            ? isA<TicketBorder>()
            : isA<RoundedRectangleBorder>(),
      );
      expect(find.byKey(BlockPressable.shadowKey), findsOneWidget);
    }
  });

  Widget circusKey(String letter, LetterState state, double scale) => testApp(
    theme: AppTheme.circusLight(),
    MediaQuery(
      data: MediaQueryData(textScaler: TextScaler.linear(scale)),
      child: Center(
        child: LetterKey(
          letter: letter,
          state: state,
          size: LetterKey.minSize,
          onPressed: () {},
        ),
      ),
    ),
  );

  testWidgets('in Circo no letter reaches the notches at 200%', (tester) async {
    final room =
        LetterKey.minSize -
        2 * (TicketBorder.notch + AppShape.circus.outlineWidth);
    for (final letter in alphabetFor('es')) {
      await tester.pumpWidget(circusKey(letter, LetterState.hit, 2));
      await tester.pumpAndSettle();
      // The rect, not the size: it counts the shrinking of a wide letter.
      expect(
        tester.getRect(find.text(letter)).width,
        lessThanOrEqualTo(room + 0.01),
        reason: letter,
      );
    }
  });

  testWidgets('in Circo a letter that fits grows to 200%', (tester) async {
    for (final state in [LetterState.untried, LetterState.hit]) {
      await tester.pumpWidget(circusKey('I', state, 1));
      await tester.pumpAndSettle();
      final normal = tester.getRect(find.text('I')).width;
      await tester.pumpWidget(circusKey('I', state, 2));
      await tester.pumpAndSettle();
      expect(
        tester.getRect(find.text('I')).width,
        closeTo(2 * normal, 0.5),
        reason: '$state',
      );
    }
  });
}
