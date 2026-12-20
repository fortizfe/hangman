import 'hint_rule.dart';

/// Single-player difficulty: allowed misses and category hint. Which words
/// each one gets comes from `splitByDifficulty`, by their letters.
enum Difficulty {
  easy(maxMisses: 12, hint: HintRule.shown),
  medium(maxMisses: 9, hint: HintRule.onRequest),
  hard(maxMisses: 6, hint: HintRule.none);

  const Difficulty({required this.maxMisses, required this.hint});

  final int maxMisses;
  final HintRule hint;

  static Difficulty? fromName(String name) => values.asNameMap()[name];
}
