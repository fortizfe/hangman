import 'package:material_ui/material_ui.dart';

import '../theme/circus_drawing_palette.dart';

/// The «Circo» tent: a striped awning across the top of the screen and a row of
/// bulbs at its foot, both still. [safeArea] are the screen's insets: the
/// awning hangs below the top one and the bulbs stay above the bottom one.
class CircusSceneryPainter extends CustomPainter {
  const CircusSceneryPainter(this.palette, this.safeArea);

  /// How far the awning hangs below the safe area.
  static const double drop = 34;

  static const double _stripe = 39;
  static const double _scallop = 16;
  static const double _bulb = 5;
  static const double _bulbSpacing = 30;
  static const double _bulbRise = 12;

  final CircusDrawingPalette palette;
  final EdgeInsets safeArea;

  @override
  void paint(Canvas canvas, Size size) {
    final count = (size.width / _stripe).round().clamp(1, 1000);
    final width = size.width / count;
    final hem = safeArea.top + drop - _scallop;
    for (var i = 0; i < count; i++) {
      final left = width * i;
      canvas.drawPath(
        Path()
          ..moveTo(left, 0)
          ..lineTo(left + width, 0)
          ..lineTo(left + width, hem)
          ..arcToPoint(
            Offset(left, hem),
            radius: Radius.elliptical(width / 2, _scallop),
          )
          ..close(),
        Paint()..color = i.isEven ? palette.awning : palette.awningAlt,
      );
    }
    final fill = Paint()..color = palette.bulb;
    final rim = Paint()
      ..color = palette.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    final y = size.height - safeArea.bottom - _bulbRise;
    final bulbs = (size.width / _bulbSpacing).round();
    for (var i = 0; i < bulbs; i++) {
      final x = size.width / bulbs * (i + 0.5);
      canvas
        ..drawCircle(Offset(x, y), _bulb, fill)
        ..drawCircle(Offset(x, y), _bulb, rim);
    }
  }

  @override
  bool shouldRepaint(CircusSceneryPainter oldDelegate) =>
      oldDelegate.palette != palette || oldDelegate.safeArea != safeArea;
}
