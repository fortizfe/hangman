import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// The still scenery of «Selva»: six huge leaves around the screen. They keep
/// their size and spread over it. Geometry from
/// `.hu/007-temas-de-aventura/disenos/selva/maqueta.html`; opaque, so that two
/// overlapping never darken what sits on them.
class JungleSceneryPainter extends CustomPainter {
  const JungleSceneryPainter(this.colour);

  final Color colour;

  static const Size _mockup = Size(390, 760);
  static const double _scale = 1.25;

  /// Where each leaf grows from, and its turn in degrees.
  static const List<(Offset, double)> _leaves = [
    (Offset(-20, 70), 20),
    (Offset(400, 60), 150),
    (Offset(-10, 470), -25),
    (Offset(398, 430), 200),
    (Offset(30, 770), -70),
    (Offset(360, 760), 250),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final leaf = Path()
      ..cubicTo(45, -42, 110, -28, 130, 18)
      ..cubicTo(82, 48, 26, 40, 0, 0)
      ..close();
    final paint = Paint()..color = colour;
    canvas
      ..save()
      ..clipRect(Offset.zero & size);
    for (final (at, degrees) in _leaves) {
      final place =
          Matrix4.translationValues(
              at.dx * size.width / _mockup.width,
              at.dy * size.height / _mockup.height,
              0,
            )
            ..rotateZ(degrees * math.pi / 180)
            ..multiply(Matrix4.diagonal3Values(_scale, _scale, 1));
      canvas.drawPath(leaf.transform(place.storage), paint);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(JungleSceneryPainter oldDelegate) =>
      oldDelegate.colour != colour;
}
