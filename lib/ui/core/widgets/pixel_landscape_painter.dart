import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/pixel_drawing_palette.dart';

/// The still scenery of «Píxel»: hills made of columns and, by day, a sun and
/// a cloud or, by night, a moon and stars. Geometry from
/// `.hu/006-temas-nuevos/disenos/pixel/fondo-{claro,oscuro}.svg`; pieces keep
/// their size and spread over the screen.
class PixelLandscapePainter extends CustomPainter {
  const PixelLandscapePainter(this.palette);

  final PixelDrawingPalette palette;

  static const double _column = 10;

  /// Where the lowest columns start, as a fraction of the height.
  static const double _ground = 0.66;

  /// How far each column of the mockup climbs above the lowest ones.
  static const List<double> _profile = [
    10, 10, 20, 20, 30, 30, 30, 20, 20, 10, 10, 0, 0, //
    0, 10, 10, 20, 20, 30, 40, 40, 50, 50, 50, 40, 40,
    30, 30, 20, 20, 10, 10, 10, 20, 20, 30, 30, 40, 40,
  ];

  static const Size _mockup = Size(390, 844);

  static const List<Offset> _stars = [
    Offset(15, 120), Offset(376, 125), Offset(20, 210), Offset(320, 215), //
    Offset(375, 240), Offset(60, 300), Offset(350, 330), Offset(30, 430),
    Offset(362, 450),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    Paint fill(Color color) => Paint()
      ..color = color
      ..isAntiAlias = false;

    /// Where a point of the mockup falls on this screen.
    Offset spread(Offset at) => Offset(
      at.dx / _mockup.width * size.width,
      at.dy / _mockup.height * size.height,
    );

    // One path per group, so overlapping translucent blocks do not add up.
    void group(Color color, Offset at, List<Rect> blocks) {
      if (color.a == 0) return;
      final origin = spread(at);
      final path = Path();
      for (final block in blocks) {
        path.addRect(block.shift(origin));
      }
      canvas.drawPath(path, fill(color));
    }

    canvas
      ..save()
      ..clipRect(Offset.zero & size);
    group(palette.cloud, const Offset(300, 270), const [
      Rect.fromLTWH(10, 0, 50, 70),
      Rect.fromLTWH(0, 10, 70, 50),
    ]);
    group(palette.cloud, const Offset(10, 320), const [
      Rect.fromLTWH(0, 10, 70, 20),
      Rect.fromLTWH(10, 0, 40, 10),
    ]);
    group(palette.moon, const Offset(310, 240), const [
      Rect.fromLTWH(10, 0, 30, 10),
      Rect.fromLTWH(0, 10, 25, 10),
      Rect.fromLTWH(0, 20, 20, 20),
      Rect.fromLTWH(0, 40, 25, 10),
      Rect.fromLTWH(10, 50, 30, 10),
    ]);
    for (final star in _stars) {
      group(palette.star, star, const [Rect.fromLTWH(0, 0, 5, 5)]);
    }
    for (var i = 0; i < (size.width / _column).ceil(); i++) {
      // The profile goes back and forth, so wider screens have no step.
      final j = i % (_profile.length * 2);
      final climb = _profile[math.min(j, _profile.length * 2 - 1 - j)];
      final top = (size.height * _ground - climb).floorToDouble();
      canvas.drawRect(
        Rect.fromLTRB(i * _column, top, (i + 1) * _column, size.height),
        fill(palette.hill),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(PixelLandscapePainter oldDelegate) =>
      oldDelegate.palette != palette;
}
