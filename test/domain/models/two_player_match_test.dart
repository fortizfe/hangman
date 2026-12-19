import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/player_slot.dart';
import 'package:hangman/domain/models/two_player_match.dart';

void main() {
  TwoPlayerMatch match({int target = 3}) =>
      TwoPlayerMatch(firstName: 'Ana', secondName: 'Leo', target: target);

  test('player 1 writes first and player 2 guesses; nobody has points', () {
    final m = match();
    expect(m.writer, PlayerSlot.first);
    expect(m.guesser, PlayerSlot.second);
    expect(m.score(PlayerSlot.first), 0);
    expect(m.score(PlayerSlot.second), 0);
    expect(m.winner, isNull);
    expect(TwoPlayerMatch.maxMisses, 10);
  });

  test('names are trimmed; blank names stay empty for the UI to fill', () {
    final m = TwoPlayerMatch(firstName: '  Ana ', secondName: ' ', target: 5);
    expect(m.name(PlayerSlot.first), 'Ana');
    expect(m.name(PlayerSlot.second), isEmpty);
  });

  test(
    'a guessed word scores for the guesser, a failed one for the writer',
    () {
      final m = match();
      expect(m.awardRound(guessed: true), PlayerSlot.second);
      expect(m.score(PlayerSlot.second), 1);

      m.nextRound();
      expect(m.awardRound(guessed: false), PlayerSlot.second);
      expect(m.score(PlayerSlot.second), 2);
    },
  );

  test('roles swap after every word', () {
    final m = match()..awardRound(guessed: true);
    m.nextRound();
    expect(m.writer, PlayerSlot.second);
    expect(m.guesser, PlayerSlot.first);
    m
      ..awardRound(guessed: false)
      ..nextRound();
    expect(m.writer, PlayerSlot.first);
  });

  test('the first to reach the target wins', () {
    final m = match(target: 3)
      ..awardRound(guessed: true) // Leo guesses: Leo 1
      ..nextRound()
      ..awardRound(guessed: false) // Ana fails Leo's word: Leo 2
      ..nextRound();
    expect(m.winner, isNull);

    m.awardRound(guessed: true); // Leo guesses: Leo 3
    expect(m.score(PlayerSlot.second), 3);
    expect(m.score(PlayerSlot.first), 0);
    expect(m.winner, PlayerSlot.second);
  });

  test('rematch keeps names and target with the score at zero', () {
    final m = match()..awardRound(guessed: true);
    final again = m.rematch();
    expect(again.name(PlayerSlot.first), 'Ana');
    expect(again.target, 3);
    expect(again.score(PlayerSlot.second), 0);
    expect(again.writer, PlayerSlot.first);
  });

  test('only 3, 5 or 7 points', () {
    expect(TwoPlayerMatch.targets, [3, 5, 7]);
    expect(
      () => TwoPlayerMatch(firstName: '', secondName: '', target: 4),
      throwsA(isA<AssertionError>()),
    );
  });
}
