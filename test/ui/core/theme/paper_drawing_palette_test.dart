import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/paper_drawing_palette.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('the paper drawing colours come from the mockup', () {
    expect(PaperDrawingPalette.light.wood, const Color(0xFF2F8F7A));
    expect(PaperDrawingPalette.light.rope, const Color(0xFFE2A22E));
    expect(PaperDrawingPalette.light.body, const Color(0xFFE8553E));
    expect(PaperDrawingPalette.dark.wood, const Color(0xFF5CC7AE));
    expect(PaperDrawingPalette.dark.body, const Color(0xFFFF8A73));
  });

  test(
    'the child\'s face, hair, cheeks and ink are the same in both themes',
    () {
      expect(PaperDrawingPalette.face, const Color(0xFFFFD7B8));
      expect(PaperDrawingPalette.hair, const Color(0xFF6B3E2E));
      expect(PaperDrawingPalette.cheek, const Color(0xFFF59A8B));
      expect(PaperDrawingPalette.ink, const Color(0xFF233130));
      expect(PaperDrawingPalette.highlight, const Color(0xFFFFFFFF));
    },
  );

  test('copyWith changes one colour and keeps the rest', () {
    const red = Color(0xFFFF0000);
    final changed = PaperDrawingPalette.light.copyWith(rope: red);

    expect(changed.rope, red);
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
