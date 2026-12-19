import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/alphabet.dart';

void main() {
  test('Spanish has 27 letters with Ñ right after N', () {
    final letters = alphabetFor('es');
    expect(letters, hasLength(27));
    expect(letters.indexOf('Ñ'), letters.indexOf('N') + 1);
  });

  test('English (and anything else) has the 26 Latin letters', () {
    expect(alphabetFor('en'), hasLength(26));
    expect(alphabetFor('en'), isNot(contains('Ñ')));
    expect(alphabetFor('en').first, 'A');
    expect(alphabetFor('en').last, 'Z');
  });
}
