import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/guess_outcome.dart';
import 'package:hangman/domain/models/player_slot.dart';
import 'package:hangman/domain/models/secret_word_error.dart';
import 'package:hangman/domain/models/two_player_match.dart';
import 'package:hangman/ui/two_players/view_models/two_player_phase.dart';
import 'package:hangman/ui/two_players/view_models/two_player_view_model.dart';

import '../../../helpers/guess_matchers.dart';

void main() {
  TwoPlayerViewModel viewModel({int target = 3}) => TwoPlayerViewModel(
    TwoPlayerMatch(firstName: 'Ana', secondName: 'Leo', target: target),
  );

  void guessAll(TwoPlayerViewModel vm, String letters) {
    for (final letter in letters.split('')) {
      vm.guess(letter);
    }
  }

  test('starts with player 1 writing', () {
    final vm = viewModel();
    expect(vm.phase, TwoPlayerPhase.writing);
    expect(vm.match.writer, PlayerSlot.first);
    expect(vm.game, isNull);
  });

  test('an invalid word stays in writing with its error', () {
    final vm = viewModel();
    var notified = 0;
    vm.addListener(() => notified++);

    expect(vm.submitWord('dos gatos', 'es'), isFalse);
    expect(vm.phase, TwoPlayerPhase.writing);
    expect(vm.wordError, SecretWordError.invalidCharacters);
    expect(notified, 1);

    vm.clearWordError();
    expect(vm.wordError, isNull);
  });

  test('a valid word goes to hand-off, then guessing with 10 misses', () {
    final vm = viewModel();

    expect(vm.submitWord(' ratón ', 'es'), isTrue);
    expect(vm.phase, TwoPlayerPhase.handOff);
    expect(vm.game!.word.text, 'RATÓN');
    expect(vm.game!.maxMisses, 10);
    expect(vm.languageCode, 'es');

    vm.startGuessing();
    expect(vm.phase, TwoPlayerPhase.guessing);
  });

  test('guesses only count while guessing', () {
    final vm = viewModel()..submitWord('osos', 'es');
    expect(vm.guess('O'), isA<Ignored>());

    vm.startGuessing();
    expect(vm.guess('O'), isHit(2));
  });

  test('a guessed word scores for the guesser and ends the round', () {
    final vm = viewModel()
      ..submitWord('osos', 'es')
      ..startGuessing();

    guessAll(vm, 'OS');

    expect(vm.phase, TwoPlayerPhase.roundOver);
    expect(vm.lastScorer, PlayerSlot.second);
    expect(vm.match.score(PlayerSlot.second), 1);
  });

  test('a failed word scores for the writer', () {
    final vm = viewModel()
      ..submitWord('osos', 'es')
      ..startGuessing();

    guessAll(vm, 'ABCDEFGHIJ');

    expect(vm.phase, TwoPlayerPhase.roundOver);
    expect(vm.lastScorer, PlayerSlot.first);
  });

  test('next round swaps roles and keeps the language of each word', () {
    final vm = viewModel()
      ..submitWord('osos', 'es')
      ..startGuessing();
    guessAll(vm, 'OS');

    vm.nextRound();
    expect(vm.phase, TwoPlayerPhase.writing);
    expect(vm.match.writer, PlayerSlot.second);
    expect(vm.game, isNull);

    vm.submitWord('frog', 'en');
    expect(vm.languageCode, 'en');
  });

  test('reaching the target ends the match; rematch starts again', () {
    final vm = viewModel(target: 3);
    for (var round = 0; round < 3; round++) {
      vm
        ..submitWord('osos', 'es')
        ..startGuessing();
      // Leo guesses his words, Ana fails hers: Leo scores every round.
      guessAll(vm, vm.match.guesser == PlayerSlot.second ? 'OS' : 'ABCDEFGHIJ');
      if (vm.phase == TwoPlayerPhase.roundOver) vm.nextRound();
    }

    expect(vm.phase, TwoPlayerPhase.matchOver);
    expect(vm.match.winner, PlayerSlot.second);

    vm.rematch();
    expect(vm.phase, TwoPlayerPhase.writing);
    expect(vm.match.score(PlayerSlot.second), 0);
    expect(vm.match.name(PlayerSlot.first), 'Ana');
    expect(vm.match.writer, PlayerSlot.first);
  });
}
