import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/guess_outcome.dart';
import 'package:hangman/domain/models/hangman_game.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/domain/models/word.dart';

import '../../helpers/guess_matchers.dart';

HangmanGame game(String text, {int maxMisses = 12}) => HangmanGame(
  word: Word(text: text, category: 'Animales'),
  maxMisses: maxMisses,
);

void main() {
  test('starts with every slot hidden and nothing drawn', () {
    final g = game('gato');
    expect(g.slots, [null, null, null, null]);
    expect(g.misses, 0);
    expect(g.remainingMisses, 12);
    expect(g.isOver, isFalse);
  });

  test('a hit reveals every occurrence, keeping accents', () {
    final g = game('Cámara');
    expect(g.guess('A'), isHit(3));
    expect(g.slots, [null, 'á', null, 'a', null, 'a']);
    expect(g.letterState('A'), LetterState.hit);
  });

  test('Ñ and N are different letters', () {
    final g = game('niño');
    expect(g.guess('N'), isHit(1));
    expect(g.slots, ['n', null, null, null]);
    expect(g.guess('Ñ'), isHit(1));
    expect(g.slots, ['n', null, 'ñ', null]);
  });

  test('a miss counts and reports the remaining misses', () {
    final g = game('gato', maxMisses: 10);
    expect(g.guess('Z'), isMiss(9));
    expect(g.misses, 1);
    expect(g.letterState('Z'), LetterState.miss);
  });

  test('a letter can only be tried once', () {
    final g = game('gato');
    g.guess('Z');
    expect(g.guess('Z'), isA<AlreadyTried>());
    expect(g.misses, 1);
  });

  test('accepts lower-case and accented input as its base letter', () {
    final g = game('gato');
    expect(g.guess('á'), isHit(1));
    expect(g.guess('A'), isA<AlreadyTried>());
  });

  test('ignores anything that is not a letter', () {
    final g = game('gato');
    expect(g.guess('1'), isA<Ignored>());
    expect(g.guess(''), isA<Ignored>());
  });

  test('revealing every letter wins', () {
    final g = game('oso');
    g.guess('O');
    g.guess('S');
    expect(g.isWon, isTrue);
    expect(g.isOver, isTrue);
    expect(g.guess('Z'), isA<Ignored>());
  });

  test('running out of misses loses', () {
    final g = game('oso', maxMisses: 2);
    g.guess('A');
    g.guess('B');
    expect(g.isLost, isTrue);
    expect(g.guess('O'), isA<Ignored>());
  });

  group('hint', () {
    test('taking it costs one miss, like a wrong letter', () {
      final g = game('gato', maxMisses: 9);
      expect(g.canTakeHint, isTrue);

      expect(g.takeHint(), isTrue);

      expect(g.hintTaken, isTrue);
      expect((g.misses, g.remainingMisses), (1, 8));
    });

    test('only once per word', () {
      final g = game('gato', maxMisses: 9)..takeHint();

      expect(g.canTakeHint, isFalse);
      expect(g.takeHint(), isFalse);
      expect(g.misses, 1);
    });

    test('never with one miss left, so it cannot lose the word', () {
      final g = game('gato', maxMisses: 2)..guess('B');
      expect(g.remainingMisses, 1);

      expect(g.canTakeHint, isFalse);
      expect(g.takeHint(), isFalse);
      expect(g.isLost, isFalse);
    });

    test('not once the word is over', () {
      final g = game('oso', maxMisses: 9)
        ..guess('O')
        ..guess('S');
      expect(g.isWon, isTrue);

      expect(g.canTakeHint, isFalse);
      expect(g.takeHint(), isFalse);
    });

    test('with the hint, the last allowed miss still loses', () {
      final g = game('gato', maxMisses: 3)..takeHint();
      g
        ..guess('B')
        ..guess('C');

      expect(g.isLost, isTrue);
    });
  });
}
