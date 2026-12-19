import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/domain/models/secret_word.dart';
import 'package:hangman/domain/models/secret_word_error.dart';

void main() {
  test('accepts letters with accents, and ñ in Spanish', () {
    expect(validateSecretWord('ratón', 'es'), isNull);
    expect(validateSecretWord('niño', 'es'), isNull);
    expect(validateSecretWord('Pingüino', 'es'), isNull);
    expect(validateSecretWord('frog', 'en'), isNull);
  });

  test('ignores spaces around the word', () {
    expect(validateSecretWord('  gato ', 'es'), isNull);
  });

  test('empty', () {
    expect(validateSecretWord('', 'es'), SecretWordError.empty);
    expect(validateSecretWord('   ', 'es'), SecretWordError.empty);
  });

  test('spaces inside, numbers, symbols or letters off the keyboard', () {
    for (final text in ['dos gatos', 'gato1', 'ga-to', '¡hola!']) {
      expect(
        validateSecretWord(text, 'es'),
        SecretWordError.invalidCharacters,
        reason: text,
      );
    }
    expect(validateSecretWord('niño', 'en'), SecretWordError.invalidCharacters);
  });

  test('4 to 12 letters', () {
    expect(validateSecretWord('so', 'es'), SecretWordError.tooShort);
    expect(validateSecretWord('sol', 'es'), SecretWordError.tooShort);
    expect(validateSecretWord('gato', 'es'), isNull);
    expect(validateSecretWord('rompecabezas', 'es'), isNull);
    expect(validateSecretWord('rompecabezass', 'es'), SecretWordError.tooLong);
  });

  test('the word to play is trimmed and upper case', () {
    expect(secretWordText('  ratón '), 'RATÓN');
  });
}
