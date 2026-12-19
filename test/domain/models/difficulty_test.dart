import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';
import 'package:hangman/domain/models/hint_rule.dart';

void main() {
  test('misses and hint per difficulty', () {
    expect(
      [for (final d in Difficulty.values) (d.maxMisses, d.hint)],
      [(12, HintRule.shown), (9, HintRule.onRequest), (6, HintRule.none)],
    );
  });

  test('parses its name and rejects unknown ones', () {
    expect(Difficulty.fromName('medium'), Difficulty.medium);
    expect(Difficulty.fromName('nightmare'), isNull);
  });
}
