import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/ui/one_player/widgets/letter_key.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_app.dart';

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
}
