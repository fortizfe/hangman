import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/motion_tokens.dart';
import 'package:hangman/ui/core/widgets/block_pressable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/shape_theme.dart';
import '../../../helpers/test_app.dart';

void main() {
  const childKey = ValueKey('block-child');
  final slanted = AppShape.blocks.copyWith(pieceDepth: 4, slant: 0.5);

  Widget block({bool reduceMotion = false, ThemeData? theme}) {
    final app = testApp(
      theme: theme,
      Center(
        child: BlockPressable(
          borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
          child: TextButton(
            key: childKey,
            onPressed: () {},
            child: const Text('Pieza'),
          ),
        ),
      ),
    );
    return reduceMotion
        ? MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: app,
          )
        : app;
  }

  double childTop(WidgetTester tester) =>
      tester.getRect(find.byKey(childKey)).top;

  testWidgets('sits on a solid shadow one block deep', (tester) async {
    await tester.pumpWidget(block());

    final shadow = find.byKey(BlockPressable.shadowKey);
    expect(shadow, findsOneWidget);
    final decoration =
        tester.widget<DecoratedBox>(shadow).decoration as BoxDecoration;
    expect(decoration.color, AppPalette.light.shadow);
    expect(
      tester.getRect(shadow).top - childTop(tester),
      AppSpacing.blockDepth,
    );
    // The space under the block is reserved, so the shadow covers nothing.
    expect(
      tester.getSize(find.byType(BlockPressable)).height,
      tester.getSize(find.byKey(childKey)).height + AppSpacing.blockDepth,
    );
  });

  testWidgets('the depth of the shadow comes from the theme shape', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        theme: themeWith(otherShape),
        Center(
          child: BlockPressable(
            borderRadius: BorderRadius.circular(12),
            child: TextButton(
              key: childKey,
              onPressed: () {},
              child: const Text('Pieza'),
            ),
          ),
        ),
      ),
    );

    expect(
      tester.getRect(find.byKey(BlockPressable.shadowKey)).top -
          childTop(tester),
      otherShape.pieceDepth,
    );
  });

  testWidgets('a given depth beats the one of the shape', (tester) async {
    await tester.pumpWidget(
      testApp(
        theme: themeWith(otherShape),
        Center(
          child: BlockPressable(
            borderRadius: BorderRadius.circular(20),
            depth: otherShape.buttonDepth,
            child: TextButton(
              key: childKey,
              onPressed: () {},
              child: const Text('Pieza'),
            ),
          ),
        ),
      ),
    );

    expect(
      tester.getRect(find.byKey(BlockPressable.shadowKey)).top -
          childTop(tester),
      5,
    );
  });

  testWidgets('a stretched block stretches its child with it', (tester) async {
    await tester.pumpWidget(
      testApp(
        Center(
          child: SizedBox(
            width: 300,
            child: BlockPressable(
              borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
              child: TextButton(
                key: childKey,
                onPressed: () {},
                child: const Text('Pieza'),
              ),
            ),
          ),
        ),
      ),
    );

    expect(tester.getSize(find.byKey(childKey)).width, 300);
    expect(tester.getSize(find.byKey(BlockPressable.shadowKey)).width, 300);
  });

  testWidgets('sinks onto its shadow on pointer down and rises on release', (
    tester,
  ) async {
    await tester.pumpWidget(block());
    final resting = childTop(tester);

    final gesture = await tester.startGesture(
      tester.getCenter(find.byKey(childKey)),
    );
    await tester.pumpAndSettle();
    expect(childTop(tester), resting + AppSpacing.blockDepth);

    await gesture.up();
    await tester.pumpAndSettle();
    expect(childTop(tester), resting);
  });

  testWidgets('a disabled block does not sink', (tester) async {
    await tester.pumpWidget(
      testApp(
        Center(
          child: BlockPressable(
            enabled: false,
            borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
            child: const SizedBox(key: childKey, width: 80, height: 48),
          ),
        ),
      ),
    );
    final resting = childTop(tester);

    await tester.startGesture(tester.getCenter(find.byKey(childKey)));
    await tester.pumpAndSettle();
    expect(childTop(tester), resting);
  });

  testWidgets('rises again when the press is cancelled', (tester) async {
    await tester.pumpWidget(block());
    final resting = childTop(tester);

    final gesture = await tester.startGesture(
      tester.getCenter(find.byKey(childKey)),
    );
    await tester.pumpAndSettle();
    await gesture.cancel();
    await tester.pumpAndSettle();
    expect(childTop(tester), resting);
  });

  testWidgets('with reduced motion it dims instead of moving', (tester) async {
    await tester.pumpWidget(block(reduceMotion: true));
    final resting = childTop(tester);

    await tester.startGesture(tester.getCenter(find.byKey(childKey)));
    await tester.pumpAndSettle();

    expect(childTop(tester), resting);
    expect(
      tester
          .widget<AnimatedOpacity>(
            find.descendant(
              of: find.byType(BlockPressable),
              matching: find.byType(AnimatedOpacity),
            ),
          )
          .opacity,
      MotionTokens.pressedOpacity,
    );
  });

  testWidgets('a shape with a pressed scale shrinks the piece in place', (
    tester,
  ) async {
    final shrinking = AppShape.blocks.copyWith(
      pieceDepth: 0,
      pressedScale: 0.95,
    );
    await tester.pumpWidget(block(theme: themeWith(shrinking)));
    final resting = tester.getRect(find.byKey(childKey));

    final gesture = await tester.startGesture(resting.center);
    await tester.pumpAndSettle();
    final pressed = tester.getRect(find.byKey(childKey));
    expect(pressed.width, closeTo(resting.width * 0.95, 0.01));
    expect(pressed.center.dx, closeTo(resting.center.dx, 0.01));
    expect(pressed.center.dy, closeTo(resting.center.dy, 0.01));

    await gesture.up();
    await tester.pumpAndSettle();
    expect(tester.getRect(find.byKey(childKey)), resting);
  });

  testWidgets('with reduced motion a shrinking piece dims and keeps its size', (
    tester,
  ) async {
    final shrinking = AppShape.blocks.copyWith(pressedScale: 0.95);
    await tester.pumpWidget(
      block(reduceMotion: true, theme: themeWith(shrinking)),
    );
    final resting = tester.getRect(find.byKey(childKey));

    await tester.startGesture(resting.center);
    await tester.pumpAndSettle();

    expect(tester.getRect(find.byKey(childKey)), resting);
  });

  testWidgets('a shape with a tilt turns the pressed piece', (tester) async {
    final tilting = AppShape.blocks.copyWith(pieceDepth: 0, pressedTilt: -0.1);
    await tester.pumpWidget(block(theme: themeWith(tilting)));
    final child = find.byKey(childKey);

    final gesture = await tester.startGesture(tester.getCenter(child));
    await tester.pumpAndSettle();
    expect(tester.getTopRight(child).dy, lessThan(tester.getTopLeft(child).dy));

    await gesture.up();
    await tester.pumpAndSettle();
    expect(tester.getTopRight(child).dy, tester.getTopLeft(child).dy);
  });

  testWidgets('with reduced motion a tilting piece stays straight', (
    tester,
  ) async {
    final tilting = AppShape.blocks.copyWith(pressedTilt: -0.1);
    await tester.pumpWidget(
      block(reduceMotion: true, theme: themeWith(tilting)),
    );
    final child = find.byKey(childKey);

    await tester.startGesture(tester.getCenter(child));
    await tester.pumpAndSettle();

    expect(tester.getTopRight(child).dy, tester.getTopLeft(child).dy);
  });

  testWidgets('shows a focus ring around the block only for keyboard focus', (
    tester,
  ) async {
    await tester.pumpWidget(block());
    expect(find.byKey(BlockPressable.focusRingKey), findsNothing);

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    final ring = find.byKey(BlockPressable.focusRingKey);
    expect(ring, findsOneWidget);
    final decoration =
        tester.widget<DecoratedBox>(ring).decoration as BoxDecoration;
    expect(decoration.border!.top.color, AppPalette.light.focusRing);
    final blockRect = tester.getRect(find.byType(BlockPressable));
    final ringRect = tester.getRect(ring);
    expect(ringRect.left, lessThan(blockRect.left));
    expect(ringRect.bottom, greaterThan(blockRect.bottom));
  });

  testWidgets('the focus ring is at least 2 px, however thin the outline', (
    tester,
  ) async {
    await tester.pumpWidget(block(theme: themeWith(AppShape.reef)));

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    final decoration =
        tester
                .widget<DecoratedBox>(find.byKey(BlockPressable.focusRingKey))
                .decoration
            as BoxDecoration;
    expect(decoration.border!.top.width, 2);
  });

  testWidgets('no focus ring when focus came from a tap', (tester) async {
    await tester.pumpWidget(block());
    await tester.tap(find.byKey(childKey));
    await tester.pumpAndSettle();
    expect(find.byKey(BlockPressable.focusRingKey), findsNothing);
  });

  testWidgets('with no press duration the piece is down in the first frame', (
    tester,
  ) async {
    await tester.pumpWidget(
      block(
        theme: themeWith(
          AppShape.blocks.copyWith(pressDuration: Duration.zero),
        ),
      ),
    );
    final rest = childTop(tester);

    final gesture = await tester.startGesture(
      tester.getCenter(find.byKey(childKey)),
    );
    await tester.pump();

    expect(childTop(tester) - rest, AppSpacing.blockDepth);
    await gesture.up();
  });

  testWidgets('a squashing shape makes the pressed piece wider and lower', (
    tester,
  ) async {
    await tester.pumpWidget(
      block(
        theme: themeWith(
          AppShape.blocks.copyWith(pressedScale: 0.8, pressedScaleX: 1.2),
        ),
      ),
    );
    final rest = tester.getRect(find.byKey(childKey));

    final gesture = await tester.startGesture(rest.center);
    await tester.pumpAndSettle();
    final pressed = tester.getRect(find.byKey(childKey));

    expect(pressed.width, closeTo(rest.width * 1.2, 0.01));
    expect(pressed.height, closeTo(rest.height * 0.8, 0.01));
    await gesture.up();
  });

  testWidgets('a slanted shape casts its shadow down and to the right', (
    tester,
  ) async {
    await tester.pumpWidget(block(theme: themeWith(slanted)));
    final shadow = tester.getRect(find.byKey(BlockPressable.shadowKey));
    final child = tester.getRect(find.byKey(childKey));

    expect(shadow.left - child.left, 2);
    expect(shadow.top - child.top, 4);
    // The sideways part takes no room: the piece keeps its width and centre.
    expect(
      tester.getSize(find.byType(BlockPressable)).width,
      closeTo(child.width, 0.01),
    );
  });

  testWidgets('a slanted piece sinks along its shadow', (tester) async {
    await tester.pumpWidget(block(theme: themeWith(slanted)));
    final resting = tester.getRect(find.byKey(childKey));

    final gesture = await tester.startGesture(resting.center);
    await tester.pumpAndSettle();

    final pressed = tester.getRect(find.byKey(childKey));
    expect(pressed.topLeft - resting.topLeft, const Offset(2, 4));
    await gesture.up();
  });

  testWidgets('the focus ring also goes round a sideways shadow', (
    tester,
  ) async {
    await tester.pumpWidget(block(theme: themeWith(slanted)));
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();

    final ring = tester.getRect(find.byKey(BlockPressable.focusRingKey));
    final child = tester.getRect(find.byKey(childKey));
    expect(ring.right - child.right, child.left - ring.left + 2);
  });
}
