import 'package:material_ui/material_ui.dart';

import 'polar_drawing_palette.dart';

/// The snow along the top of a Polo Norte piece: a band cut to its [shape],
/// with a blue edge under it. The piece's outline is painted over it.
class SnowCapPainter extends CustomPainter {
  const SnowCapPainter(this.shape);

  final OutlinedBorder shape;

  /// Past this text size the tilde of an Ñ reaches the snow of a 48 px key.
  static const double maxTextScale = 1.15;

  /// How far down the snow goes, outline included.
  static const double depth = 6;

  /// Width of the edge under it.
  static const double edge = 1.5;

  @override
  void paint(Canvas canvas, Size size) {
    Paint fill(Color color) => Paint()..color = color;
    canvas
      ..save()
      ..clipPath(shape.getOuterPath(Offset.zero & size))
      ..drawRect(
        Rect.fromLTWH(0, 0, size.width, depth + edge),
        fill(PolarDrawingPalette.frost),
      )
      ..drawRect(
        Rect.fromLTWH(0, 0, size.width, depth),
        fill(PolarDrawingPalette.snow),
      )
      ..restore();
  }

  @override
  bool shouldRepaint(SnowCapPainter oldDelegate) => oldDelegate.shape != shape;
}
