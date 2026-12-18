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
  String get spanish => 'Spanish';

  @override
  String get english => 'English';

  @override
  String get comingSoon => 'Coming soon!';

  @override
  String get back => 'Back';

  @override
  String get hangmanIllustration =>
      'A smiling hangman figure drawn in kawaii style';
}
