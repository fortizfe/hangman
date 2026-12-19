import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';

void main() {
  test('misses and hint per difficulty', () {
    expect(
      [for (final d in Difficulty.values) (d.maxMisses, d.showsHint)],
      [(12, true), (9, true), (6, false)],
    );
  });

  test('parses its name and rejects unknown ones', () {
    expect(Difficulty.fromName('medium'), Difficulty.medium);
    expect(Difficulty.fromName('nightmare'), isNull);
  });
}
