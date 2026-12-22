import 'package:hangman/ui/core/theme/motion_tokens.dart';
import 'package:hangman/ui/core/theme/stepped_border.dart';

import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_shape.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  test('Bloques keeps the measures of AppSpacing', () {
    expect(AppShape.blocks.outlineWidth, AppSpacing.outlineWidth);
    expect(AppShape.blocks.pieceDepth, AppSpacing.blockDepth);
    expect(AppShape.blocks.buttonDepth, AppSpacing.blockDepth);
    expect(
      AppShape.blocks.radiusControl,
      BorderRadius.circular(AppSpacing.radiusControl),
    );
    expect(
      AppShape.blocks.radiusButton,
      BorderRadius.circular(AppSpacing.radiusButton),
    );
  });

  test('Papel: 2 px outline, shadows of 3 and 5, radii 12 and 20', () {
    expect(AppShape.paper.outlineWidth, 2);
    expect(AppShape.paper.pieceDepth, 3);
    expect(AppShape.paper.buttonDepth, 5);
    expect(AppShape.paper.radiusControl, BorderRadius.circular(12));
    expect(AppShape.paper.radiusButton, BorderRadius.circular(20));
  });

  test('Bloques and Papel pieces sink without shrinking', () {
    expect(AppShape.blocks.pressedScale, 1);
    expect(AppShape.paper.pressedScale, 1);
    expect(AppShape.blocks.copyWith(pressedScale: 0.9).pressedScale, 0.9);
    expect(
      AppShape.blocks
          .lerp(AppShape.blocks.copyWith(pressedScale: 0.5), 0.5)
          .pressedScale,
      0.75,
    );
  });

  test('Cristal: thin outline, no shadow, pill buttons that shrink', () {
    expect(AppShape.glass.outlineWidth, 1.5);
    expect(AppShape.glass.pieceDepth, 0);
    expect(AppShape.glass.buttonDepth, 0);
    expect(AppShape.glass.radiusControl, BorderRadius.circular(14));
    expect(
      AppShape.glass.radiusButton,
      BorderRadius.circular(AppSpacing.buttonHeight / 2),
    );
    expect(AppShape.glass.pressedScale, 0.95);
  });

  test('the Bloques themes carry the Bloques shape', () {
    expect(AppTheme.light().extension<AppShape>(), AppShape.blocks);
    expect(AppTheme.dark().extension<AppShape>(), AppShape.blocks);
  });

  test('copyWith changes one measure and keeps the rest', () {
    final shape = AppShape.blocks.copyWith(outlineWidth: 5);

    expect(shape.outlineWidth, 5);
    expect(shape.pieceDepth, AppShape.blocks.pieceDepth);
    expect(shape.radiusButton, AppShape.blocks.radiusButton);
  });

  test('lerp goes from one shape to the other', () {
    final middle = AppShape.blocks.lerp(AppShape.paper, 0.5);

    expect(middle.outlineWidth, 2.5);
    expect(middle.buttonDepth, 5.5);
    expect(AppShape.blocks.lerp(null, 0.5), AppShape.blocks);
  });

  test('only a shape that says so tilts a pressed piece', () {
    expect(AppShape.blocks.pressedTilt, 0);
    final tilted = AppShape.blocks.copyWith(pressedTilt: -0.2);
    expect(tilted.pressedTilt, -0.2);
    expect(AppShape.blocks.lerp(tilted, 0.5).pressedTilt, -0.1);
  });

  test('corners may differ and lerp one by one', () {
    const uneven = BorderRadius.only(topLeft: Radius.elliptical(20, 8));
    final shape = AppShape.blocks.copyWith(radiusControl: uneven);

    expect(shape.radiusControl, uneven);
    expect(AppShape.blocks.lerp(shape, 1).radiusControl, uneven);
  });

  testWidgets('of(context) reads the shape of the theme', (tester) async {
    late AppShape found;
    await tester.pumpWidget(
      testApp(
        Builder(
          builder: (context) {
            found = AppShape.of(context);
            return const SizedBox();
          },
        ),
      ),
    );

    expect(found, AppShape.blocks);
  });

  test('Constelación is like Cristal with tighter corners', () {
    expect(
      (
        AppShape.constellation.outlineWidth,
        AppShape.constellation.pieceDepth,
        AppShape.constellation.buttonDepth,
        AppShape.constellation.radiusControl,
        AppShape.constellation.radiusButton,
        AppShape.constellation.pressedScale,
      ),
      (
        1.5,
        0.0,
        0.0,
        BorderRadius.circular(12),
        BorderRadius.circular(AppSpacing.buttonHeight / 2),
        0.95,
      ),
    );
  });

  test('Pizarra: uneven hand-drawn corners, no shadow, a tilting press', () {
    const chalk = AppShape.chalk;

    expect(
      (chalk.outlineWidth, chalk.pieceDepth, chalk.buttonDepth),
      (2.0, 0.0, 0.0),
    );
    expect(chalk.pressedScale, 0.95);
    expect(chalk.pressedTilt, closeTo(-2 * math.pi / 180, 1e-9));
    expect(
      chalk.radiusControl,
      const BorderRadius.only(
        topLeft: Radius.elliptical(14, 6),
        topRight: Radius.elliptical(5, 13),
        bottomRight: Radius.elliptical(12, 5),
        bottomLeft: Radius.elliptical(6, 14),
      ),
    );
    expect(
      chalk.radiusButton,
      const BorderRadius.only(
        topLeft: Radius.elliptical(26, 10),
        topRight: Radius.elliptical(9, 24),
        bottomRight: Radius.elliptical(22, 9),
        bottomLeft: Radius.elliptical(10, 26),
      ),
    );
  });

  test('rounded themes paint pieces as rounded boxes', () {
    const shape = AppShape.blocks;
    final radius = BorderRadius.circular(8);
    const side = BorderSide(width: 2);

    expect(shape.border(radius), RoundedRectangleBorder(borderRadius: radius));
    expect(
      shape.decoration(
        color: const Color(0xFF000000),
        radius: radius,
        side: side,
      ),
      BoxDecoration(
        color: const Color(0xFF000000),
        borderRadius: radius,
        border: Border.all(width: 2),
      ),
    );
    expect(
      shape.decoration(color: const Color(0xFF000000)),
      const BoxDecoration(color: Color(0xFF000000), shape: BoxShape.circle),
    );
  });

  test('a stepped theme paints pieces and dots with notched corners', () {
    final shape = AppShape.blocks.copyWith(stepped: true);
    const side = BorderSide(width: 3);

    expect(shape.border(BorderRadius.circular(8)), const SteppedBorder());
    expect(
      shape.decoration(side: side),
      const ShapeDecoration(shape: SteppedBorder(side: side)),
    );
  });

  test('pieces take the press motion of their theme', () {
    expect(AppShape.blocks.pressDuration, MotionTokens.press);
    final dry = AppShape.blocks.copyWith(
      stepped: true,
      pressDuration: Duration.zero,
    );
    expect(AppShape.blocks.lerp(dry, 1).stepped, isTrue);
    expect(AppShape.blocks.lerp(dry, 1).pressDuration, Duration.zero);
    expect(AppShape.blocks.lerp(dry, 0).stepped, isFalse);
  });

  test('a press keeps the proportions unless the shape widens it', () {
    expect(AppShape.glass.pressedScaleX, AppShape.glass.pressedScale);

    final squash = AppShape.blocks.copyWith(
      pressedScale: 0.8,
      pressedScaleX: 1.2,
    );
    expect((squash.pressedScaleX, squash.copyWith().pressedScaleX), (1.2, 1.2));
    expect(AppShape.blocks.lerp(squash, 0.5).pressedScaleX, closeTo(1.1, 1e-9));
  });
}
