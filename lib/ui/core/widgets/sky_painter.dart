import 'package:material_ui/material_ui.dart';

/// The still clouds of the Cristal sky: three of them, hanging from the top
/// and spread across whatever width there is.
class SkyPainter extends CustomPainter {
  const SkyPainter(this.cloud);

  final Color cloud;

  /// Left edge as a fraction of the width, top and scale, as in the mockup.
  static const _clouds = [
    (-30 / 393, 120.0, 1.1),
    (250 / 393, 70.0, 0.8),
    (290 / 393, 300.0, 0.6),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    // One path per cloud: its shapes merge instead of adding up their alpha.
    final shape = Path()
      ..addOval(Rect.fromCircle(center: const Offset(40, 40), radius: 28))
      ..addOval(Rect.fromCircle(center: const Offset(76, 30), radius: 36))
      ..addOval(Rect.fromCircle(center: const Offset(112, 44), radius: 24))
      ..addRRect(RRect.fromLTRBR(20, 40, 132, 68, const Radius.circular(14)));
    // The first cloud starts off screen; unclipped it would show over the
    // previous screen while this one slides in.
    canvas.clipRect(Offset.zero & size);
    final paint = Paint()..color = cloud;
    for (final (x, y, scale) in _clouds) {
      canvas
        ..save()
        ..translate(x * size.width, y)
        ..scale(scale)
        ..drawPath(shape, paint)
        ..restore();
    }
  }

  @override
  bool shouldRepaint(SkyPainter oldDelegate) => oldDelegate.cloud != cloud;
}
