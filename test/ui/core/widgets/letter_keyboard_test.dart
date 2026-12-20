import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/ui/core/widgets/letter_key.dart';
import 'package:hangman/ui/core/widgets/letter_keyboard.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  Widget keyboard(
    double width, {
    String languageCode = 'es',
    double maxKeySize = LetterKey.maxSize,
  }) => testApp(
    Align(
      alignment: Alignment.topCenter,
      child: SizedBox(
        width: width,
        child: LetterKeyboard(
          languageCode: languageCode,
          stateOf: (_) => LetterState.untried,
          onLetter: (_) {},
          maxKeySize: maxKeySize,
        ),
      ),
    ),
  );

  /// The visible face of a key (without its shadow).
  Rect face(WidgetTester tester, String letter) => tester.getRect(
    find.descendant(
      of: find.byWidgetPredicate((w) => w is LetterKey && w.letter == letter),
      matching: find.byType(FilledButton),
    ),
  );

  int columns(WidgetTester tester) {
    final top = face(tester, 'A').top;
    return 'ABCDEFGHIJ'.split('').takeWhile((l) {
      return face(tester, l).top == top;
    }).length;
  }

  testWidgets('iPhone 16 (369 px inside its margins): 7 columns of ≥ 48 px', (
    tester,
  ) async {
    await tester.pumpWidget(keyboard(369));

    expect(columns(tester), 7);
    final a = face(tester, 'A');
    expect(a.width, greaterThanOrEqualTo(LetterKey.minSize));
    expect(a.height, a.width);
    expect(face(tester, 'B').left - a.right, LetterKeyboard.gap);
    expect(tester.takeException(), isNull);
  });

  for (final (name, width) in [('360 px', 348.0), ('375 px', 363.0)]) {
    testWidgets('a $name phone: 7 columns of ≥ 48 px, 2 px apart or more', (
      tester,
    ) async {
      await tester.pumpWidget(keyboard(width));

      expect(columns(tester), 7);
      final a = face(tester, 'A');
      expect(a.width, greaterThanOrEqualTo(LetterKey.minSize));
      expect(
        face(tester, 'B').left - a.right,
        greaterThanOrEqualTo(LetterKeyboard.minGap),
      );
      expect(
        tester.getSize(find.byType(LetterKeyboard)).width,
        lessThanOrEqualTo(width),
      );
      expect(tester.takeException(), isNull);
    });
  }

  for (final languageCode in ['es', 'en']) {
    testWidgets('$languageCode at 348 px: 4 rows', (tester) async {
      await tester.pumpWidget(keyboard(348, languageCode: languageCode));

      final rowHeight = face(tester, 'H').top - face(tester, 'A').top;
      expect(face(tester, 'Z').top - face(tester, 'A').top, rowHeight * 3);
    });
  }

  testWidgets('narrower than 7 keys: fewer columns, never below 48 px', (
    tester,
  ) async {
    await tester.pumpWidget(keyboard(330));

    expect(columns(tester), 6);
    expect(face(tester, 'A').width, greaterThanOrEqualTo(LetterKey.minSize));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Pro Max (416 px): 8 columns, as before', (tester) async {
    await tester.pumpWidget(keyboard(416));

    expect(columns(tester), 8);
  });

  testWidgets('a 448 px board fits 9 columns', (tester) async {
    await tester.pumpWidget(keyboard(448));

    expect(columns(tester), 9);
    expect(tester.takeException(), isNull);
  });

  testWidgets('maxKeySize caps the keys even with room to spare', (
    tester,
  ) async {
    await tester.pumpWidget(keyboard(700, maxKeySize: LetterKey.minSize));

    expect(columns(tester), 9);
    expect(face(tester, 'A').width, LetterKey.minSize);
  });

  testWidgets('wide boards fit up to 9 columns of keys at most 56 px', (
    tester,
  ) async {
    await tester.pumpWidget(keyboard(700));

    expect(columns(tester), 9);
    expect(face(tester, 'A').width, LetterKey.maxSize);
  });

  testWidgets('rows are centred, the last one too', (tester) async {
    await tester.pumpWidget(keyboard(369));

    // 27 keys in 7 columns (Ñ after N): the last row is U-Z.
    final first = face(tester, 'A');
    final lastRowStart = face(tester, 'U');
    final lastRowEnd = face(tester, 'Z');
    expect(lastRowStart.top, greaterThan(first.top));
    expect(
      (lastRowStart.left -
              first.left -
              (face(tester, 'G').right - lastRowEnd.right))
          .abs(),
      lessThan(1),
    );
  });

  testWidgets('Spanish has 27 keys with Ñ, English 26', (tester) async {
    await tester.pumpWidget(keyboard(369));
    expect(find.byType(LetterKey), findsNWidgets(27));
    expect(find.text('Ñ'), findsOneWidget);

    await tester.pumpWidget(keyboard(369, languageCode: 'en'));
    expect(find.byType(LetterKey), findsNWidgets(26));
    expect(find.text('Ñ'), findsNothing);
  });
}
