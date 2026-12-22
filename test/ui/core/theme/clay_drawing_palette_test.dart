import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/clay_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/contrast.dart';

void main() {
  const drawing = [
    ClayDrawingPalette.green,
    ClayDrawingPalette.yellow,
    ClayDrawingPalette.blue,
    ClayDrawingPalette.red,
    ClayDrawingPalette.purple,
    ClayDrawingPalette.orange,
  ];

  for (final (name, palette, scenery) in [
    ('light', AppPalette.clayLight, ClayDrawingPalette.light),
    ('dark', AppPalette.clayDark, ClayDrawingPalette.dark),
  ]) {
    final sky = palette.background;

    test('$name: text reads over the waves and the balls', () {
      final wave = Color.alphaBlend(scenery.wave, sky);
      final backdrops = [
        wave,
        for (final ground in [sky, wave]) ...[
          Color.alphaBlend(scenery.waveLine, ground),
          Color.alphaBlend(scenery.ballShade, ground),
        ],
        for (final ball in scenery.balls) ...[
          ball,
          Color.alphaBlend(scenery.ballShine, ball),
        ],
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

    // The edge outlines each roll on pink; on cocoa its fill stands out.
    test('$name: the drawing stands out from the sky and the waves (3:1)', () {
      for (final clay in drawing) {
        final colour = name == 'light' ? clay.edge : clay.fill;
        for (final backdrop in [sky, scenery.wave]) {
          expect(
            contrastRatio(colour, backdrop),
            greaterThan(3),
            reason: '$colour on $backdrop',
          );
        }
      }
    });
  }

  test('a glossy foot keeps the text of keys and buttons readable', () {
    for (final p in [AppPalette.clayLight, AppPalette.clayDark]) {
      for (final (text, fill) in [
        (p.ink, p.surface),
        (p.ink, p.muted),
        (p.onHit, p.hit),
        (p.onPiece, p.sunflower),
      ]) {
        expect(
          contrastRatio(text, Color.alphaBlend(const Color(0x1F000000), fill)),
          greaterThan(4.5),
          reason: '$text on $fill',
        );
      }
    }
  });
}
