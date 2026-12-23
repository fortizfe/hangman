import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/reef_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  for (final (name, palette, reef) in [
    ('light', AppPalette.reefLight, ReefDrawingPalette.light),
    ('dark', AppPalette.reefDark, ReefDrawingPalette.dark),
  ]) {
    final waters = [
      palette.background,
      reef.depth,
      reef.weed,
      for (final water in [palette.background, reef.depth, reef.weed])
        Color.alphaBlend(reef.ray, water),
    ];

    test('$name: text reads over the water and everything in it', () {
      final backdrops = [
        ...waters,
        reef.fish,
        reef.fishAlt,
        reef.bubble,
        if (reef.glimmer.a > 0) reef.glimmer,
      ];
      for (final text in [palette.ink, palette.inkSoft, palette.error]) {
        for (final backdrop in backdrops) {
          expect(
            contrastRatio(text, backdrop),
            greaterThan(4.5),
            reason: '$text on $backdrop',
          );
        }
      }
    });

    // The edge outlines each piece in the lagoon; in the deep its fill stands
    // out.
    test('$name: the drawing stands out from the water (3:1)', () {
      for (final piece in [reef.coral, reef.sand, reef.suit, reef.brass]) {
        final colour = name == 'light' ? piece.edge : piece.fill;
        for (final water in waters) {
          expect(
            contrastRatio(colour, water),
            greaterThan(3),
            reason: '$colour on $water',
          );
        }
      }
    });
  }
}
