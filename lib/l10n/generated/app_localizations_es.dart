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
  String get spanish => 'Español';

  @override
  String get english => 'Inglés';

  @override
  String get comingSoon => '¡Próximamente!';

  @override
  String get back => 'Volver';

  @override
  String get hangmanIllustration =>
      'Un muñeco del ahorcado sonriente, dibujado en estilo kawaii';
}
