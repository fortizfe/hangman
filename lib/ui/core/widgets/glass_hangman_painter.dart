import 'package:material_ui/material_ui.dart';

import '../theme/glass_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// Paints the «Cristal» hangman up to [stage] (0 = empty, [stages] =
/// complete): one rounded line of even width and a soft character with a round
/// head and a capsule body. Order: base, post, beam, brace, rope, head, face,
/// body, arms, legs. Geometry from the «Opción A · Cristal» mockup
/// (`specs/017-tema-cristal/cristal-dibujo.svg`).
class GlassHangmanPainter extends StagedHangmanPainter {
  GlassHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    super.newPieceDrop,
    super.newPieceOpacity,
  });

  final GlassDrawingPalette palette;
  final HangmanMood mood;

  @override
  List<VoidCallback> pieces(Canvas canvas) {
    Paint fill(Color color) => Paint()..color = color;
    Paint stroke(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    void line(double x1, double y1, double x2, double y2, [double width = 7]) =>
        canvas.drawLine(
          Offset(x1, y1),
          Offset(x2, y2),
          stroke(palette.line, width),
        );

    return [
      // 1-4. Base, post, beam and brace.
      () => line(24, 222, 150, 222),
      () => line(52, 222, 52, 26),
      () => line(52, 26, 136, 26),
      () => line(52, 66, 92, 26, 5),
      // 5. Rope and its knot.
      () => canvas
        ..drawLine(
          const Offset(136, 26),
          const Offset(136, 58),
          stroke(palette.rope, 4),
        )
        ..drawCircle(const Offset(136, 61), 3.5, fill(palette.rope)),
      // 6. Head.
      () => canvas
        ..drawCircle(const Offset(136, 86), 24, fill(palette.face))
        ..drawCircle(const Offset(136, 86), 24, stroke(palette.line, 5)),
      // 7. Face.
      _face(canvas, fill, stroke),
      // 8. Body.
      () => canvas.drawRRect(
        RRect.fromLTRBR(118, 112, 154, 160, const Radius.circular(18)),
        fill(palette.body),
      ),
      // 9-12. Arms and legs.
      () => line(122, 124, 100, 148),
      () => line(150, 124, 172, 148),
      () => line(128, 158, 118, 198),
      () => line(144, 158, 154, 198),
    ];
  }

  VoidCallback _face(
    Canvas canvas,
    Paint Function(Color color) fill,
    Paint Function(Color color, double width) stroke,
  ) => () {
    /// A rounded rect with radii half its size is an ellipse.
    void oval(double x, double y, double rx, double ry, Color color) =>
        canvas.drawRRect(
          RRect.fromRectXY(
            Rect.fromCenter(
              center: Offset(x, y),
              width: rx * 2,
              height: ry * 2,
            ),
            rx,
            ry,
          ),
          fill(color),
        );
    void arc(double x, double y, double width, double dip) => canvas.drawPath(
      Path()
        ..moveTo(x, y)
        ..quadraticBezierTo(x + width / 2, y + dip, x + width, y),
      stroke(GlassDrawingPalette.ink, 3),
    );

    oval(121, 95, 5, 3, palette.cheek);
    oval(151, 95, 5, 3, palette.cheek);
    // Smile, the same awake or asleep.
    arc(130, 96, 12, 5);
    if (mood == HangmanMood.sleepy) {
      // Asleep: two calm downward curves. Never scared.
      arc(124, 85, 8, 4);
      arc(140, 85, 8, 4);
      return;
    }
    for (final x in [128.0, 144.0]) {
      oval(x, 85, 3.2, 4.2, GlassDrawingPalette.ink);
      canvas.drawCircle(
        Offset(x + 1.2, 83.4),
        1.2,
        fill(GlassDrawingPalette.highlight),
      );
    }
  };

  @override
  bool shouldRepaint(covariant GlassHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood;
}
