import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/word.dart';
import 'package:hangman/domain/models/word_difficulty.dart';

List<Word> words(String texts) => [
  for (final text in texts.split(' ')) Word(text: text, category: 'Cosas'),
];

List<String> textsOf(List<Word> words) => [for (final w in words) w.text];

void main() {
  group('guessingMisses', () {
    test('misses before every letter shows, in frequency order', () {
      // E A O S R N: misses E, O, S → 3.
      expect(guessingMisses('rana', 'es'), 3);
      // E T A O I N S H R: misses T, A, O, I, N → 4 in English.
      expect(guessingMisses('horse', 'en'), 4);
    });

    test('rare letters cost more than a long word with common ones', () {
      expect(
        guessingMisses('kiwi', 'es'),
        greaterThan(guessingMisses('dinosaurio', 'es')),
      );
    });

    test('accents and diaeresis do not count', () {
      expect(guessingMisses('sandía', 'es'), guessingMisses('sandia', 'es'));
      expect(
        guessingMisses('pingüino', 'es'),
        guessingMisses('pinguino', 'es'),
      );
    });

    test('Ñ is a letter of its own, near the end in Spanish', () {
      expect(guessingMisses('nino', 'es'), 4);
      expect(guessingMisses('niño', 'es'), 20);
    });
  });

  group('splitByDifficulty', () {
    test('thirds from fewest to most misses, short words left out', () {
      final split = splitByDifficulty(
        words('nnnn sol rrrr eeee ssss aaaa oooo'),
        'es',
      );

      expect(textsOf(split[Difficulty.easy]!), ['eeee', 'aaaa']);
      expect(textsOf(split[Difficulty.medium]!), ['oooo', 'ssss']);
      expect(textsOf(split[Difficulty.hard]!), ['rrrr', 'nnnn']);
    });

    test('ties go alphabetically, so the split never changes', () {
      final split = splitByDifficulty(words('eeee eaea aeae'), 'es');

      expect(textsOf(split[Difficulty.easy]!), ['aeae']);
      expect(textsOf(split[Difficulty.medium]!), ['eaea']);
      expect(textsOf(split[Difficulty.hard]!), ['eeee']);
    });

    test('no words leaves every difficulty empty', () {
      final split = splitByDifficulty(words('sol'), 'es');

      for (final difficulty in Difficulty.values) {
        expect(split[difficulty], isEmpty, reason: difficulty.name);
      }
    });
  });

  test('a word needs at least 4 letters', () {
    expect(minWordLetters, 4);
  });
}
