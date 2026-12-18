import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/guess_outcome.dart';
import 'package:hangman/domain/models/hangman_game.dart';
import 'package:hangman/domain/models/letter_state.dart';
import 'package:hangman/domain/models/word.dart';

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
    expect(g.drawingStage, 0);
    expect(g.isOver, isFalse);
  });

  test('a hit reveals every occurrence, keeping accents', () {
    final g = game('Cámara');
    expect(g.guess('A'), const Hit(3));
    expect(g.slots, [null, 'á', null, 'a', null, 'a']);
    expect(g.letterState('A'), LetterState.hit);
  });

  test('Ñ and N are different letters', () {
    final g = game('niño');
    expect(g.guess('N'), const Hit(1));
    expect(g.slots, ['n', null, null, null]);
    expect(g.guess('Ñ'), const Hit(1));
    expect(g.slots, ['n', null, 'ñ', null]);
  });

  test('a miss counts and reports the remaining misses', () {
    final g = game('gato', maxMisses: 10);
    expect(g.guess('Z'), const Miss(9));
    expect(g.misses, 1);
    expect(g.letterState('Z'), LetterState.miss);
  });

  test('a letter can only be tried once', () {
    final g = game('gato');
    g.guess('Z');
    expect(g.guess('Z'), const AlreadyTried());
    expect(g.misses, 1);
  });

  test('accepts lower-case and accented input as its base letter', () {
    final g = game('gato');
    expect(g.guess('á'), const Hit(1));
    expect(g.guess('A'), const AlreadyTried());
  });

  test('ignores anything that is not a letter', () {
    final g = game('gato');
    expect(g.guess('1'), const Ignored());
    expect(g.guess(''), const Ignored());
  });

  test('revealing every letter wins', () {
    final g = game('oso');
    g.guess('O');
    g.guess('S');
    expect(g.isWon, isTrue);
    expect(g.isOver, isTrue);
    expect(g.guess('Z'), const Ignored());
  });

  test('running out of misses loses', () {
    final g = game('oso', maxMisses: 2);
    g.guess('A');
    g.guess('B');
    expect(g.isLost, isTrue);
    expect(g.guess('O'), const Ignored());
  });

  test('the drawing has 12 stages and the last allowed miss completes it', () {
    expect(HangmanGame.drawingStages, 12);
    for (final maxMisses in [12, 10, 8]) {
      final g = game('oso', maxMisses: maxMisses);
      final stages = <int>[];
      for (final letter in 'ABCDEFGHIJKL'.split('').take(maxMisses)) {
        g.guess(letter);
        stages.add(g.drawingStage);
      }
      expect(stages.last, 12, reason: '$maxMisses misses');
      expect(stages, orderedEquals([...stages]..sort()));
      expect(stages.toSet().length, maxMisses, reason: 'every miss draws');
    }
  });
}
