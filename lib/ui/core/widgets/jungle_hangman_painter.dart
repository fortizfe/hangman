import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/jungle_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// Paints the «Selva» hangman up to [stage] (0 = empty, [stages] = complete):
/// a monkey hanging by a vine from a tree. The newest piece has swung
/// [newPieceSwung] of its way from [swingFrom], about where it hangs from (1 =
/// at rest, more while it sways past). Geometry from
/// `.hu/007-temas-de-aventura/disenos/selva/dibujo-claro.svg`.
class JungleHangmanPainter extends StagedHangmanPainter {
  JungleHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    this.newPieceSwung = 1,
  });

  /// The tilt a new piece swings in from, in radians.
  static const double swingFrom = -14 * math.pi / 180;

  /// Width of the line around every shape.
  static const double _line = 3;

  final JungleDrawingPalette palette;
  final HangmanMood mood;
  final double newPieceSwung;

  @override
  List<VoidCallback> pieces(Canvas canvas) {
    Paint stroke(double width, [Color? color]) => Paint()
      ..color = color ?? palette.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    Paint fill(Color color) => Paint()..color = color;

    void shape(Path path, Color color) => canvas
      ..drawPath(path, fill(color))
      ..drawPath(path, stroke(_line));
    Path oval(double x, double y, double rx, double ry) =>
        Path()..addOval(Rect.fromLTRB(x - rx, y - ry, x + rx, y + ry));
    // A round limb of [width] with the line around it.
    void limb(Path path, double width, Color color) => canvas
      ..drawPath(path, stroke(width + 2 * _line))
      ..drawPath(path, stroke(width, color));
    Path segment(Offset from, Offset to) => Path()
      ..moveTo(from.dx, from.dy)
      ..lineTo(to.dx, to.dy);
    // An arm or a leg with its hand or foot.
    void arm(Offset from, Offset to, Offset hand, double radius) {
      limb(segment(from, to), 9, palette.bark);
      shape(oval(hand.dx, hand.dy, radius, radius), palette.skin);
    }

    // Turned as a path, not on the canvas, so its bounds are the real ones.
    void leaf(double x, double y, double degrees) => shape(
      (Path()
            ..cubicTo(10, -12, 26, -9, 32, 3)
            ..cubicTo(20, 14, 8, 11, 0, 0)
            ..close())
          .transform(
            (Matrix4.translationValues(
              x,
              y,
              0,
            )..rotateZ(degrees * math.pi / 180)).storage,
          ),
      palette.leaf,
    );

    return pivoted(
      canvas,
      [
        // 1. Base: the grass.
        (
          const Offset(84, 204),
          () => shape(
            Path()
              ..moveTo(12, 230)
              ..quadraticBezierTo(30, 204, 60, 214)
              ..quadraticBezierTo(90, 200, 118, 214)
              ..quadraticBezierTo(146, 208, 156, 230)
              ..close(),
            palette.leaf,
          ),
        ),
        // 2. Post: the trunk and its bark.
        (
          const Offset(53, 24),
          () {
            shape(
              Path()
                ..moveTo(42, 216)
                ..cubicTo(50, 160, 40, 90, 44, 24)
                ..lineTo(62, 24)
                ..cubicTo(60, 90, 70, 160, 64, 216)
                ..close(),
              palette.bark,
            );
            canvas
              ..drawLine(
                const Offset(50, 70),
                const Offset(50, 92),
                stroke(2.5),
              )
              ..drawLine(
                const Offset(56, 130),
                const Offset(56, 156),
                stroke(2.5),
              )
              ..drawLine(
                const Offset(49, 180),
                const Offset(49, 196),
                stroke(2.5),
              );
          },
        ),
        // 3. Beam: the branch and its leaves.
        (
          const Offset(99, 16),
          () {
            shape(
              Path()
                ..moveTo(42, 20)
                ..cubicTo(80, 12, 120, 30, 156, 20)
                ..lineTo(156, 36)
                ..cubicTo(120, 46, 80, 30, 42, 40)
                ..close(),
              palette.bark,
            );
            leaf(150, 24, -30);
            // Flatter than in the mockup, which cut it off at the top.
            leaf(70, 24, -155);
          },
        ),
        // 4. Brace.
        (
          const Offset(94, 34),
          () {
            limb(
              segment(const Offset(55, 80), const Offset(94, 34)),
              8,
              palette.bark,
            );
            leaf(72, 60, 20);
          },
        ),
        // 5. Rope: a vine.
        (
          const Offset(136, 34),
          () => limb(
            Path()
              ..moveTo(136, 34)
              ..quadraticBezierTo(127, 43, 136, 48)
              ..quadraticBezierTo(145, 53, 136, 60),
            5,
            palette.leaf,
          ),
        ),
        // 6. Head with its ears.
        (
          const Offset(136, 58),
          () {
            shape(oval(111, 82, 10, 10), palette.skin);
            shape(oval(161, 82, 10, 10), palette.skin);
            shape(oval(136, 84, 26, 26), palette.bark);
            canvas.drawPath(oval(136, 89, 19, 17), fill(palette.skin));
          },
        ),
        // 7. Face.
        (const Offset(136, 79), () => _face(canvas, stroke, fill)),
        // 8. Body with its tail.
        (
          const Offset(136, 107),
          () {
            limb(
              Path()
                ..moveTo(152, 150)
                ..cubicTo(186, 166, 190, 122, 168, 128)
                ..cubicTo(158, 132, 164, 146, 174, 138),
              7,
              palette.bark,
            );
            shape(oval(136, 135, 21, 28), palette.bark);
            canvas.drawPath(oval(136, 139, 11, 17), fill(palette.skin));
          },
        ),
        // 9-10. Arms, from the shoulders.
        (
          const Offset(118, 124),
          () => arm(
            const Offset(118, 124),
            const Offset(98, 146),
            const Offset(98, 146),
            6,
          ),
        ),
        (
          const Offset(154, 124),
          () => arm(
            const Offset(154, 124),
            const Offset(174, 146),
            const Offset(174, 146),
            6,
          ),
        ),
        // 11-12. Legs, from the hips.
        (
          const Offset(126, 158),
          () => arm(
            const Offset(126, 158),
            const Offset(118, 198),
            const Offset(117, 199),
            7,
          ),
        ),
        (
          const Offset(146, 158),
          () => arm(
            const Offset(146, 158),
            const Offset(154, 198),
            const Offset(155, 199),
            7,
          ),
        ),
      ],
      newPieceSwung == 1
          ? null
          : () => canvas.rotate(swingFrom * (1 - newPieceSwung)),
    );
  }

  void _face(
    Canvas canvas,
    Paint Function(double width, [Color? color]) stroke,
    Paint Function(Color color) fill,
  ) {
    canvas.drawPath(
      Path()
        ..moveTo(128, 96)
        ..quadraticBezierTo(136, 104, 144, 96),
      stroke(3, JungleDrawingPalette.face),
    );
    for (final x in [126.0, 146.0]) {
      if (mood == HangmanMood.sleepy) {
        // Asleep: closed eyelids. Never scared.
        canvas.drawPath(
          Path()
            ..moveTo(x - 5, 82)
            ..quadraticBezierTo(x, 87, x + 5, 82),
          stroke(3, JungleDrawingPalette.face),
        );
      } else {
        canvas.drawCircle(Offset(x, 83), 4, fill(JungleDrawingPalette.face));
      }
    }
  }

  @override
  bool shouldRepaint(covariant JungleHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood ||
      oldDelegate.newPieceSwung != newPieceSwung;
}
