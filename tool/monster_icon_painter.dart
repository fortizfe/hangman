import 'dart:math' as math;

import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:material_ui/material_ui.dart';

/// The app icon: the monster's lilac head with sunflower horns, outlined and
/// sitting on its solid shadow, on a full-bleed cobalt square.
// ponytail: the head is drawn here, for the icon only. Ceiling: HU-02 draws
// the whole monster in lib/. Upgrade: reuse its head geometry here.
class MonsterIconPainter extends CustomPainter {
  const MonsterIconPainter({required this.palette, this.headScale = 0.62});

  final AppPalette palette;

  /// Head width as a share of the icon; maskable icons keep it smaller so
  /// the head stays inside the 80 % safe zone.
  final double headScale;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width;
    canvas.drawRect(Offset.zero & size, Paint()..color = palette.accent);

    final w = s * headScale;
    final h = w * 0.86;
    final center = Offset(s / 2, s * 0.56);
    final head = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: w, height: h),
      Radius.circular(w * 0.34),
    );
    final line = math.max(1.5, s * 0.03);
    final outline = Paint()
      ..color = palette.outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = line
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    Paint fill(Color color) => Paint()..color = color;

    // Horns behind the head, pointing up and out.
    for (final side in [-1.0, 1.0]) {
      final base = Offset(center.dx + side * w * 0.3, head.top + h * 0.12);
      final horn = Path()
        ..moveTo(base.dx - side * w * 0.12, base.dy)
        ..lineTo(base.dx + side * w * 0.1, head.top - h * 0.3)
        ..lineTo(base.dx + side * w * 0.14, base.dy + h * 0.04)
        ..close();
      canvas
        ..drawPath(horn, fill(palette.sunflower))
        ..drawPath(horn, outline);
    }

    canvas
      ..drawRRect(head.shift(Offset(0, s * 0.035)), fill(palette.shadow))
      ..drawRRect(head, fill(palette.lilac))
      ..drawRRect(head, outline);

    // Eyes: white with the pupils looking slightly down.
    final eyeRadius = w * 0.13;
    for (final side in [-1.0, 1.0]) {
      final eye = Offset(center.dx + side * w * 0.21, center.dy - h * 0.1);
      canvas
        ..drawCircle(eye, eyeRadius, fill(palette.surface))
        ..drawCircle(eye, eyeRadius, outline..strokeWidth = line * 0.8)
        ..drawCircle(
          eye + Offset(-side * eyeRadius * 0.15, eyeRadius * 0.2),
          eyeRadius * 0.5,
          fill(palette.outline),
        );
    }

    // Smile with one little tooth.
    final mouth = Rect.fromCenter(
      center: Offset(center.dx, center.dy + h * 0.14),
      width: w * 0.36,
      height: h * 0.24,
    );
    canvas
      ..drawRect(
        Rect.fromLTWH(
          center.dx - w * 0.05,
          mouth.center.dy + h * 0.1,
          w * 0.08,
          h * 0.08,
        ),
        fill(palette.surface),
      )
      ..drawArc(mouth, 0.25, math.pi - 0.5, false, outline..strokeWidth = line);
  }

  @override
  bool shouldRepaint(MonsterIconPainter oldDelegate) =>
      oldDelegate.palette != palette || oldDelegate.headScale != headScale;
}
