import 'guess_outcome.dart';
import 'letter_normalizer.dart';
import 'letter_state.dart';
import 'word.dart';

/// One round of hangman: the rules, with no UI or Flutter in it.
class HangmanGame {
  HangmanGame({required this.word, required this.maxMisses})
    : assert(maxMisses > 0),
      _letters = word.text.split(''),
      _baseLetters = word.text.split('').map(normalizeLetter).toList();

  /// Stages of the hangman drawing; the last allowed miss reaches the last one.
  static const int drawingStages = 12;

  final Word word;
  final int maxMisses;
  final List<String> _letters;
  final List<String> _baseLetters;
  final Map<String, LetterState> _tried = {};

  int get misses =>
      _tried.values.where((state) => state == LetterState.miss).length;

  int get remainingMisses => maxMisses - misses;

  bool get isWon =>
      _baseLetters.every((letter) => _tried[letter] == LetterState.hit);

  bool get isLost => misses >= maxMisses;

  bool get isOver => isWon || isLost;

  /// The word's letters as written once revealed (accents kept), null if hidden.
  List<String?> get slots => [
    for (var i = 0; i < _letters.length; i++)
      _tried[_baseLetters[i]] == LetterState.hit ? _letters[i] : null,
  ];

  int get drawingStage => (misses * drawingStages / maxMisses).ceil();

  LetterState letterState(String letter) =>
      _tried[normalizeLetter(letter)] ?? LetterState.untried;

  GuessOutcome guess(String input) {
    final letter = normalizeLetter(input);
    if (isOver || !isGuessableLetter(letter)) return const Ignored();
    if (_tried.containsKey(letter)) return const AlreadyTried();

    final count = _baseLetters.where((base) => base == letter).length;
    if (count > 0) {
      _tried[letter] = LetterState.hit;
      return Hit(count);
    }
    _tried[letter] = LetterState.miss;
    return Miss(remainingMisses);
  }
}
