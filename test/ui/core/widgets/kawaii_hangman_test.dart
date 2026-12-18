import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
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

  test('has 12 stages and repaints only when the stage changes', () {
    expect(KawaiiHangmanPainter.stages, 12);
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
}
