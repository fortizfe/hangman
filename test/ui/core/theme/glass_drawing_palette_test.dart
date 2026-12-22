import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/glass_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

double _contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final lighter = la > lb ? la : lb;
  final darker = la > lb ? lb : la;
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  test('rope and body colours come from the mockup, the rope darkened', () {
    expect(GlassDrawingPalette.light.rope, const Color(0xFFE0503F));
    expect(GlassDrawingPalette.light.body, const Color(0xFF0A62E8));
    expect(GlassDrawingPalette.dark.rope, const Color(0xFFFF8F82));
    expect(GlassDrawingPalette.dark.body, const Color(0xFF7DB2FF));
  });

  for (final (name, palette, sky) in [
    ('light', GlassDrawingPalette.light, const Color(0xFFE6F0FF)),
    ('dark', GlassDrawingPalette.dark, const Color(0xFF0B1424)),
  ]) {
    test('$name: the drawing stands out from sky and cloud (3:1)', () {
      final cloud = Color.alphaBlend(palette.cloud, sky);
      for (final backdrop in [sky, cloud]) {
        for (final colour in [palette.line, palette.rope, palette.body]) {
          expect(_contrast(colour, backdrop), greaterThan(3));
        }
      }
      expect(
        _contrast(GlassDrawingPalette.ink, palette.face),
        greaterThan(4.5),
      );
    });
  }

  test('copyWith changes one colour and keeps the rest', () {
    const red = Color(0xFFFF0000);
    final changed = GlassDrawingPalette.light.copyWith(rope: red);

    expect(changed.rope, red);
    expect(changed.body, GlassDrawingPalette.light.body);
  });

  test('lerp goes from one palette to the other', () {
    const light = GlassDrawingPalette.light;
    const dark = GlassDrawingPalette.dark;

    expect(light.lerp(dark, 0).line, light.line);
    expect(light.lerp(dark, 1).line, dark.line);
    expect(light.lerp(null, .5), light);
  });
}
