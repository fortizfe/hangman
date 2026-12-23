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
  String get tagline => 'Guess the word letter by letter';

  @override
  String get onePlayer => '1 player';

  @override
  String get twoPlayers => '2 players';

  @override
  String get language => 'Language';

  @override
  String get back => 'Back';

  @override
  String get hangmanIllustration =>
      'A smiling purple monster with horns, next to a gallows made of colourful blocks';

  @override
  String get hangmanIllustrationChalk =>
      'A smiling hand-drawn child, next to a sketched gallows';

  @override
  String get hangmanIllustrationPixel =>
      'A smiling pixel robot, next to a gallows made of blocks';

  @override
  String get hangmanIllustrationReef =>
      'A smiling diver hanging from their air hose, next to a coral gallows';

  @override
  String get hangmanIllustrationJungle =>
      'A smiling monkey hanging from a tree';

  @override
  String get hangmanIllustrationCircus =>
      'A smiling elephant hanging from a circus tent pole';

  @override
  String get hangmanIllustrationPolar =>
      'A smiling penguin in a scarf, hanging from an ice gallows';

  @override
  String get hangmanIllustrationComic =>
      'A smiling superhero hanging next to a comic-panel gallows';

  @override
  String get hangmanIllustrationClay =>
      'A smiling orange clay bear, next to a gallows made of colourful clay rolls';

  @override
  String get chooseDifficulty => 'Choose the difficulty';

  @override
  String get easy => 'Easy';

  @override
  String get medium => 'Medium';

  @override
  String get hard => 'Hard';

  @override
  String difficultyDetails(int misses, String hint) {
    String _temp0 = intl.Intl.selectLogic(hint, {
      'shown': 'with hint',
      'onRequest': 'hint costs 1 miss',
      'other': 'no hint',
    });
    return '$misses misses · $_temp0';
  }

  @override
  String hint(String category) {
    return 'Hint: $category';
  }

  @override
  String get hintButton => 'Hint (−1 miss)';

  @override
  String get hintUnavailable => 'Only 1 miss left';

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

  @override
  String get setupTitle => 'Set up the game';

  @override
  String playerNameLabel(int number) {
    return 'Player $number\'s name';
  }

  @override
  String defaultPlayerName(int number) {
    return 'Player $number';
  }

  @override
  String get playTo => 'How many points to win?';

  @override
  String points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points',
      one: '1 point',
    );
    return '$_temp0';
  }

  @override
  String get start => 'Start';

  @override
  String writeSecretWord(String name) {
    return '$name, write a secret word';
  }

  @override
  String get secretWordLabel => 'Secret word';

  @override
  String get showWord => 'Show word';

  @override
  String get hideWord => 'Hide word';

  @override
  String get done => 'Done';

  @override
  String get wordErrorEmpty => 'Write a word.';

  @override
  String get wordErrorInvalid =>
      'Use only keyboard letters: no spaces, numbers or symbols.';

  @override
  String get wordErrorTooShort => 'It needs at least 4 letters.';

  @override
  String get wordErrorTooLong => 'It can have 12 letters at most.';

  @override
  String passDevice(String name) {
    return 'Pass the device to $name';
  }

  @override
  String get noPeeking => 'No peeking at the word!';

  @override
  String get imReady => 'I\'m ready';

  @override
  String get guessingNow => 'guessing';

  @override
  String playingTo(int target) {
    return 'First to $target';
  }

  @override
  String scoreOf(String name, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score points',
      one: '1 point',
    );
    return '$name: $_temp0';
  }

  @override
  String guessedRound(String name) {
    return '$name guessed it!';
  }

  @override
  String missedRound(String name) {
    return '$name didn\'t guess it!';
  }

  @override
  String pointFor(String name) {
    return 'Point for $name';
  }

  @override
  String scoreLine(
    String first,
    int firstScore,
    String second,
    int secondScore,
  ) {
    return '$first $firstScore, $second $secondScore';
  }

  @override
  String get nextRound => 'Next round';

  @override
  String winner(String name) {
    return '$name wins!';
  }

  @override
  String get rematch => 'Rematch';

  @override
  String get exitMatchTitle => 'Leave the game?';

  @override
  String get exitMatchBody => 'The score will be lost.';

  @override
  String get keepPlaying => 'Keep playing';

  @override
  String get soundOn => 'Sound on';

  @override
  String get soundOff => 'Sound off';

  @override
  String get mute => 'Mute';

  @override
  String get unmute => 'Turn sound on';

  @override
  String get themeBlocks => 'Blocks';

  @override
  String get themeChalk => 'Chalkboard';

  @override
  String get themePixel => 'Pixel';

  @override
  String get themeReef => 'Reef';

  @override
  String get themeJungle => 'Jungle';

  @override
  String get themeCircus => 'Circus';

  @override
  String get themePolar => 'North Pole';

  @override
  String get themeComic => 'Comic';

  @override
  String get themeClay => 'Clay';

  @override
  String get theme => 'Theme';

  @override
  String get themeStyle => 'Style';

  @override
  String get themeMode => 'Mode';

  @override
  String get modeAuto => 'Auto';

  @override
  String get modeLight => 'Light';

  @override
  String get modeDark => 'Dark';
}
