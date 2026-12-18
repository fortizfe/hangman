import 'dart:ui';

const spanish = Locale('es');
const english = Locale('en');
const supportedAppLocales = [spanish, english];

/// Spanish when the device prefers it anywhere in its list, English otherwise.
Locale resolveLocale(List<Locale>? deviceLocales) {
  final prefersSpanish = (deviceLocales ?? const <Locale>[]).any(
    (locale) => locale.languageCode == spanish.languageCode,
  );
  return prefersSpanish ? spanish : english;
}
