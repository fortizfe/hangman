import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/constellation_drawing_palette.dart';
import 'package:hangman/ui/core/widgets/constellation_hangman_painter.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/staged_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  const light = ConstellationDrawingPalette.light;
  const dark = ConstellationDrawingPalette.dark;
  const key = ValueKey('constellation');

  Future<RenderObject> drawn(
    WidgetTester tester,
    int stage, {
    ConstellationDrawingPalette palette = light,
    HangmanMood mood = HangmanMood.happy,
  }) async {
    await tester.pumpWidget(
      Center(
        child: CustomPaint(
          key: key,
          size: const Size(200, 240),
          painter: ConstellationHangmanPainter(
            stage: stage,
            palette: palette,
            mood: mood,
          ),
        ),
      ),
    );
    return tester.renderObject(find.byKey(key));
  }

  /// Every piece in order: its lines, then its stars (halo and point).
  PaintPattern figure(ConstellationDrawingPalette p, {bool sleepy = false}) {
    final pattern = paints;
    void line() => pattern.line(color: p.line, strokeWidth: 2.5);
    void star(double x, double y, double radius) => pattern
      ..circle(color: p.glow, x: x, y: y, radius: radius * 2.2)
      ..circle(color: p.star, x: x, y: y, radius: radius);

    // 1. Base.
    line();
    star(26, 222, 3);
    star(154, 222, 3);
    star(50, 222, 2.4);
    // 2. Post.
    line();
    star(50, 125, 2.4);
    star(50, 28, 3);
    // 3. Beam.
    line();
    star(138, 28, 3);
    // 4. Brace.
    line();
    star(50, 70, 2);
    star(92, 28, 2);
    // 5. Rope, in four dashes.
    for (var i = 0; i < 4; i++) {
      line();
    }
    star(138, 60, 2.4);
    // 6. Head: faint fill, ring and two stars.
    pattern
      ..circle(color: p.face, x: 138, y: 84, radius: 22)
      ..circle(color: p.line, x: 138, y: 84, radius: 22, strokeWidth: 2.5);
    star(118, 76, 2);
    star(158, 76, 2);
    // 7. Smile, then eyes.
    pattern.path(color: p.star, strokeWidth: 2.5);
    if (sleepy) {
      pattern
        ..path(color: p.star, strokeWidth: 2.5)
        ..path(color: p.star, strokeWidth: 2.5);
    } else {
      pattern
        ..circle(color: p.star, x: 130, y: 83, radius: 2.8)
        ..circle(color: p.star, x: 146, y: 83, radius: 2.8);
    }
    // 8. Body.
    line();
    star(138, 128, 2.2);
    star(138, 152, 3);
    // 9-12. Arms and legs, each ending in a star.
    for (final (x, y) in [(112, 136), (164, 136), (120, 198), (156, 198)]) {
      line();
      star(x.toDouble(), y.toDouble(), 3);
    }
    return pattern;
  }

  testWidgets('stage 0 is an empty sky, stage 1 only the base', (tester) async {
    final empty = await drawn(tester, 0);
    expect(empty, isNot(paints..line()));
    expect(empty, isNot(paints..circle()));

    final base = await drawn(tester, 1);
    expect(base, paints..line(color: light.line, strokeWidth: 2.5));
    expect(base, isNot(paints..circle(color: light.face)));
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
    expect(asleep, isNot(paints..circle(x: 130, y: 83, radius: 2.8)));
  });

  testWidgets('the dark figure takes the dark colours', (tester) async {
    expect(
      await drawn(tester, StagedHangmanPainter.stages, palette: dark),
      figure(dark),
    );
  });

  test('repaints when the stage, the colours or the mood change', () {
    ConstellationHangmanPainter painter(
      int stage, {
      ConstellationDrawingPalette palette = light,
      HangmanMood mood = HangmanMood.happy,
    }) =>
        ConstellationHangmanPainter(stage: stage, palette: palette, mood: mood);
    final base = painter(5);

    expect(base.shouldRepaint(painter(5)), isFalse);
    expect(base.shouldRepaint(painter(6)), isTrue);
    expect(base.shouldRepaint(painter(5, palette: dark)), isTrue);
    expect(base.shouldRepaint(painter(5, mood: HangmanMood.sleepy)), isTrue);
  });
}
