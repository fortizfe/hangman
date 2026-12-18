import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/difficulty.dart';

void main() {
  test('rules per difficulty', () {
    expect(
      [
        for (final d in Difficulty.values)
          (d.minLetters, d.maxLetters, d.maxMisses, d.showsHint),
      ],
      [(3, 5, 12, true), (6, 8, 10, true), (9, 12, 8, false)],
    );
  });

  test('matches counts letters, accents included', () {
    expect(Difficulty.easy.matches('gato'), isTrue);
    expect(Difficulty.easy.matches('ratón'), isTrue);
    expect(Difficulty.easy.matches('ga'), isFalse);
    expect(Difficulty.medium.matches('elefante'), isTrue);
    expect(Difficulty.medium.matches('cocodrilo'), isFalse);
    expect(Difficulty.hard.matches('cocodrilo'), isTrue);
    expect(Difficulty.hard.matches('abcdefghijklm'), isFalse);
  });

  test('parses its name and rejects unknown ones', () {
    expect(Difficulty.fromName('medium'), Difficulty.medium);
    expect(Difficulty.fromName('nightmare'), isNull);
  });
}
