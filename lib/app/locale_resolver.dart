import 'dart:ui';

import '../l10n/app_locales.dart';

/// Spanish when the device prefers it anywhere in its list, English otherwise.
Locale resolveLocale(List<Locale>? deviceLocales) {
  final prefersSpanish = (deviceLocales ?? const <Locale>[]).any(
    (locale) => locale.languageCode == spanish.languageCode,
  );
  return prefersSpanish ? spanish : english;
}
