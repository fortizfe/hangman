import 'difficulty.dart';
import 'letter_normalizer.dart';
import 'word.dart';

// Letters by how often they appear in each language: the order a child tries
// them in when nothing else is known. Any language but Spanish uses English.
const _spanishByFrequency = 'EAOSRNIDLCTUMPBGVYQHFZJÑXKW';
const _englishByFrequency = 'ETAOINSHRDLCUMWFGYPBVKJXQZ';

/// How hard [text] is to guess: the misses of a player who tries the
/// [languageCode] letters from most to least frequent until every letter of
/// the word shows. Accents don't count; Ñ is a letter of its own.
int guessingMisses(String text, String languageCode) {
  final missing = text.split('').map(normalizeLetter).toSet();
  final order = languageCode == 'es'
      ? _spanishByFrequency
      : _englishByFrequency;
  var misses = 0;
  for (final letter in order.split('')) {
    if (missing.isEmpty) break;
    if (!missing.remove(letter)) misses++;
  }
  return misses;
}

/// Splits the [words] of [languageCode] with at least [minWordLetters] letters
/// in thirds by [guessingMisses]: the fewest misses are easy, the most are
/// hard. Ties go alphabetically, so the split is always the same.
Map<Difficulty, List<Word>> splitByDifficulty(
  List<Word> words,
  String languageCode,
) {
  final scored =
      [
        for (final word in words)
          if (word.text.length >= minWordLetters)
            (word: word, misses: guessingMisses(word.text, languageCode)),
      ]..sort((a, b) {
        final byMisses = a.misses.compareTo(b.misses);
        return byMisses != 0 ? byMisses : a.word.text.compareTo(b.word.text);
      });
  final sorted = [for (final entry in scored) entry.word];
  final third = sorted.length ~/ 3;
  final twoThirds = sorted.length * 2 ~/ 3;
  return {
    Difficulty.easy: sorted.sublist(0, third),
    Difficulty.medium: sorted.sublist(third, twoThirds),
    Difficulty.hard: sorted.sublist(twoThirds),
  };
}
