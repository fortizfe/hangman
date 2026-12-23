import 'package:material_ui/material_ui.dart';

import '../theme/reef_drawing_palette.dart';

/// The still scenery of «Arrecife»: water that deepens downwards, three shafts
/// of light, weeds, three fish, bubbles and, in the dark, points of light.
/// Geometry from `.hu/006-temas-nuevos/disenos/arrecife/fondo-*.svg`; water,
/// light and weeds stretch to the screen, everything else keeps its size and
/// spreads over it.
class ReefSceneryPainter extends CustomPainter {
  const ReefSceneryPainter(this.palette);

  final ReefDrawingPalette palette;

  static const Size _mockup = Size(390, 844);

  /// Each shaft by the x of its corners: top left, top right, bottom right and
  /// bottom left.
  static const List<(double, double, double, double)> _rays = [
    (120, 170, 60, -90),
    (230, 266, 156, 20),
    (350, 420, 310, 140),
  ];

  /// Each weed: the x of its foot and the control points of its two curves.
  static const List<(double, List<double>)> _weeds = [
    (8, [-14, 700, 34, 650, 8, 560, 42, 640, 2, 710, 28, 850]),
    (34, [12, 780, 60, 730, 34, 640, 68, 720, 28, 790, 54, 850]),
    (352, [330, 730, 378, 680, 352, 590, 386, 670, 346, 740, 372, 850]),
    (374, [352, 660, 400, 610, 374, 520, 408, 600, 368, 670, 394, 850]),
  ];

  /// Where each fish swims, its size (negative faces left) and which colour.
  static const List<(Offset, double, bool)> _fish = [
    (Offset(42, 330), 1, false),
    (Offset(352, 262), -0.8, true),
    (Offset(330, 292), -0.55, true),
  ];

  static const List<(Offset, double)> _bubbles = [
    (Offset(30, 420), 7),
    (Offset(44, 396), 4),
    (Offset(362, 430), 9),
    (Offset(348, 404), 5),
    (Offset(24, 250), 5),
  ];

  static const List<Offset> _glimmers = [
    Offset(18, 520),
    Offset(66, 280),
    Offset(372, 360),
    Offset(318, 240),
    Offset(20, 150),
    Offset(376, 190),
    Offset(56, 470),
    Offset(340, 480),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / _mockup.width;
    final sy = size.height / _mockup.height;
    Offset spread(Offset at) => Offset(at.dx * sx, at.dy * sy);
    final area = Offset.zero & size;
    Paint fill(Color color) => Paint()..color = color;

    canvas
      ..save()
      ..clipRect(area)
      ..drawRect(
        area,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [palette.depth.withValues(alpha: 0), palette.depth],
          ).createShader(area),
      );
    for (final (topLeft, topRight, bottomRight, bottomLeft) in _rays) {
      canvas.drawPath(
        Path()..addPolygon([
          spread(Offset(topLeft, -10)),
          spread(Offset(topRight, -10)),
          spread(Offset(bottomRight, 860)),
          spread(Offset(bottomLeft, 860)),
        ], true),
        fill(palette.ray),
      );
    }
    final stretch = Matrix4.diagonal3Values(sx, sy, 1).storage;
    for (final (foot, c) in _weeds) {
      final weed = Path()
        ..moveTo(foot, 850)
        ..cubicTo(c[0], c[1], c[2], c[3], c[4], c[5])
        ..cubicTo(c[6], c[7], c[8], c[9], c[10], c[11])
        ..close();
      canvas.drawPath(weed.transform(stretch), fill(palette.weed));
    }
    for (final (at, scale, alt) in _fish) {
      final centre = spread(at);
      final body = Path()
        ..moveTo(-16, 0)
        ..quadraticBezierTo(0, -13, 16, 0)
        ..quadraticBezierTo(0, 13, -16, 0)
        ..close()
        ..moveTo(-12, 0)
        ..lineTo(-26, -9)
        ..lineTo(-22, 0)
        ..lineTo(-26, 9)
        ..close();
      canvas
        ..save()
        ..translate(centre.dx, centre.dy)
        ..scale(scale, scale.abs())
        ..drawPath(body, fill(alt ? palette.fishAlt : palette.fish))
        ..drawCircle(const Offset(8, -2), 1.8, fill(ReefDrawingPalette.face))
        ..restore();
    }
    final ring = Paint()
      ..color = palette.bubble
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    for (final (at, radius) in _bubbles) {
      canvas.drawCircle(spread(at), radius, ring);
    }
    if (palette.glimmer.a > 0) {
      for (final at in _glimmers) {
        canvas.drawCircle(spread(at), 2.2, fill(palette.glimmer));
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(ReefSceneryPainter oldDelegate) =>
      oldDelegate.palette != palette;
}
