import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_spacing.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  for (final (state, icon) in [
    (LetterState.hit, Icons.check_rounded),
    (LetterState.miss, Icons.close_rounded),
  ]) {
    testWidgets('${state.name}: the mark is a corner badge, off the letter', (
      tester,
    ) async {
      await tester.pumpWidget(
        testApp(
          Center(
            child: LetterKey(letter: 'M', state: state, onPressed: () {}),
          ),
        ),
      );

      final key = tester.getRect(find.byType(LetterKey));
      final letter = tester.getRect(find.text('M'));
      final mark = tester.getRect(find.byIcon(icon));
      expect(letter.overlaps(mark), isFalse);
      expect(mark.center.dx, greaterThan(letter.right));
      expect(mark.center.dy, lessThan(letter.top));
      expect(mark.center.dx, lessThanOrEqualTo(key.right));
    });
  }

  testWidgets('keys use the control radius of the theme', (tester) async {
    await tester.pumpWidget(
      testApp(
        LetterKey(letter: 'M', state: LetterState.untried, onPressed: () {}),
      ),
    );

    final shape =
        tester
                .widget<FilledButton>(find.byType(FilledButton))
                .style!
                .shape!
                .resolve({})!
            as RoundedRectangleBorder;
    expect(shape.borderRadius, BorderRadius.circular(AppSpacing.radiusControl));
  });

  testWidgets('keys have a hairline border and a 3 px focus ring', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        LetterKey(letter: 'M', state: LetterState.untried, onPressed: () {}),
      ),
    );

    final side = tester
        .widget<FilledButton>(find.byType(FilledButton))
        .style!
        .side!;
    const palette = AppPalette.light;
    expect(
      side.resolve({}),
      BorderSide(color: palette.outline, width: AppSpacing.outlineWidth),
    );
    expect(
      side.resolve({WidgetState.focused}),
      BorderSide(color: palette.focusRing, width: AppSpacing.outlineWidth),
    );
  });
}
