import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/glass_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/glass_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const light = GlassDrawingPalette.light;
  const dark = GlassDrawingPalette.dark;
  const ink = GlassDrawingPalette.ink;
  const key = ValueKey('glass');

  Future<RenderObject> drawn(
    WidgetTester tester,
    int stage, {
    GlassDrawingPalette palette = light,
    HangmanMood mood = HangmanMood.happy,
  }) async {
    await tester.pumpWidget(
      Center(
        child: CustomPaint(
          key: key,
          size: const Size(200, 240),
          painter: GlassHangmanPainter(
            stage: stage,
            palette: palette,
            mood: mood,
          ),
        ),
      ),
    );
    return tester.renderObject(find.byKey(key));
  }

  /// Every piece in order.
  PaintPattern figure(GlassDrawingPalette p, {bool sleepy = false}) {
    final pattern = paints
      // 1-4. Base, post, beam and brace.
      ..line(color: p.line, strokeWidth: 7)
      ..line(color: p.line, strokeWidth: 7)
      ..line(color: p.line, strokeWidth: 7)
      ..line(color: p.line, strokeWidth: 5)
      // 5. Rope and its knot.
      ..line(color: p.rope, strokeWidth: 4)
      ..circle(color: p.rope, x: 136, y: 61, radius: 3.5)
      // 6. Head: fill, then outline.
      ..circle(color: p.face, x: 136, y: 86, radius: 24)
      ..circle(color: p.line, x: 136, y: 86, radius: 24, strokeWidth: 5)
      // 7. Cheeks, smile and eyes.
      ..rrect(color: p.cheek)
      ..rrect(color: p.cheek)
      ..path(color: ink, strokeWidth: 3);
    if (sleepy) {
      pattern
        ..path(color: ink, strokeWidth: 3)
        ..path(color: ink, strokeWidth: 3);
    } else {
      pattern
        ..rrect(color: ink)
        ..circle(color: GlassDrawingPalette.highlight, radius: 1.2)
        ..rrect(color: ink)
        ..circle(color: GlassDrawingPalette.highlight, radius: 1.2);
    }
    return pattern
      // 8. The capsule body.
      ..rrect(color: p.body)
      // 9-12. Arms and legs.
      ..line(color: p.line, strokeWidth: 7)
      ..line(color: p.line, strokeWidth: 7)
      ..line(color: p.line, strokeWidth: 7)
      ..line(color: p.line, strokeWidth: 7);
  }

  testWidgets('stage 0 is an empty sheet, stage 1 only the base', (
    tester,
  ) async {
    final empty = await drawn(tester, 0);
    expect(empty, isNot(paints..line()));
    expect(empty, isNot(paints..circle()));

    final base = await drawn(tester, 1);
    expect(base, paints..line(color: light.line, strokeWidth: 7));
    expect(base, isNot(paints..circle()));
  });

  testWidgets('the complete figure, every piece in order', (tester) async {
    expect(await drawn(tester, StagedHangmanPainter.stages), figure(light));
  });

  testWidgets('a sleepy character closes the eyes and keeps the smile', (
    tester,
  ) async {
    final asleep = await drawn(
      tester,
      StagedHangmanPainter.stages,
      mood: HangmanMood.sleepy,
    );

    expect(asleep, figure(light, sleepy: true));
    expect(asleep, isNot(paints..circle(color: GlassDrawingPalette.highlight)));
  });

  testWidgets('the dark figure takes the dark colours', (tester) async {
    expect(
      await drawn(tester, StagedHangmanPainter.stages, palette: dark),
      figure(dark),
    );
  });

  test('repaints when the stage, the colours or the mood change', () {
    GlassHangmanPainter painter(
      int stage, {
      GlassDrawingPalette palette = light,
      HangmanMood mood = HangmanMood.happy,
    }) => GlassHangmanPainter(stage: stage, palette: palette, mood: mood);
    final base = painter(5);

    expect(base.shouldRepaint(painter(5)), isFalse);
    expect(base.shouldRepaint(painter(6)), isTrue);
    expect(base.shouldRepaint(painter(5, palette: dark)), isTrue);
    expect(base.shouldRepaint(painter(5, mood: HangmanMood.sleepy)), isTrue);
  });
}
