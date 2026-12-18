import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/letter_normalizer.dart';

void main() {
  test('removes accents and upper-cases', () {
    expect(
      [
        'a',
        'á',
        'À',
        'ä',
        'â',
        'é',
        'í',
        'ó',
        'ú',
        'ü',
        'ç',
      ].map(normalizeLetter),
      ['A', 'A', 'A', 'A', 'A', 'E', 'I', 'O', 'U', 'U', 'C'],
    );
  });

  test('keeps Ñ as its own letter', () {
    expect(normalizeLetter('ñ'), 'Ñ');
    expect(normalizeLetter('Ñ'), 'Ñ');
  });

  test('isLetter accepts A-Z and Ñ only after normalising', () {
    expect(isGuessableLetter('B'), isTrue);
    expect(isGuessableLetter('Ñ'), isTrue);
    expect(isGuessableLetter('1'), isFalse);
    expect(isGuessableLetter(' '), isFalse);
    expect(isGuessableLetter('AB'), isFalse);
  });
}
