import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/two_player_match.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/two_players/widgets/score_card.dart';
import 'package:hangman/ui/two_players/widgets/scoreboard.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  Widget board({
    String first = 'Ana',
    String second = 'Leo',
    bool oneRow = false,
    ThemeData? theme,
  }) => testApp(
    theme: theme,
    Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Scoreboard(
          match: TwoPlayerMatch(
            firstName: first,
            secondName: second,
            target: 3,
          ),
          oneRow: oneRow,
        ),
      ),
    ),
  );

  testWidgets('by default, two cards with the badge word and the target', (
    tester,
  ) async {
    setWindowSize(tester, const Size(393, 852));
    await tester.pumpWidget(board());

    expect(find.byType(ScoreCard), findsNWidgets(2));
    expect(find.text('adivina'), findsOneWidget);
    expect(find.text('A 3 puntos'), findsOneWidget);
  });

  group('in one row', () {
    testWidgets('cards and target share one line, under 64 px', (tester) async {
      setWindowSize(tester, const Size(360, 540));
      await tester.pumpWidget(board(oneRow: true));

      final cards = find.byType(ScoreCard);
      final target = tester.getRect(find.text('A 3 puntos'));
      expect(tester.getRect(cards.first).right, lessThanOrEqualTo(target.left));
      expect(
        tester.getRect(cards.last).left,
        greaterThanOrEqualTo(target.right),
      );
      expect(tester.getSize(find.byType(Scoreboard)).height, lessThan(64));
      expect(tester.takeException(), isNull);
    });

    testWidgets('the guesser keeps the icon; the word only for readers', (
      tester,
    ) async {
      setWindowSize(tester, const Size(360, 540));
      await tester.pumpWidget(board(oneRow: true));

      expect(find.byIcon(Icons.search_rounded), findsOneWidget);
      expect(find.text('adivina'), findsNothing);
      // Leo guesses the first word, Ana's.
      expect(find.bySemanticsLabel('Leo: 0 puntos, adivina'), findsOneWidget);
      expect(find.bySemanticsLabel('Ana: 0 puntos'), findsOneWidget);
    });

    testWidgets('long names are cut with an ellipsis, read in full', (
      tester,
    ) async {
      setWindowSize(tester, const Size(360, 540));
      const long = 'Maximilianos';
      expect(long.length, TwoPlayerMatch.maxNameLength);
      await tester.pumpWidget(
        board(first: 'Wwwwwwwwwwww', second: long, oneRow: true),
      );

      expect(tester.takeException(), isNull);
      final name = tester.widget<Text>(find.text(long));
      expect(name.overflow, TextOverflow.ellipsis);
      expect(name.maxLines, 1);
      expect(find.bySemanticsLabel('$long: 0 puntos, adivina'), findsOneWidget);
    });

    for (final (name, theme) in [
      ('light', AppTheme.light()),
      ('dark', AppTheme.dark()),
    ]) {
      testWidgets('$name: text contrast', (tester) async {
        setWindowSize(tester, const Size(360, 540));
        await tester.pumpWidget(board(oneRow: true, theme: theme));

        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    }
  });
}
