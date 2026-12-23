import 'dart:ui' show PointMode;

import 'package:material_ui/material_ui.dart';

/// The printed dots of an old comic behind the Cómic screens.
class HalftonePainter extends CustomPainter {
  const HalftonePainter(this.colour);

  static const double _spacing = 14;
  static const double _radius = 1.6;

  final Color colour;

  @override
  void paint(Canvas canvas, Size size) {
    // One call for them all: this repaints with every animation on screen.
    canvas.drawPoints(
      PointMode.points,
      [
        for (var y = _spacing / 2; y < size.height; y += _spacing)
          for (var x = _spacing / 2; x < size.width; x += _spacing)
            Offset(x, y),
      ],
      Paint()
        ..color = colour
        ..strokeWidth = _radius * 2
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(HalftonePainter oldDelegate) =>
      oldDelegate.colour != colour;
}
