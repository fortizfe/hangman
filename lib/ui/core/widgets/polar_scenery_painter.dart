import 'package:material_ui/material_ui.dart';

import '../theme/polar_drawing_palette.dart';

/// The still scenery of «Polo Norte»: a snowy hill, snowflakes and, at night,
/// two bands of northern lights. Geometry from
/// `.hu/007-temas-de-aventura/disenos/polo-norte/maqueta.html`; the hill and
/// the lights stretch to the screen, the flakes keep their size and spread
/// over it. All opaque, so that text on them keeps its contrast.
class PolarSceneryPainter extends CustomPainter {
  const PolarSceneryPainter(this.palette);

  final PolarDrawingPalette palette;

  static const Size _mockup = Size(390, 760);
  static const int flakes = 34;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / _mockup.width;
    final sy = size.height / _mockup.height;
    final stretch = Matrix4.diagonal3Values(sx, sy, 1).storage;
    Paint fill(Color color) => Paint()..color = color;

    canvas
      ..save()
      ..clipRect(Offset.zero & size);
    if (palette.aurora.a > 0) {
      for (final (top, color) in [
        (90.0, palette.aurora),
        (130.0, palette.auroraAlt),
      ]) {
        final band = Path()
          ..moveTo(-20, top)
          ..cubicTo(80, top - 70, 180, top + 40, 410, top - 60);
        canvas.drawPath(
          band.transform(stretch),
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 26,
        );
      }
    }
    final hill = Path()
      ..moveTo(0, 470)
      ..quadraticBezierTo(100, 410, 200, 466)
      ..quadraticBezierTo(300, 522, 390, 450)
      ..lineTo(390, 760)
      ..lineTo(0, 760)
      ..close();
    canvas.drawPath(hill.transform(stretch), fill(palette.hill));
    for (var i = 0; i < flakes; i++) {
      canvas.drawCircle(
        Offset((i * 97 % _mockup.width) * sx, (i * 173 % _mockup.height) * sy),
        2.0 + i % 3,
        fill(palette.flake),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(PolarSceneryPainter oldDelegate) =>
      oldDelegate.palette != palette;
}
