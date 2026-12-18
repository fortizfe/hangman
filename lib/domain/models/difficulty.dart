/// Single-player difficulty: word length, allowed misses and category hint.
enum Difficulty {
  easy(minLetters: 3, maxLetters: 5, maxMisses: 12, showsHint: true),
  medium(minLetters: 6, maxLetters: 8, maxMisses: 10, showsHint: true),
  hard(minLetters: 9, maxLetters: 12, maxMisses: 8, showsHint: false);

  const Difficulty({
    required this.minLetters,
    required this.maxLetters,
    required this.maxMisses,
    required this.showsHint,
  });

  final int minLetters;
  final int maxLetters;
  final int maxMisses;
  final bool showsHint;

  /// Whether [word] (letters only, accents allowed) has this difficulty's length.
  bool matches(String word) =>
      word.length >= minLetters && word.length <= maxLetters;

  static Difficulty? fromName(String name) {
    for (final difficulty in values) {
      if (difficulty.name == name) return difficulty;
    }
    return null;
  }
}
