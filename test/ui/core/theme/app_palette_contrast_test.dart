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
  test('Papel hit keys are their own green, with the text on it', () {
    expect(AppPalette.paperLight.hit, const Color(0xFF23786A));
    expect(AppPalette.paperLight.onHit, const Color(0xFFFFFFFF));
    expect(AppPalette.paperDark.hit, const Color(0xFF5CC7AE));
    expect(AppPalette.paperDark.onHit, const Color(0xFF0B2420));
  });

  test('in Bloques a hit key is sunflower with its onPiece text', () {
    for (final palette in [AppPalette.light, AppPalette.dark]) {
      expect(palette.hit, palette.sunflower);
      expect(palette.onHit, palette.onPiece);
    }
  });

  test('in Bloques the shadow is the outline colour', () {
    for (final palette in [AppPalette.light, AppPalette.dark]) {
      expect(palette.shadow, palette.outline);
    }
  });

  test('Bloques dark shadow stands out from the background (1.5:1)', () {
    final palette = AppPalette.dark;
    expect(_contrast(palette.shadow, palette.background), greaterThan(1.5));
  });

  for (final (name, palette) in [
    ('light', AppPalette.light),
    ('dark', AppPalette.dark),
    ('paper light', AppPalette.paperLight),
    ('paper dark', AppPalette.paperDark),
  ]) {
    group('$name palette meets WCAG AA', () {
      test('ink and inkSoft on background, surface and muted (4.5:1)', () {
        for (final text in [palette.ink, palette.inkSoft]) {
          for (final fill in [
            palette.background,
            palette.surface,
            palette.muted,
          ]) {
            expect(_contrast(text, fill), greaterThan(4.5));
          }
        }
      });

      test('onHit on the hit key colour (4.5:1)', () {
        expect(_contrast(palette.onHit, palette.hit), greaterThan(4.5));
      });

      test('onAccent on the accent (4.5:1)', () {
        expect(_contrast(palette.onAccent, palette.accent), greaterThan(4.5));
      });

      test('onPiece on every piece that may carry text (4.5:1)', () {
        for (final fill in [palette.tomato, palette.sunflower, palette.mint]) {
          expect(_contrast(palette.onPiece, fill), greaterThan(4.5));
        }
      });

      test('outline and focus ring stand out from background and surface '
          '(3:1 for UI)', () {
        for (final line in [palette.outline, palette.focusRing]) {
          expect(_contrast(line, palette.background), greaterThan(3));
          expect(_contrast(line, palette.surface), greaterThan(3));
        }
      });

      test('the outline also stands out from the muted missed key (3:1)', () {
        expect(_contrast(palette.outline, palette.muted), greaterThan(3));
      });

      test('the accent is a visible control fill on the background (3:1)', () {
        expect(_contrast(palette.accent, palette.background), greaterThan(3));
      });

      test('the monster\'s face (onPiece) reads on its lilac head (3:1)', () {
        expect(_contrast(palette.onPiece, palette.lilac), greaterThan(3));
      });

      test(
        'the monster\'s pupils (onPiece) read on the whites of its eyes',
        () {
          expect(_contrast(palette.onPiece, palette.shine), greaterThan(4.5));
        },
      );

      test('the cobalt piece (gallows beam) stands out on the background', () {
        expect(_contrast(palette.cobalt, palette.background), greaterThan(3));
      });

      test('errors are readable (4.5:1)', () {
        expect(_contrast(palette.error, palette.background), greaterThan(4.5));
        expect(_contrast(palette.error, palette.surface), greaterThan(4.5));
        expect(_contrast(palette.onError, palette.error), greaterThan(4.5));
      });
    });
  }

  test('pieces keep the same colours in both themes, the lilac brightens', () {
    expect(AppPalette.dark.tomato, AppPalette.light.tomato);
    expect(AppPalette.dark.sunflower, AppPalette.light.sunflower);
    expect(AppPalette.dark.mint, AppPalette.light.mint);
    expect(
      AppPalette.dark.lilac.computeLuminance(),
      greaterThan(AppPalette.light.lilac.computeLuminance()),
    );
    expect(
      AppPalette.dark.cobalt.computeLuminance(),
      greaterThan(AppPalette.light.cobalt.computeLuminance()),
    );
  });
}
