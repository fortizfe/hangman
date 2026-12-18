// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Hangman';

  @override
  String get tagline => 'Guess the word letter by letter!';

  @override
  String get onePlayer => '1 player';

  @override
  String get twoPlayers => '2 players';

  @override
  String get language => 'Language';

  @override
  String get comingSoon => 'Coming soon!';

  @override
  String get back => 'Back';

  @override
  String get hangmanIllustration =>
      'A smiling hangman figure drawn in kawaii style';

  @override
  String get chooseDifficulty => 'Choose the difficulty';

  @override
  String get easy => 'Easy';

  @override
  String get medium => 'Medium';

  @override
  String get hard => 'Hard';

  @override
  String difficultyDetails(int minLetters, int maxLetters, int misses) {
    return '$minLetters-$maxLetters letters · $misses misses';
  }

  @override
  String hint(String category) {
    return 'Hint: $category';
  }

  @override
  String missesLeft(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: '$remaining misses left',
      one: '1 miss left',
    );
    return '$_temp0';
  }

  @override
  String letterHit(String letter, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Great! $letter is there $count times',
      one: 'Great! $letter is there once',
    );
    return '$_temp0';
  }

  @override
  String letterMiss(String letter, int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: 'No $letter. $remaining misses left',
      one: 'No $letter. 1 miss left',
    );
    return '$_temp0';
  }

  @override
  String wordProgress(int count, String letters) {
    return '$count-letter word: $letters';
  }

  @override
  String get blank => 'blank';

  @override
  String get keyHit => 'correct';

  @override
  String get keyMiss => 'wrong';

  @override
  String drawingProgress(int stage, int total) {
    return 'Hangman drawing: $stage of $total parts';
  }

  @override
  String get youWon => 'Well done!';

  @override
  String get youLost => 'So close!';

  @override
  String theWordWas(String word) {
    return 'The word was $word';
  }

  @override
  String get anotherWord => 'Another word';

  @override
  String get menu => 'Menu';

  @override
  String get exit => 'Exit';

  @override
  String get loadError => 'Oops! We couldn\'t fetch the words.';

  @override
  String get retry => 'Try again';

  @override
  String get loading => 'Finding a word…';
}
