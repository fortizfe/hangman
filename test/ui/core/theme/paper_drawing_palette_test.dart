import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/paper_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('the paper drawing colours come from the mockup', () {
    expect(PaperDrawingPalette.light.wood, const Color(0xFF2F8F7A));
    expect(PaperDrawingPalette.light.scarf, const Color(0xFFF4B63F));
    expect(PaperDrawingPalette.light.body, const Color(0xFFE8553E));
    expect(PaperDrawingPalette.dark.wood, const Color(0xFF5CC7AE));
    expect(PaperDrawingPalette.dark.body, const Color(0xFFFF8A73));
  });

  test('the sparks in the eyes are white in both themes', () {
    expect(PaperDrawingPalette.light.highlight, const Color(0xFFFFFFFF));
    expect(PaperDrawingPalette.dark.highlight, const Color(0xFFFFFFFF));
  });

  test('the child keeps their face and hair in both themes', () {
    expect(PaperDrawingPalette.dark.face, PaperDrawingPalette.light.face);
    expect(PaperDrawingPalette.dark.hair, PaperDrawingPalette.light.hair);
    expect(PaperDrawingPalette.dark.ink, PaperDrawingPalette.light.ink);
  });

  test('copyWith changes one colour and keeps the rest', () {
    const red = Color(0xFFFF0000);
    final changed = PaperDrawingPalette.light.copyWith(scarf: red);

    expect(changed.scarf, red);
    expect(changed.body, PaperDrawingPalette.light.body);
  });

  test('lerp goes from one palette to the other', () {
    const light = PaperDrawingPalette.light;
    const dark = PaperDrawingPalette.dark;

    expect(light.lerp(dark, 0).wood, light.wood);
    expect(light.lerp(dark, 1).wood, dark.wood);
    expect(light.lerp(null, .5), light);
  });
}
