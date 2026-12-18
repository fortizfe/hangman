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
  String get tagline => '¡Adivina la palabra letra a letra!';

  @override
  String get onePlayer => '1 jugador';

  @override
  String get twoPlayers => '2 jugadores';

  @override
  String get language => 'Idioma';

  @override
  String get comingSoon => '¡Próximamente!';

  @override
  String get back => 'Volver';

  @override
  String get hangmanIllustration =>
      'Un muñeco del ahorcado sonriente, dibujado en estilo kawaii';

  @override
  String get chooseDifficulty => 'Elige la dificultad';

  @override
  String get easy => 'Fácil';

  @override
  String get medium => 'Medio';

  @override
  String get hard => 'Difícil';

  @override
  String difficultyDetails(int minLetters, int maxLetters, int misses) {
    return '$minLetters-$maxLetters letras · $misses fallos';
  }

  @override
  String hint(String category) {
    return 'Pista: $category';
  }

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
}
