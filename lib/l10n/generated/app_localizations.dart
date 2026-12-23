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
  /// **'Adivina la palabra letra a letra'**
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

  /// Button that returns to the home screen.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get back;

  /// Screen-reader description of the home illustration.
  ///
  /// In es, this message translates to:
  /// **'Un monstruito lila con cuernos y sonriente, junto a una horca de bloques de colores'**
  String get hangmanIllustration;

  /// Screen-reader description of the home illustration with the Pizarra theme.
  ///
  /// In es, this message translates to:
  /// **'Un niño sonriente dibujado a mano, junto a una horca a trazos'**
  String get hangmanIllustrationChalk;

  /// Screen-reader description of the home illustration with the Pixel theme.
  ///
  /// In es, this message translates to:
  /// **'Un robot sonriente hecho de píxeles, junto a una horca de bloques'**
  String get hangmanIllustrationPixel;

  /// Screen-reader description of the home illustration with the Reef theme.
  ///
  /// In es, this message translates to:
  /// **'Un buzo sonriente colgado de su manguera de aire, junto a una horca de coral'**
  String get hangmanIllustrationReef;

  /// Screen-reader description of the home illustration with the Jungle theme.
  ///
  /// In es, this message translates to:
  /// **'Un mono sonriente colgado de un árbol'**
  String get hangmanIllustrationJungle;

  /// Screen-reader description of the home illustration with the Circus theme.
  ///
  /// In es, this message translates to:
  /// **'Un elefante sonriente colgado de un poste de carpa'**
  String get hangmanIllustrationCircus;

  /// Screen-reader description of the home illustration with the North Pole theme.
  ///
  /// In es, this message translates to:
  /// **'Un pingüino sonriente con bufanda, colgado de una horca de hielo'**
  String get hangmanIllustrationPolar;

  /// Screen-reader description of the home illustration with the Comic theme.
  ///
  /// In es, this message translates to:
  /// **'Un superhéroe sonriente colgado junto a una horca de viñeta'**
  String get hangmanIllustrationComic;

  /// Screen-reader description of the home illustration with the Clay theme.
  ///
  /// In es, this message translates to:
  /// **'Un osito sonriente de plastilina naranja, junto a una horca de churros de colores'**
  String get hangmanIllustrationClay;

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

  /// Allowed misses and hint of a difficulty; hint is shown, onRequest or none.
  ///
  /// In es, this message translates to:
  /// **'{misses} fallos · {hint, select, shown{con pista} onRequest{pista por 1 fallo} other{sin pista}}'**
  String difficultyDetails(int misses, String hint);

  /// Category of the word shown as a hint.
  ///
  /// In es, this message translates to:
  /// **'Pista: {category}'**
  String hint(String category);

  /// Medium mode: asks for the category hint, which costs one miss.
  ///
  /// In es, this message translates to:
  /// **'Pista (−1 fallo)'**
  String get hintButton;

  /// Medium mode: the hint button, disabled because the hint would lose the word.
  ///
  /// In es, this message translates to:
  /// **'Te queda solo 1 fallo'**
  String get hintUnavailable;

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

  /// Title of the two-player setup.
  ///
  /// In es, this message translates to:
  /// **'Preparad la partida'**
  String get setupTitle;

  /// Label of a name field.
  ///
  /// In es, this message translates to:
  /// **'Nombre del jugador {number}'**
  String playerNameLabel(int number);

  /// Name used when a player leaves it blank.
  ///
  /// In es, this message translates to:
  /// **'Jugador {number}'**
  String defaultPlayerName(int number);

  /// Label of the target picker.
  ///
  /// In es, this message translates to:
  /// **'¿A cuántos puntos?'**
  String get playTo;

  /// A number of points.
  ///
  /// In es, this message translates to:
  /// **'{count, plural, =1{1 punto} other{{count} puntos}}'**
  String points(int count);

  /// Starts the two-player game.
  ///
  /// In es, this message translates to:
  /// **'Empezar'**
  String get start;

  /// Title when a player writes the word.
  ///
  /// In es, this message translates to:
  /// **'{name}, escribe una palabra secreta'**
  String writeSecretWord(String name);

  /// Label of the hidden word field.
  ///
  /// In es, this message translates to:
  /// **'Palabra secreta'**
  String get secretWordLabel;

  /// Shows the hidden word.
  ///
  /// In es, this message translates to:
  /// **'Mostrar palabra'**
  String get showWord;

  /// Hides the word again.
  ///
  /// In es, this message translates to:
  /// **'Ocultar palabra'**
  String get hideWord;

  /// Confirms the written word.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get done;

  /// Error: the word is empty.
  ///
  /// In es, this message translates to:
  /// **'Escribe una palabra.'**
  String get wordErrorEmpty;

  /// Error: characters that cannot be guessed.
  ///
  /// In es, this message translates to:
  /// **'Usa solo letras del teclado, sin espacios, números ni símbolos.'**
  String get wordErrorInvalid;

  /// Error: fewer than 3 letters.
  ///
  /// In es, this message translates to:
  /// **'Tiene que tener al menos 4 letras.'**
  String get wordErrorTooShort;

  /// Error: more than 12 letters.
  ///
  /// In es, this message translates to:
  /// **'Puede tener 12 letras como mucho.'**
  String get wordErrorTooLong;

  /// Hand-off title.
  ///
  /// In es, this message translates to:
  /// **'Pasa el dispositivo a {name}'**
  String passDevice(String name);

  /// Hand-off reminder.
  ///
  /// In es, this message translates to:
  /// **'¡Sin mirar la palabra!'**
  String get noPeeking;

  /// The guesser is ready to play.
  ///
  /// In es, this message translates to:
  /// **'Estoy listo/a'**
  String get imReady;

  /// Badge on the player who guesses now.
  ///
  /// In es, this message translates to:
  /// **'adivina'**
  String get guessingNow;

  /// Target of the match.
  ///
  /// In es, this message translates to:
  /// **'A {target} puntos'**
  String playingTo(int target);

  /// Screen-reader reading of a player's score.
  ///
  /// In es, this message translates to:
  /// **'{name}: {score, plural, =1{1 punto} other{{score} puntos}}'**
  String scoreOf(String name, int score);

  /// Round result: the guesser got it.
  ///
  /// In es, this message translates to:
  /// **'¡{name} lo ha adivinado!'**
  String guessedRound(String name);

  /// Round result: the guesser ran out of misses.
  ///
  /// In es, this message translates to:
  /// **'¡{name} no lo ha adivinado!'**
  String missedRound(String name);

  /// Who scores the round.
  ///
  /// In es, this message translates to:
  /// **'Punto para {name}'**
  String pointFor(String name);

  /// Score read aloud.
  ///
  /// In es, this message translates to:
  /// **'{first} {firstScore}, {second} {secondScore}'**
  String scoreLine(
    String first,
    int firstScore,
    String second,
    int secondScore,
  );

  /// Starts the next round.
  ///
  /// In es, this message translates to:
  /// **'Siguiente ronda'**
  String get nextRound;

  /// Winner title.
  ///
  /// In es, this message translates to:
  /// **'¡{name} gana!'**
  String winner(String name);

  /// Plays again with the same names and target.
  ///
  /// In es, this message translates to:
  /// **'Revancha'**
  String get rematch;

  /// Exit confirmation title.
  ///
  /// In es, this message translates to:
  /// **'¿Salir de la partida?'**
  String get exitMatchTitle;

  /// Exit confirmation text.
  ///
  /// In es, this message translates to:
  /// **'Se perderá el marcador.'**
  String get exitMatchBody;

  /// Cancels leaving the game.
  ///
  /// In es, this message translates to:
  /// **'Seguir jugando'**
  String get keepPlaying;

  /// Sound button state for screen readers.
  ///
  /// In es, this message translates to:
  /// **'Sonido activado'**
  String get soundOn;

  /// Sound button state for screen readers.
  ///
  /// In es, this message translates to:
  /// **'Sonido desactivado'**
  String get soundOff;

  /// Action of the sound button when sound is on (tooltip and hint).
  ///
  /// In es, this message translates to:
  /// **'Silenciar'**
  String get mute;

  /// Action of the sound button when sound is off (tooltip and hint).
  ///
  /// In es, this message translates to:
  /// **'Activar sonido'**
  String get unmute;

  /// Name of the Bloques theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Bloques'**
  String get themeBlocks;

  /// Name of the Pizarra theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Pizarra'**
  String get themeChalk;

  /// Name of the Pixel theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Píxel'**
  String get themePixel;

  /// Name of the Reef theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Arrecife'**
  String get themeReef;

  /// Name of the Jungle theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Selva'**
  String get themeJungle;

  /// Name of the Circus theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Circo'**
  String get themeCircus;

  /// Name of the North Pole theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Polo Norte'**
  String get themePolar;

  /// Name of the Comic theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Cómic'**
  String get themeComic;

  /// Name of the Clay theme in the theme picker.
  ///
  /// In es, this message translates to:
  /// **'Plastilina'**
  String get themeClay;

  /// Label of the theme button and title of its panel.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get theme;

  /// Name of the theme group (Bloques…) in the theme panel.
  ///
  /// In es, this message translates to:
  /// **'Estilo'**
  String get themeStyle;

  /// Name of the light/dark group in the theme panel.
  ///
  /// In es, this message translates to:
  /// **'Modo'**
  String get themeMode;

  /// Mode that follows the system light or dark setting.
  ///
  /// In es, this message translates to:
  /// **'Auto'**
  String get modeAuto;

  /// Light mode.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get modeLight;

  /// Dark mode.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get modeDark;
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
