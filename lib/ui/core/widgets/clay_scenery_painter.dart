import 'package:material_ui/material_ui.dart';

import '../theme/clay_drawing_palette.dart';

/// The still scenery of «Plastilina»: a wave of clay at the top and another at
/// the bottom with a thread along it, and four balls. Geometry from
/// `.hu/006-temas-nuevos/disenos/plastilina/fondo-claro.svg`; the waves stretch
/// to the screen, the balls keep their size and spread over it.
class ClaySceneryPainter extends CustomPainter {
  const ClaySceneryPainter(this.palette);

  final ClayDrawingPalette palette;

  static const Size _mockup = Size(390, 844);

  /// Centre and radius on the mockup, in the order of the palette's balls.
  static const List<(Offset, double)> _balls = [
    (Offset(30, 470), 13),
    (Offset(366, 300), 10),
    (Offset(22, 300), 8),
    (Offset(372, 505), 15),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / _mockup.width;
    final sy = size.height / _mockup.height;
    final stretch = Matrix4.diagonal3Values(sx, sy, 1).storage;
    Paint fill(Color color) => Paint()..color = color;

    final top = Path()
      ..moveTo(-20, 90)
      ..quadraticBezierTo(60, 20, 150, 60)
      ..quadraticBezierTo(240, 100, 330, 40)
      ..quadraticBezierTo(420, -20, 420, 90)
      ..lineTo(420, -20)
      ..lineTo(-20, -20)
      ..close();
    final bottom = Path()
      ..moveTo(-20, 620)
      ..quadraticBezierTo(70, 540, 190, 590)
      ..quadraticBezierTo(310, 640, 420, 560)
      ..lineTo(420, 860)
      ..lineTo(-20, 860)
      ..close();
    final thread = Path()
      ..moveTo(-10, 622)
      ..quadraticBezierTo(70, 546, 190, 595)
      ..quadraticBezierTo(310, 644, 410, 566);

    canvas
      ..save()
      ..clipRect(Offset.zero & size)
      ..drawPath(top.transform(stretch), fill(palette.wave))
      ..drawPath(bottom.transform(stretch), fill(palette.wave))
      ..drawPath(
        thread.transform(stretch),
        Paint()
          ..color = palette.waveLine
          ..style = PaintingStyle.stroke
          ..strokeWidth = 5
          ..strokeCap = StrokeCap.round,
      );
    for (final (i, (at, r)) in _balls.indexed) {
      final centre = Offset(at.dx * sx, at.dy * sy);
      canvas
        ..drawCircle(centre + const Offset(1, 3), r, fill(palette.ballShade))
        ..drawCircle(centre, r, fill(palette.balls[i]))
        ..drawOval(
          Rect.fromCenter(
            center: centre + Offset(-r * 0.35, -r * 0.4),
            width: r * 0.56,
            height: r * 0.36,
          ),
          fill(palette.ballShine),
        );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(ClaySceneryPainter oldDelegate) =>
      oldDelegate.palette != palette;
}
