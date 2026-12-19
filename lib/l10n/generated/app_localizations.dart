import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
  ];

  /// Game title on the home screen and browser tab.
  ///
  /// In es, this message translates to:
  /// **'Ahorcado'**
  String get appTitle;

  /// Short subtitle under the title.
  ///
  /// In es, this message translates to:
  /// **'¡Adivina la palabra letra a letra!'**
  String get tagline;

  /// Button that opens single-player mode.
  ///
  /// In es, this message translates to:
  /// **'1 jugador'**
  String get onePlayer;

  /// Button that opens two-player mode.
  ///
  /// In es, this message translates to:
  /// **'2 jugadores'**
  String get twoPlayers;

  /// Accessible label of the language selector.
  ///
  /// In es, this message translates to:
  /// **'Idioma'**
  String get language;

  /// Placeholder message for modes not built yet.
  ///
  /// In es, this message translates to:
  /// **'¡Próximamente!'**
  String get comingSoon;

  /// Button that returns to the home screen.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get back;

  /// Screen-reader description of the home illustration.
  ///
  /// In es, this message translates to:
  /// **'Un muñeco del ahorcado sonriente, dibujado en estilo kawaii'**
  String get hangmanIllustration;

  /// Title of the difficulty picker.
  ///
  /// In es, this message translates to:
  /// **'Elige la dificultad'**
  String get chooseDifficulty;

  /// Easy difficulty.
  ///
  /// In es, this message translates to:
  /// **'Fácil'**
  String get easy;

  /// Medium difficulty.
  ///
  /// In es, this message translates to:
  /// **'Medio'**
  String get medium;

  /// Hard difficulty.
  ///
  /// In es, this message translates to:
  /// **'Difícil'**
  String get hard;

  /// Word length and allowed misses of a difficulty.
  ///
  /// In es, this message translates to:
  /// **'{minLetters}-{maxLetters} letras · {misses} fallos'**
  String difficultyDetails(int minLetters, int maxLetters, int misses);

  /// Category of the word shown as a hint.
  ///
  /// In es, this message translates to:
  /// **'Pista: {category}'**
  String hint(String category);

  /// Misses the player can still make.
  ///
  /// In es, this message translates to:
  /// **'{remaining, plural, =1{Te queda 1 fallo} other{Te quedan {remaining} fallos}}'**
  String missesLeft(int remaining);

  /// Screen-reader announcement after a correct letter.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{¡Bien! La {letter} está una vez} other{¡Bien! La {letter} está {count} veces}}'**
  String letterHit(String letter, int count);

  /// Screen-reader announcement after a wrong letter.
  ///
  /// In es, this message translates to:
  /// **'{remaining, plural, =1{La {letter} no está. Te queda 1 fallo} other{La {letter} no está. Te quedan {remaining} fallos}}'**
  String letterMiss(String letter, int remaining);

  /// Screen-reader reading of the word slots.
  ///
  /// In es, this message translates to:
  /// **'Palabra de {count} letras: {letters}'**
  String wordProgress(int count, String letters);

  /// Screen-reader name of a hidden letter.
  ///
  /// In es, this message translates to:
  /// **'hueco'**
  String get blank;

  /// Screen-reader state of a correct key.
  ///
  /// In es, this message translates to:
  /// **'acierto'**
  String get keyHit;

  /// Screen-reader state of a wrong key.
  ///
  /// In es, this message translates to:
  /// **'fallo'**
  String get keyMiss;

  /// Screen-reader description of the game drawing.
  ///
  /// In es, this message translates to:
  /// **'Dibujo del ahorcado: {stage} de {total} partes'**
  String drawingProgress(int stage, int total);

  /// Title when the word is guessed.
  ///
  /// In es, this message translates to:
  /// **'¡Muy bien!'**
  String get youWon;

  /// Kind title when the misses run out.
  ///
  /// In es, this message translates to:
  /// **'¡Casi!'**
  String get youLost;

  /// Shows the word at the end of a game.
  ///
  /// In es, this message translates to:
  /// **'La palabra era {word}'**
  String theWordWas(String word);

  /// Starts a new word.
  ///
  /// In es, this message translates to:
  /// **'Otra palabra'**
  String get anotherWord;

  /// Goes back to the home page.
  ///
  /// In es, this message translates to:
  /// **'Menú'**
  String get menu;

  /// Leaves the game for the difficulty picker.
  ///
  /// In es, this message translates to:
  /// **'Salir'**
  String get exit;

  /// Friendly message when the word list cannot load.
  ///
  /// In es, this message translates to:
  /// **'¡Uy! No hemos podido traer las palabras.'**
  String get loadError;

  /// Tries loading again.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// Shown while a word loads.
  ///
  /// In es, this message translates to:
  /// **'Buscando una palabra…'**
  String get loading;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
