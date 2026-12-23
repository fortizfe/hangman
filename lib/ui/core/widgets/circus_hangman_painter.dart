import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/circus_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// Paints the «Circo» hangman up to [stage] (0 = empty, [stages] = complete):
/// an elephant in a party hat hanging from a striped tent pole. The newest
/// piece is [newPieceInflated] of its way to full size, like a balloon (1 = at
/// rest), while it appears ([newPieceOpacity]). Geometry from
/// `.hu/007-temas-de-aventura/disenos/circo/dibujo-claro.svg`.
class CircusHangmanPainter extends StagedHangmanPainter {
  CircusHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    this.newPieceInflated = 1,
    super.newPieceOpacity,
  });

  /// Size of a new piece as it starts to inflate: flat and narrow.
  static const double fromWidth = 0.4;
  static const double fromHeight = 0.2;

  /// Width of the line around every shape.
  static const double _line = 3;

  final CircusDrawingPalette palette;
  final HangmanMood mood;
  final double newPieceInflated;

  @override
  List<VoidCallback> pieces(Canvas canvas) {
    const red = CircusDrawingPalette.red;
    const yellow = CircusDrawingPalette.yellow;
    const white = CircusDrawingPalette.white;
    const face = CircusDrawingPalette.face;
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
    Path circle(double x, double y, double r) =>
        Path()..addOval(Rect.fromCircle(center: Offset(x, y), radius: r));
    Path box(double x, double y, double width, double height, double radius) =>
        Path()..addRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(x, y, width, height),
            Radius.circular(radius),
          ),
        );
    Path segment(double x1, double y1, double x2, double y2) => Path()
      ..moveTo(x1, y1)
      ..lineTo(x2, y2);
    Path polygon(List<Offset> points) => Path()..addPolygon(points, true);
    // A thick stroke with the line around it.
    void limb(Path path, double width, Color color) => canvas
      ..drawPath(path, stroke(width + 2 * _line))
      ..drawPath(path, stroke(width, color));
    void stripe(double x, double y, double length) => canvas.drawPath(
      segment(x, y, x + length, y - length + 1),
      stroke(6, white),
    );
    // A leg with the toes it stands on.
    void leg(double hip, double ankle, double toes) {
      limb(segment(hip, 160, ankle, 195), 9, palette.skin);
      limb(segment(toes, 199, toes + 13, 199), 5, palette.ear);
    }

    final parts = <(Offset, VoidCallback)>[
      // 1. Base: the ring of the circus.
      (
        const Offset(82, 221),
        () {
          shape(box(20, 212, 124, 18, 0), red);
          canvas.drawPath(
            Path()
              ..moveTo(24, 216)
              ..lineTo(39, 226)
              ..lineTo(54, 216)
              ..lineTo(69, 226)
              ..lineTo(84, 216)
              ..lineTo(99, 226)
              ..lineTo(114, 216)
              ..lineTo(129, 226),
            stroke(3, yellow),
          );
        },
      ),
      // 2. Post, striped.
      (
        const Offset(52, 119),
        () {
          shape(box(43, 26, 18, 186, 5), red);
          for (final y in [60.0, 96.0, 132.0, 168.0, 204.0]) {
            stripe(47, y, 10);
          }
        },
      ),
      // 3. Beam with its pennant.
      (
        const Offset(99, 19),
        () {
          shape(box(42, 18, 114, 18, 8), red);
          for (final x in [72.0, 102.0, 132.0]) {
            stripe(x, 31, 9);
          }
          shape(
            polygon(const [Offset(50, 18), Offset(50, 2), Offset(72, 10)]),
            yellow,
          );
        },
      ),
      // 4. Brace.
      (
        const Offset(80, 59),
        () => shape(
          box(54, 52, 52, 14, 7).transform(
            (Matrix4.translationValues(80, 59, 0)
                  ..rotateZ(-math.pi / 4)
                  ..multiply(Matrix4.translationValues(-80, -59, 0)))
                .storage,
          ),
          yellow,
        ),
      ),
      // 5. Rope.
      (const Offset(136, 48), () => limb(segment(136, 36, 136, 60), 6, yellow)),
      // 6. Head with its ears and party hat.
      (
        const Offset(136, 72),
        () {
          shape(circle(108, 82, 17), palette.ear);
          shape(circle(164, 82, 17), palette.ear);
          shape(circle(136, 84, 26), palette.skin);
          shape(
            polygon(const [Offset(124, 62), Offset(136, 44), Offset(148, 62)]),
            yellow,
          );
        },
      ),
      // 7. Eyes and trunk.
      (
        const Offset(136, 92),
        () {
          for (final x in [126.0, 146.0]) {
            if (mood == HangmanMood.sleepy) {
              // Asleep: closed eyelids. Never scared.
              canvas.drawPath(
                Path()
                  ..moveTo(x - 5, 77)
                  ..quadraticBezierTo(x, 82, x + 5, 77),
                stroke(3, face),
              );
            } else {
              canvas.drawCircle(Offset(x, 78), 4, fill(face));
            }
          }
          shape(
            Path()
              ..moveTo(130, 88)
              ..cubicTo(128, 106, 140, 112, 151, 105)
              ..cubicTo(156, 99, 149, 95, 146, 100)
              ..cubicTo(141, 102, 142, 94, 142, 88)
              ..close(),
            palette.skin,
          );
        },
      ),
      // 8. Body with its clown collar.
      (
        const Offset(136, 139),
        () {
          shape(
            Path()..addOval(const Rect.fromLTRB(110, 108, 162, 166)),
            palette.skin,
          );
          shape(
            polygon(const [
              Offset(116, 112),
              Offset(126, 120),
              Offset(136, 112),
              Offset(146, 120),
              Offset(156, 112),
              Offset(152, 124),
              Offset(120, 124),
            ]),
            yellow,
          );
        },
      ),
      // 9-10. Arms.
      (
        const Offset(108, 135),
        () => limb(segment(118, 124, 98, 146), 9, palette.skin),
      ),
      (
        const Offset(164, 135),
        () => limb(segment(154, 124, 174, 146), 9, palette.skin),
      ),
      // 11-12. Legs and feet.
      (const Offset(119, 180), () => leg(125, 119, 112)),
      (const Offset(153, 180), () => leg(147, 153, 147)),
    ];

    final t = newPieceInflated;
    return pivoted(
      canvas,
      parts,
      t == 1
          ? null
          : () => canvas.scale(
              fromWidth + (1 - fromWidth) * t,
              fromHeight + (1 - fromHeight) * t,
            ),
    );
  }

  @override
  bool shouldRepaint(covariant CircusHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood ||
      oldDelegate.newPieceInflated != newPieceInflated;
}
