import 'alphabet.dart';
import 'letter_normalizer.dart';
import 'secret_word_error.dart';
import 'word.dart';

const _maxLetters = 12;

/// Checks a word written for the rival: [minWordLetters]-12 letters, all of them on the
/// [languageCode] keyboard (accents allowed). Null means it is playable.
SecretWordError? validateSecretWord(String text, String languageCode) {
  final word = text.trim();
  if (word.isEmpty) return SecretWordError.empty;
  final keyboard = alphabetFor(languageCode).toSet();
  if (!word.split('').every((c) => keyboard.contains(normalizeLetter(c)))) {
    return SecretWordError.invalidCharacters;
  }
  if (word.length < minWordLetters) return SecretWordError.tooShort;
  if (word.length > _maxLetters) return SecretWordError.tooLong;
  return null;
}

/// The text to play once [validateSecretWord] accepted it.
String secretWordText(String text) => text.trim().toUpperCase();
