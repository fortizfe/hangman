/// Single-player difficulty: allowed misses and category hint. Which words
/// each one gets comes from `splitByDifficulty`, by their letters.
enum Difficulty {
  easy(maxMisses: 12, showsHint: true),
  medium(maxMisses: 9, showsHint: true),
  hard(maxMisses: 6, showsHint: false);

  const Difficulty({required this.maxMisses, required this.showsHint});

  final int maxMisses;
  final bool showsHint;

  static Difficulty? fromName(String name) => values.asNameMap()[name];
}
