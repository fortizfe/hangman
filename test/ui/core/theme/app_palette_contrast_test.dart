import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final lighter = la > lb ? la : lb;
  final darker = la > lb ? lb : la;
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  for (final (name, palette) in [
    ('light', AppPalette.light),
    ('dark', AppPalette.dark),
  ]) {
    group('$name palette meets WCAG AA for normal text (4.5:1)', () {
      test('ink on background, surface and muted', () {
        expect(_contrast(palette.ink, palette.background), greaterThan(4.5));
        expect(_contrast(palette.ink, palette.surface), greaterThan(4.5));
        expect(_contrast(palette.ink, palette.muted), greaterThan(4.5));
      });

      test('onPastel on every pastel fill and the face', () {
        for (final fill in [
          palette.pink,
          palette.mint,
          palette.lavender,
          palette.butter,
          palette.face,
        ]) {
          expect(_contrast(palette.onPastel, fill), greaterThan(4.5));
        }
      });

      test('focus ring stands out from the background (3:1 for UI)', () {
        expect(
          _contrast(palette.focusRing, palette.background),
          greaterThan(3),
        );
      });
    });
  }
}
