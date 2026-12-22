import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/constellation_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// Paints the «Constelación» hangman up to [stage] (0 = empty, [stages] =
/// complete): thin lines that join stars with a halo. Order: base, post, beam,
/// brace, rope, head, face, body, arms, legs. Geometry from the «Opción C ·
/// Constelación» mockup (`specs/018-tema-constelacion/plan.md`).
class ConstellationHangmanPainter extends StagedHangmanPainter {
  ConstellationHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    super.newPieceDrop,
    super.newPieceOpacity,
  });

  final ConstellationDrawingPalette palette;
  final HangmanMood mood;

  static const double _lineWidth = 2.5;

  @override
  List<VoidCallback> pieces(Canvas canvas) {
    Paint fill(Color color) => Paint()..color = color;
    Paint stroke(Color color) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = _lineWidth
      ..strokeCap = StrokeCap.round;

    void line(double x1, double y1, double x2, double y2) =>
        canvas.drawLine(Offset(x1, y1), Offset(x2, y2), stroke(palette.line));
    void star(double x, double y, [double radius = 3]) => canvas
      ..drawCircle(Offset(x, y), radius * 2.2, fill(palette.glow))
      ..drawCircle(Offset(x, y), radius, fill(palette.star));
    // A line from the body that ends in a star: a hand or a foot.
    VoidCallback limb(double x1, double y1, double x2, double y2) => () {
      line(x1, y1, x2, y2);
      star(x2, y2);
    };

    return [
      // 1. Base.
      () {
        line(26, 222, 154, 222);
        star(26, 222);
        star(154, 222);
        star(50, 222, 2.4);
      },
      // 2. Post.
      () {
        line(50, 222, 50, 28);
        star(50, 125, 2.4);
        star(50, 28);
      },
      // 3. Beam.
      () {
        line(50, 28, 138, 28);
        star(138, 28);
      },
      // 4. Brace.
      () {
        line(50, 70, 92, 28);
        star(50, 70, 2);
        star(92, 28, 2);
      },
      // 5. Dashed rope.
      () {
        for (var y = 28.0; y < 58; y += 8) {
          line(138, y, 138, math.min(y + 3, 58));
        }
        star(138, 60, 2.4);
      },
      // 6. Head: a ring between two stars.
      () {
        canvas
          ..drawCircle(const Offset(138, 84), 22, fill(palette.face))
          ..drawCircle(const Offset(138, 84), 22, stroke(palette.line));
        star(118, 76, 2);
        star(158, 76, 2);
      },
      // 7. Face.
      () => _face(canvas, fill, stroke),
      // 8. Body.
      () {
        line(138, 106, 138, 152);
        star(138, 128, 2.2);
        star(138, 152);
      },
      // 9-12. Arms and legs.
      limb(138, 116, 112, 136),
      limb(138, 116, 164, 136),
      limb(138, 152, 120, 198),
      limb(138, 152, 156, 198),
    ];
  }

  void _face(
    Canvas canvas,
    Paint Function(Color color) fill,
    Paint Function(Color color) stroke,
  ) {
    void arc(double x, double y, double width, double dip) => canvas.drawPath(
      Path()
        ..moveTo(x, y)
        ..quadraticBezierTo(x + width / 2, y + dip, x + width, y),
      stroke(palette.star),
    );

    // Smile, the same awake or asleep.
    arc(132, 93, 12, 5);
    if (mood == HangmanMood.sleepy) {
      // Asleep: two calm downward curves. Never scared.
      arc(126, 83, 8, 4);
      arc(142, 83, 8, 4);
      return;
    }
    for (final x in [130.0, 146.0]) {
      canvas.drawCircle(Offset(x, 83), 2.8, fill(palette.star));
    }
  }

  @override
  bool shouldRepaint(covariant ConstellationHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood;
}
