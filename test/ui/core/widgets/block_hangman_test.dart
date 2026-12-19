import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/motion_tokens.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/block_hangman.dart';
import 'package:hangman/ui/core/widgets/block_hangman_painter.dart';

import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  testWidgets('draws the complete figure by default with a description', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      testApp(const BlockHangman(semanticLabel: 'Ahorcado sonriente')),
    );

    final paint = tester.widget<CustomPaint>(
      find.descendant(
        of: find.byType(BlockHangman),
        matching: find.byType(CustomPaint),
      ),
    );
    expect(
      (paint.painter! as BlockHangmanPainter).stage,
      BlockHangmanPainter.stages,
    );
    expect(find.bySemanticsLabel('Ahorcado sonriente'), findsOneWidget);
    handle.dispose();
  });

  test('the last allowed miss completes the drawing; every miss draws', () {
    expect(BlockHangmanPainter.stages, 12);
    for (final maxMisses in [12, 10, 8]) {
      final stages = [
        for (var misses = 0; misses <= maxMisses; misses++)
          BlockHangmanPainter.stageFor(misses: misses, maxMisses: maxMisses),
      ];
      expect(stages.first, 0, reason: '$maxMisses misses');
      expect(stages.last, 12, reason: '$maxMisses misses');
      expect(stages.toSet().length, maxMisses + 1, reason: 'every miss draws');
      expect(stages, orderedEquals([...stages]..sort()));
    }
  });

  test('repaints when the stage changes', () {
    const palette = AppPalette.light;
    final a = BlockHangmanPainter(stage: 3, palette: palette);
    expect(
      a.shouldRepaint(BlockHangmanPainter(stage: 3, palette: palette)),
      isFalse,
    );
    expect(
      a.shouldRepaint(BlockHangmanPainter(stage: 4, palette: palette)),
      isTrue,
    );
  });

  test('rejects stages outside 0-12', () {
    expect(
      () => BlockHangmanPainter(stage: 13, palette: AppPalette.light),
      throwsAssertionError,
    );
  });

  test('repaints when the mood changes', () {
    const palette = AppPalette.light;
    expect(
      BlockHangmanPainter(stage: 12, palette: palette).shouldRepaint(
        BlockHangmanPainter(
          stage: 12,
          palette: palette,
          mood: HangmanMood.sleepy,
        ),
      ),
      isTrue,
    );
  });

  testWidgets('passes stage and mood to the painter', (tester) async {
    await tester.pumpWidget(
      testApp(
        const BlockHangman(
          semanticLabel: 'x',
          stage: 4,
          mood: HangmanMood.sleepy,
        ),
      ),
    );
    await tester.pumpAndSettle();

    final painter = tester
        .widgetList<CustomPaint>(find.byType(CustomPaint))
        .map((p) => p.painter)
        .whereType<BlockHangmanPainter>()
        .single;
    expect((painter.stage, painter.mood), (4, HangmanMood.sleepy));
  });

  testWidgets('fades between stages, instantly with reduced motion', (
    tester,
  ) async {
    Duration fadeOf() =>
        tester.widget<AnimatedSwitcher>(find.byType(AnimatedSwitcher)).duration;

    await tester.pumpWidget(
      testApp(const BlockHangman(semanticLabel: 'x', stage: 1)),
    );
    expect(fadeOf(), MotionTokens.fade);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: testApp(const BlockHangman(semanticLabel: 'x', stage: 1)),
      ),
    );
    expect(fadeOf(), Duration.zero);
  });

  test('paints every stage and mood in both themes', () {
    for (final palette in [AppPalette.light, AppPalette.dark]) {
      for (final mood in HangmanMood.values) {
        for (var stage = 0; stage <= BlockHangmanPainter.stages; stage++) {
          final recorder = ui.PictureRecorder();
          BlockHangmanPainter(
            stage: stage,
            palette: palette,
            mood: mood,
          ).paint(ui.Canvas(recorder), const Size(300, 360));
          recorder.endRecording().dispose();
        }
      }
    }
  });

  test('repaints when the palette changes (light ↔ dark)', () {
    expect(
      BlockHangmanPainter(
        stage: 5,
        palette: AppPalette.light,
      ).shouldRepaint(BlockHangmanPainter(stage: 5, palette: AppPalette.dark)),
      isTrue,
    );
  });

  test('keeps the mockup proportions: a 200 × 240 design canvas', () {
    expect(BlockHangmanPainter.designSize, const Size(200, 240));
  });
}
