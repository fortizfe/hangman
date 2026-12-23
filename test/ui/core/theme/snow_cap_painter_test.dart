import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/theme/polar_drawing_palette.dart';
import 'package:hangman/ui/core/theme/snow_cap_painter.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  const size = Size(48, 48);
  const shape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(16)),
  );

  List<Invocation> calls() {
    final canvas = TestRecordingCanvas();
    const SnowCapPainter(shape).paint(canvas, size);
    return [for (final call in canvas.invocations) call.invocation];
  }

  test('a blue edge and the snow on it, cut to the shape of the piece', () {
    final drawn = calls();
    expect(drawn.where((c) => c.memberName == #clipPath), hasLength(1));

    final rects = [
      for (final call in drawn)
        if (call.memberName == #drawRect)
          (
            call.positionalArguments[0] as Rect,
            (call.positionalArguments[1] as Paint).color.toARGB32(),
          ),
    ];
    expect(rects, [
      (
        const Rect.fromLTWH(
          0,
          0,
          48,
          SnowCapPainter.depth + SnowCapPainter.edge,
        ),
        PolarDrawingPalette.frost.toARGB32(),
      ),
      (
        const Rect.fromLTWH(0, 0, 48, SnowCapPainter.depth),
        PolarDrawingPalette.snow.toARGB32(),
      ),
    ]);
  });

  test('repaints only when the shape changes', () {
    const painter = SnowCapPainter(shape);
    expect(painter.shouldRepaint(const SnowCapPainter(shape)), isFalse);
    expect(
      painter.shouldRepaint(const SnowCapPainter(StadiumBorder())),
      isTrue,
    );
  });

  test('only Polo Norte has snow on its buttons', () {
    for (final theme in [AppTheme.polarLight(), AppTheme.polarDark()]) {
      expect(theme.filledButtonTheme.style!.backgroundBuilder, isNotNull);
    }
    expect(AppTheme.light().filledButtonTheme.style!.backgroundBuilder, isNull);
  });

  // At night the letters are almost white: they may not reach the snow. Where
  // they sit is the same by day, when dark ink shows against it.
  for (final scale in [1.0, SnowCapPainter.maxTextScale]) {
    testWidgets('no letter reaches the snow at ${scale}x text', (tester) async {
      for (final letter in ['Ñ', 'Q', 'J', 'W']) {
        const boundary = Key('key');
        await tester.pumpWidget(
          testApp(
            Center(
              child: RepaintBoundary(
                key: boundary,
                child: LetterKey(
                  letter: letter,
                  state: LetterState.untried,
                  onPressed: () {},
                  size: LetterKey.minSize,
                ),
              ),
            ),
            theme: AppTheme.polarLight(),
            textScaler: TextScaler.linear(scale),
          ),
        );
        await tester.pumpAndSettle();

        final render = tester.renderObject<RenderRepaintBoundary>(
          find.byKey(boundary),
        );
        var inked = 0;
        await tester.runAsync(() async {
          final image = await render.toImage();
          final data = (await image.toByteData(
            format: ui.ImageByteFormat.rawRgba,
          ))!;
          // Inside the outline and clear of the round corners.
          for (var y = 2; y < SnowCapPainter.depth + SnowCapPainter.edge; y++) {
            for (var x = 12; x < image.width - 12; x++) {
              final i = (y * image.width + x) * 4;
              // Ink is the only thing this dark up there.
              if (data.getUint8(i) < 0x60) inked++;
            }
          }
          image.dispose();
        });
        expect(inked, 0, reason: letter);
      }
    });
  }

  testWidgets('the snow melts away with larger text', (tester) async {
    final snow = find.byWidgetPredicate(
      (w) => w is CustomPaint && w.painter is SnowCapPainter,
    );
    for (final (scale, found) in [(1.0, findsOneWidget), (1.3, findsNothing)]) {
      await tester.pumpWidget(
        testApp(
          Center(
            child: LetterKey(
              letter: 'Ñ',
              state: LetterState.untried,
              onPressed: () {},
            ),
          ),
          theme: AppTheme.polarDark(),
          textScaler: TextScaler.linear(scale),
        ),
      );
      await tester.pumpAndSettle();
      expect(snow, found, reason: '$scale');
    }
  });
}
