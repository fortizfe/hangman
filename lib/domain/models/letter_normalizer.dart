const _baseLetters = {
  'Á': 'A',
  'À': 'A',
  'Ä': 'A',
  'Â': 'A',
  'Ã': 'A',
  'É': 'E',
  'È': 'E',
  'Ë': 'E',
  'Ê': 'E',
  'Í': 'I',
  'Ì': 'I',
  'Ï': 'I',
  'Î': 'I',
  'Ó': 'O',
  'Ò': 'O',
  'Ö': 'O',
  'Ô': 'O',
  'Õ': 'O',
  'Ú': 'U',
  'Ù': 'U',
  'Ü': 'U',
  'Û': 'U',
  'Ç': 'C',
};

final _guessable = RegExp(r'^[A-ZÑ]$');

/// Upper-cases [letter] and drops its accent, except Ñ, which is a letter.
String normalizeLetter(String letter) {
  final upper = letter.toUpperCase();
  return _baseLetters[upper] ?? upper;
}

/// Whether [letter] is one normalised letter a player can guess.
bool isGuessableLetter(String letter) => _guessable.hasMatch(letter);
