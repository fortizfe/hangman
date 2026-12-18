import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/app/locale_resolver.dart';

void main() {
  group('resolveLocale', () {
    test('returns Spanish for any Spanish device locale', () {
      expect(resolveLocale(const [Locale('es', 'ES')]), const Locale('es'));
      expect(resolveLocale(const [Locale('es', 'MX')]), const Locale('es'));
    });

    test('returns English for English and unsupported locales', () {
      expect(resolveLocale(const [Locale('en', 'US')]), const Locale('en'));
      expect(resolveLocale(const [Locale('fr', 'FR')]), const Locale('en'));
    });

    test('picks Spanish when it is a later preference', () {
      expect(
        resolveLocale(const [Locale('fr'), Locale('es')]),
        const Locale('es'),
      );
    });

    test('falls back to English when there are no device locales', () {
      expect(resolveLocale(null), const Locale('en'));
      expect(resolveLocale(const []), const Locale('en'));
    });
  });
}
