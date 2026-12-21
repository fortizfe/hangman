import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/paper_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/paper_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const light = PaperDrawingPalette.light;
  const dark = PaperDrawingPalette.dark;
  const key = ValueKey('paper');

  Future<RenderObject> drawn(
    WidgetTester tester,
    int stage, {
    PaperDrawingPalette palette = light,
    HangmanMood mood = HangmanMood.happy,
  }) async {
    await tester.pumpWidget(
      Center(
        child: CustomPaint(
          key: key,
          size: const Size(200, 240),
          painter: PaperHangmanPainter(
            stage: stage,
            palette: palette,
            mood: mood,
          ),
        ),
      ),
    );
    return tester.renderObject(find.byKey(key));
  }

  /// Every piece in order, each one with its shadow just before it.
  PaintPattern figure(PaperDrawingPalette p, {bool sleepy = false}) {
    final pattern = paints
      // 1. Grass.
      ..path(color: p.shadow)
      ..path(color: p.grass)
      // 2-3. Post and beam.
      ..rrect(color: p.shadow)
      ..rrect(color: p.wood)
      ..rrect(color: p.shadow)
      ..rrect(color: p.wood)
      // 4. Brace, a darker strip.
      ..rrect(color: p.shadow)
      ..rrect(color: p.woodDark)
      // 5. Rope.
      ..path(color: p.shadow, strokeWidth: 5)
      ..path(color: p.rope, strokeWidth: 5)
      // 6. Head and its hair (no shadow for the hair).
      ..circle(color: p.shadow, x: 134, y: 86, radius: 24)
      ..circle(color: PaperDrawingPalette.face, x: 134, y: 86, radius: 24)
      ..path(color: PaperDrawingPalette.hair)
      // 7. Cheeks, smile and eyes.
      ..rrect(color: PaperDrawingPalette.cheek)
      ..rrect(color: PaperDrawingPalette.cheek)
      ..path(color: PaperDrawingPalette.ink, strokeWidth: 3);
    if (sleepy) {
      pattern
        ..path(color: PaperDrawingPalette.ink, strokeWidth: 3)
        ..path(color: PaperDrawingPalette.ink, strokeWidth: 3);
    } else {
      pattern
        ..circle(color: PaperDrawingPalette.ink, x: 126, y: 86, radius: 3.4)
        ..circle(color: PaperDrawingPalette.highlight, radius: 1.1)
        ..circle(color: PaperDrawingPalette.ink, x: 142, y: 86, radius: 3.4)
        ..circle(color: PaperDrawingPalette.highlight, radius: 1.1);
    }
    return pattern
      // 8. Body, with nothing around the neck.
      ..rrect(color: p.shadow)
      ..rrect(color: p.body)
      // 9-10. Arms.
      ..line(color: p.shadow, strokeWidth: 10)
      ..line(color: p.body, strokeWidth: 10)
      ..line(color: p.shadow, strokeWidth: 10)
      ..line(color: p.body, strokeWidth: 10)
      // 11-12. Legs.
      ..line(color: p.shadow, strokeWidth: 10)
      ..line(color: p.legs, strokeWidth: 10)
      ..line(color: p.shadow, strokeWidth: 10)
      ..line(color: p.legs, strokeWidth: 10);
  }

  testWidgets('stage 0 is an empty sheet', (tester) async {
    final sheet = await drawn(tester, 0);

    for (final anything in [paints..path(), paints..rrect(), paints..line()]) {
      expect(sheet, isNot(anything));
    }
    expect(sheet, isNot(paints..circle()));
  });

  testWidgets('the grass comes first, and only it at stage 1', (tester) async {
    final mound = await drawn(tester, 1);

    expect(
      mound,
      paints
        ..path(color: light.shadow)
        ..path(color: light.grass),
    );
    expect(mound, isNot(paints..rrect()));
  });

  testWidgets('the complete figure: every piece in order, each with a shadow', (
    tester,
  ) async {
    final complete = await drawn(tester, StagedHangmanPainter.stages);

    expect(complete, figure(light));
  });

  testWidgets('a sleepy child closes the eyes and keeps the smile', (
    tester,
  ) async {
    final asleep = await drawn(
      tester,
      StagedHangmanPainter.stages,
      mood: HangmanMood.sleepy,
    );

    expect(asleep, figure(light, sleepy: true));
    expect(asleep, isNot(paints..circle(color: PaperDrawingPalette.highlight)));
  });

  testWidgets('the dark figure takes the dark colours', (tester) async {
    final complete = await drawn(
      tester,
      StagedHangmanPainter.stages,
      palette: dark,
    );

    expect(complete, figure(dark));
  });

  testWidgets('every stage and mood paints without errors', (tester) async {
    for (final mood in HangmanMood.values) {
      for (var stage = 0; stage <= StagedHangmanPainter.stages; stage++) {
        await drawn(tester, stage, mood: mood);
      }
    }
    expect(tester.takeException(), isNull);
  });

  test('repaints when the stage, the colours or the mood change', () {
    PaperHangmanPainter painter(
      int stage, {
      PaperDrawingPalette palette = light,
      HangmanMood mood = HangmanMood.happy,
    }) => PaperHangmanPainter(stage: stage, palette: palette, mood: mood);
    final base = painter(5);

    expect(base.shouldRepaint(painter(5)), isFalse);
    expect(base.shouldRepaint(painter(6)), isTrue);
    expect(base.shouldRepaint(painter(5, palette: dark)), isTrue);
    expect(base.shouldRepaint(painter(5, mood: HangmanMood.sleepy)), isTrue);
  });
}
