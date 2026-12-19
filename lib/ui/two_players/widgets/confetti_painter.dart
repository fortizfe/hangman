import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../core/theme/motion_tokens.dart';

/// Confetti in the piece colours that falls from the top and settles scattered over the
/// area as [progress] goes from 0 to 1.
class ConfettiPainter extends CustomPainter {
  ConfettiPainter({required this.progress, required this.colors});

  static const int _pieces = 40;

  final double progress;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final random = math.Random(7);
    for (var i = 0; i < _pieces; i++) {
      final x = random.nextDouble() * size.width;
      final restY = random.nextDouble() * size.height;
      final delay = random.nextDouble() * 0.4;
      final t = MotionTokens.celebrationCurve.transform(
        ((progress - delay) / (1 - delay)).clamp(0.0, 1.0),
      );
      final y = -20 + (restY + 20) * t;
      final paint = Paint()..color = colors[i % colors.length];
      canvas
        ..save()
        ..translate(x, y)
        ..rotate(random.nextDouble() * math.pi * t)
        ..drawRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(-5, -3, 10, 6),
            const Radius.circular(2),
          ),
          paint,
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.colors != colors;
}
