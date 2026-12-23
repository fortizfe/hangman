// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Ahorcado';

  @override
  String get tagline => 'Adivina la palabra letra a letra';

  @override
  String get onePlayer => '1 jugador';

  @override
  String get twoPlayers => '2 jugadores';

  @override
  String get language => 'Idioma';

  @override
  String get back => 'Volver';

  @override
  String get hangmanIllustration =>
      'Un monstruito lila con cuernos y sonriente, junto a una horca de bloques de colores';

  @override
  String get hangmanIllustrationChalk =>
      'Un niño sonriente dibujado a mano, junto a una horca a trazos';

  @override
  String get hangmanIllustrationPixel =>
      'Un robot sonriente hecho de píxeles, junto a una horca de bloques';

  @override
  String get hangmanIllustrationReef =>
      'Un buzo sonriente colgado de su manguera de aire, junto a una horca de coral';

  @override
  String get hangmanIllustrationJungle =>
      'Un mono sonriente colgado de un árbol';

  @override
  String get hangmanIllustrationCircus =>
      'Un elefante sonriente colgado de un poste de carpa';

  @override
  String get hangmanIllustrationPolar =>
      'Un pingüino sonriente con bufanda, colgado de una horca de hielo';

  @override
  String get hangmanIllustrationComic =>
      'Un superhéroe sonriente colgado junto a una horca de viñeta';

  @override
  String get hangmanIllustrationClay =>
      'Un osito sonriente de plastilina naranja, junto a una horca de churros de colores';

  @override
  String get chooseDifficulty => 'Elige la dificultad';

  @override
  String get easy => 'Fácil';

  @override
  String get medium => 'Medio';

  @override
  String get hard => 'Difícil';

  @override
  String difficultyDetails(int misses, String hint) {
    String _temp0 = intl.Intl.selectLogic(hint, {
      'shown': 'con pista',
      'onRequest': 'pista por 1 fallo',
      'other': 'sin pista',
    });
    return '$misses fallos · $_temp0';
  }

  @override
  String hint(String category) {
    return 'Pista: $category';
  }

  @override
  String get hintButton => 'Pista (−1 fallo)';

  @override
  String get hintUnavailable => 'Te queda solo 1 fallo';

  @override
  String missesLeft(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: 'Te quedan $remaining fallos',
      one: 'Te queda 1 fallo',
    );
    return '$_temp0';
  }

  @override
  String letterHit(String letter, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '¡Bien! La $letter está $count veces',
      one: '¡Bien! La $letter está una vez',
    );
    return '$_temp0';
  }

  @override
  String letterMiss(String letter, int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: 'La $letter no está. Te quedan $remaining fallos',
      one: 'La $letter no está. Te queda 1 fallo',
    );
    return '$_temp0';
  }

  @override
  String wordProgress(int count, String letters) {
    return 'Palabra de $count letras: $letters';
  }

  @override
  String get blank => 'hueco';

  @override
  String get keyHit => 'acierto';

  @override
  String get keyMiss => 'fallo';

  @override
  String drawingProgress(int stage, int total) {
    return 'Dibujo del ahorcado: $stage de $total partes';
  }

  @override
  String get youWon => '¡Muy bien!';

  @override
  String get youLost => '¡Casi!';

  @override
  String theWordWas(String word) {
    return 'La palabra era $word';
  }

  @override
  String get anotherWord => 'Otra palabra';

  @override
  String get menu => 'Menú';

  @override
  String get exit => 'Salir';

  @override
  String get loadError => '¡Uy! No hemos podido traer las palabras.';

  @override
  String get retry => 'Reintentar';

  @override
  String get loading => 'Buscando una palabra…';

  @override
  String get setupTitle => 'Preparad la partida';

  @override
  String playerNameLabel(int number) {
    return 'Nombre del jugador $number';
  }

  @override
  String defaultPlayerName(int number) {
    return 'Jugador $number';
  }

  @override
  String get playTo => '¿A cuántos puntos?';

  @override
  String points(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puntos',
      one: '1 punto',
    );
    return '$_temp0';
  }

  @override
  String get start => 'Empezar';

  @override
  String writeSecretWord(String name) {
    return '$name, escribe una palabra secreta';
  }

  @override
  String get secretWordLabel => 'Palabra secreta';

  @override
  String get showWord => 'Mostrar palabra';

  @override
  String get hideWord => 'Ocultar palabra';

  @override
  String get done => 'Listo';

  @override
  String get wordErrorEmpty => 'Escribe una palabra.';

  @override
  String get wordErrorInvalid =>
      'Usa solo letras del teclado, sin espacios, números ni símbolos.';

  @override
  String get wordErrorTooShort => 'Tiene que tener al menos 4 letras.';

  @override
  String get wordErrorTooLong => 'Puede tener 12 letras como mucho.';

  @override
  String passDevice(String name) {
    return 'Pasa el dispositivo a $name';
  }

  @override
  String get noPeeking => '¡Sin mirar la palabra!';

  @override
  String get imReady => 'Estoy listo/a';

  @override
  String get guessingNow => 'adivina';

  @override
  String playingTo(int target) {
    return 'A $target puntos';
  }

  @override
  String scoreOf(String name, int score) {
    String _temp0 = intl.Intl.pluralLogic(
      score,
      locale: localeName,
      other: '$score puntos',
      one: '1 punto',
    );
    return '$name: $_temp0';
  }

  @override
  String guessedRound(String name) {
    return '¡$name lo ha adivinado!';
  }

  @override
  String missedRound(String name) {
    return '¡$name no lo ha adivinado!';
  }

  @override
  String pointFor(String name) {
    return 'Punto para $name';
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
  String get nextRound => 'Siguiente ronda';

  @override
  String winner(String name) {
    return '¡$name gana!';
  }

  @override
  String get rematch => 'Revancha';

  @override
  String get exitMatchTitle => '¿Salir de la partida?';

  @override
  String get exitMatchBody => 'Se perderá el marcador.';

  @override
  String get keepPlaying => 'Seguir jugando';

  @override
  String get soundOn => 'Sonido activado';

  @override
  String get soundOff => 'Sonido desactivado';

  @override
  String get mute => 'Silenciar';

  @override
  String get unmute => 'Activar sonido';

  @override
  String get themeBlocks => 'Bloques';

  @override
  String get themeChalk => 'Pizarra';

  @override
  String get themePixel => 'Píxel';

  @override
  String get themeReef => 'Arrecife';

  @override
  String get themeJungle => 'Selva';

  @override
  String get themeCircus => 'Circo';

  @override
  String get themePolar => 'Polo Norte';

  @override
  String get themeComic => 'Cómic';

  @override
  String get themeClay => 'Plastilina';

  @override
  String get theme => 'Tema';

  @override
  String get themeStyle => 'Estilo';

  @override
  String get themeMode => 'Modo';

  @override
  String get modeAuto => 'Auto';

  @override
  String get modeLight => 'Claro';

  @override
  String get modeDark => 'Oscuro';
}
