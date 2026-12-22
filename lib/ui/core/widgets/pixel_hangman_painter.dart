import 'package:material_ui/material_ui.dart';

import '../theme/pixel_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// A rectangle of the drawing: left, top, width, height and colour.
typedef _Block = (double, double, double, double, Color);

/// Paints the «Píxel» hangman up to [stage] (0 = empty, [stages] = complete):
/// a robot and a gallows made of square blocks. Geometry from
/// `.hu/006-temas-nuevos/disenos/pixel/dibujo-claro.svg`.
class PixelHangmanPainter extends StagedHangmanPainter {
  PixelHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    super.newPieceDrop,
  });

  /// How far above its place a new piece starts hopping down: four of the
  /// drawing's pixels.
  static const double hopDistance = 20;

  final PixelDrawingPalette palette;
  final HangmanMood mood;

  @override
  List<VoidCallback> pieces(Canvas canvas) => [
    for (final piece in _blocks())
      () {
        for (final (x, y, width, height, color) in piece) {
          canvas.drawRect(
            Rect.fromLTWH(x, y, width, height),
            // Without smoothing: no seams between blocks when scaled.
            Paint()
              ..color = color
              ..isAntiAlias = false,
          );
        }
      },
  ];

  List<List<_Block>> _blocks() {
    const grass = PixelDrawingPalette.grass;
    const soil = PixelDrawingPalette.soil;
    const face = PixelDrawingPalette.face;
    const chestDark = PixelDrawingPalette.chestDark;
    final metal = palette.metal;
    final metalDark = palette.metalDark;

    // One block of wood, lit on top and shaded below.
    List<_Block> wood(double x, double y, double height) => [
      (x, y, 20, height, palette.wood),
      (x, y, 20, 5, palette.woodLight),
      (x, y + height - 5, 20, 5, palette.woodDark),
    ];
    final eyes = mood == HangmanMood.sleepy
        // Asleep: two shut eyes. Never scared.
        ? const [(120.0, 85.0, 10.0, 5.0, face), (145.0, 85.0, 10.0, 5.0, face)]
        : const [
            (120.0, 75.0, 10.0, 15.0, face),
            (145.0, 75.0, 10.0, 15.0, face),
          ];

    return [
      // 1. Base: grass over earth.
      [
        (15, 210, 145, 10, grass),
        (15, 210, 145, 5, PixelDrawingPalette.grassLight),
        (15, 215, 145, 5, PixelDrawingPalette.grassDark),
        (15, 220, 145, 10, soil),
        for (var x = 30.0; x <= 135; x += 35)
          (x, 220, 5, 5, PixelDrawingPalette.soilDark),
        for (var x = 45.0; x <= 150; x += 35)
          (x, 225, 5, 5, PixelDrawingPalette.soilDark),
      ],
      // 2. Post.
      [for (var y = 30.0; y <= 190; y += 20) ...wood(40, y, 20)],
      // 3. Beam.
      [for (var x = 40.0; x <= 140; x += 20) ...wood(x, 15, 15)],
      // 4. Brace.
      [
        for (var i = 0; i < 7; i++)
          (60.0 + 5 * i, 65.0 - 5 * i, 10, 10, palette.brace),
      ],
      // 5. Chain.
      [
        (132.5, 30, 10, 5, palette.chain),
        (135, 35, 5, 5, palette.chain),
        (132.5, 40, 10, 5, palette.chain),
        (135, 45, 5, 5, palette.chain),
      ],
      // 6. Head, antenna and screen.
      [
        (135, 50, 10, 10, palette.chest),
        (110, 60, 55, 45, metal),
        (110, 60, 55, 5, palette.metalLight),
        (110, 100, 55, 5, metalDark),
        (105, 75, 5, 15, metalDark),
        (165, 75, 5, 15, metalDark),
        (115, 70, 45, 30, PixelDrawingPalette.screen),
      ],
      // 7. Face.
      [...eyes, (130, 90, 15, 5, face)],
      // 8. Body and its panel.
      [
        (115, 105, 45, 55, palette.chest),
        (115, 105, 45, 5, PixelDrawingPalette.chestLight),
        (115, 155, 45, 5, chestDark),
        (125, 120, 25, 20, face),
        (135, 125, 5, 10, chestDark),
      ],
      // 9-10. Arms and hands.
      [
        (100, 115, 15, 10, metal),
        (95, 125, 10, 20, metal),
        (90, 145, 15, 10, metalDark),
      ],
      [
        (160, 115, 15, 10, metal),
        (170, 125, 10, 20, metal),
        (170, 145, 15, 10, metalDark),
      ],
      // 11-12. Legs and feet.
      [(120, 160, 10, 30, metal), (110, 190, 20, 10, metalDark)],
      [(145, 160, 10, 30, metal), (145, 190, 20, 10, metalDark)],
    ];
  }

  @override
  bool shouldRepaint(covariant PixelHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood;
}
