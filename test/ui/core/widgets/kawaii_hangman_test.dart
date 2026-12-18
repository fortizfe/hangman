import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/hangman_game.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/motion_tokens.dart';
import 'package:hangman/ui/core/widgets/hangman_mood.dart';
import 'package:hangman/ui/core/widgets/kawaii_hangman.dart';
import 'package:hangman/ui/core/widgets/kawaii_hangman_painter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  testWidgets('draws the complete figure by default with a description', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(
      testApp(const KawaiiHangman(semanticLabel: 'Ahorcado sonriente')),
    );

    final paint = tester.widget<CustomPaint>(
      find.descendant(
        of: find.byType(KawaiiHangman),
        matching: find.byType(CustomPaint),
      ),
    );
    expect(
      (paint.painter! as KawaiiHangmanPainter).stage,
      KawaiiHangmanPainter.stages,
    );
    expect(find.bySemanticsLabel('Ahorcado sonriente'), findsOneWidget);
    handle.dispose();
  });

  test('has as many stages as the game engine and repaints on change', () {
    expect(KawaiiHangmanPainter.stages, HangmanGame.drawingStages);
    const palette = AppPalette.light;
    final a = KawaiiHangmanPainter(stage: 3, palette: palette);
    expect(
      a.shouldRepaint(KawaiiHangmanPainter(stage: 3, palette: palette)),
      isFalse,
    );
    expect(
      a.shouldRepaint(KawaiiHangmanPainter(stage: 4, palette: palette)),
      isTrue,
    );
  });

  test('rejects stages outside 0-12', () {
    expect(
      () => KawaiiHangmanPainter(stage: 13, palette: AppPalette.light),
      throwsAssertionError,
    );
  });

  test('repaints when the mood changes', () {
    const palette = AppPalette.light;
    expect(
      KawaiiHangmanPainter(stage: 12, palette: palette).shouldRepaint(
        KawaiiHangmanPainter(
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
        const KawaiiHangman(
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
        .whereType<KawaiiHangmanPainter>()
        .single;
    expect((painter.stage, painter.mood), (4, HangmanMood.sleepy));
  });

  testWidgets('fades between stages, instantly with reduced motion', (
    tester,
  ) async {
    Duration fadeOf() =>
        tester.widget<AnimatedSwitcher>(find.byType(AnimatedSwitcher)).duration;

    await tester.pumpWidget(
      testApp(const KawaiiHangman(semanticLabel: 'x', stage: 1)),
    );
    expect(fadeOf(), MotionTokens.fade);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(disableAnimations: true),
        child: testApp(const KawaiiHangman(semanticLabel: 'x', stage: 1)),
      ),
    );
    expect(fadeOf(), Duration.zero);
  });
}
