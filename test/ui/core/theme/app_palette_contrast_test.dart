import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:hangman/ui/core/theme/glass_drawing_palette.dart';
import 'package:hangman/ui/core/theme/pixel_drawing_palette.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';

import '../../../helpers/contrast.dart';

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

  test('translucent surfaces composite to an opaque dialog fill', () {
    for (final palette in [AppPalette.glassLight, AppPalette.glassDark]) {
      expect(palette.surface.a, lessThan(1));
      expect(palette.solidSurface.a, 1);
      expect(
        palette.solidSurface,
        Color.alphaBlend(palette.surface, palette.background),
      );
    }
    expect(AppPalette.light.solidSurface, AppPalette.light.surface);
    expect(AppPalette.paperDark.solidSurface, AppPalette.paperDark.surface);
  });

  // Glass pieces are translucent: each pair is measured as painted, over the
  // plain sky and over a cloud.
  for (final (name, palette, cloud) in [
    ('light', AppPalette.light, null),
    ('dark', AppPalette.dark, null),
    ('paper light', AppPalette.paperLight, null),
    ('paper dark', AppPalette.paperDark, null),
    ('glass light', AppPalette.glassLight, GlassDrawingPalette.light.cloud),
    ('glass dark', AppPalette.glassDark, GlassDrawingPalette.dark.cloud),
    ('constellation light', AppPalette.constellationLight, null),
    ('constellation dark', AppPalette.constellationDark, null),
    ('chalk light', AppPalette.chalkLight, null),
    ('chalk dark', AppPalette.chalkDark, null),
    ('pixel light', AppPalette.pixelLight, PixelDrawingPalette.light.hill),
    ('pixel dark', AppPalette.pixelDark, PixelDrawingPalette.dark.hill),
    ('clay light', AppPalette.clayLight, ClayDrawingPalette.light.wave),
    ('clay dark', AppPalette.clayDark, ClayDrawingPalette.dark.wave),
    ('reef light', AppPalette.reefLight, ReefDrawingPalette.light.weed),
    ('reef dark', AppPalette.reefDark, ReefDrawingPalette.dark.weed),
  ]) {
    final backdrops = [
      palette.background,
      if (cloud != null) Color.alphaBlend(cloud, palette.background),
    ];

    /// [colour] as it looks over each backdrop.
    List<Color> over(Color colour) => [
      for (final backdrop in backdrops) Color.alphaBlend(colour, backdrop),
    ];

    final surfaces = over(palette.surface);
    final muted = over(palette.muted);

    void expectContrast(Color color, List<Color> fills, double ratio) {
      for (final fill in fills) {
        expect(contrastRatio(color, fill), greaterThan(ratio), reason: '$fill');
      }
    }

    group('$name palette meets WCAG AA', () {
      test('ink and inkSoft on background, surface and muted (4.5:1)', () {
        for (final text in [palette.ink, palette.inkSoft]) {
          expectContrast(text, [...backdrops, ...surfaces, ...muted], 4.5);
        }
      });

      test('onHit on the hit key colour (4.5:1)', () {
        expectContrast(palette.onHit, [palette.hit], 4.5);
      });

      test('onAccent on the accent (4.5:1)', () {
        expectContrast(palette.onAccent, [palette.accent], 4.5);
      });

      test('onPiece on every piece that may carry text (4.5:1)', () {
        expectContrast(palette.onPiece, [
          palette.tomato,
          palette.sunflower,
          palette.mint,
        ], 4.5);
      });

      test('outline and focus ring stand out from background and surface '
          '(3:1 for UI)', () {
        for (final line in [palette.outline, palette.focusRing]) {
          expectContrast(line, [...backdrops, ...surfaces], 3);
        }
      });

      test('the outline also stands out from the muted missed key (3:1)', () {
        expectContrast(palette.outline, muted, 3);
      });

      test('the accent is a visible control fill on the background (3:1)', () {
        expectContrast(palette.accent, backdrops, 3);
      });

      test('the monster\'s face (onPiece) reads on its lilac head (3:1)', () {
        expectContrast(palette.onPiece, [palette.lilac], 3);
      });

      test(
        'the monster\'s pupils (onPiece) read on the whites of its eyes',
        () {
          expectContrast(palette.onPiece, [palette.shine], 4.5);
        },
      );

      test('the cobalt piece (gallows beam) stands out on the background', () {
        expectContrast(palette.cobalt, backdrops, 3);
      });

      test('errors are readable (4.5:1)', () {
        expectContrast(palette.error, [...backdrops, ...surfaces], 4.5);
        expectContrast(palette.onError, [palette.error], 4.5);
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
