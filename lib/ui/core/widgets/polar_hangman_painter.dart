import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/polar_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// Paints the «Polo Norte» hangman up to [stage] (0 = empty, [stages] =
/// complete): a penguin in a scarf hanging from a gallows of ice blocks. The
/// newest piece has rolled [newPieceRolled] of its way in from the left (1 =
/// at rest) while it appears ([newPieceOpacity]). Geometry from
/// `.hu/007-temas-de-aventura/disenos/polo-norte/dibujo-claro.svg`.
class PolarHangmanPainter extends StagedHangmanPainter {
  PolarHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    this.newPieceRolled = 1,
    super.newPieceOpacity,
  });

  /// How far left of its place a new piece starts to roll, in design units.
  static const double rollFrom = 30;

  /// How far it is turned as it starts, in radians.
  static const double rollTurn = -20 * math.pi / 180;

  /// Width of the line around every shape.
  static const double _line = 3;

  final PolarDrawingPalette palette;
  final HangmanMood mood;
  final double newPieceRolled;

  @override
  List<VoidCallback> pieces(Canvas canvas) {
    const snow = PolarDrawingPalette.snow;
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
    Path block(
      double x,
      double y,
      double width,
      double height,
      double radius,
    ) => Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, y, width, height),
          Radius.circular(radius),
        ),
      );
    Path segment(double x1, double y1, double x2, double y2) => Path()
      ..moveTo(x1, y1)
      ..lineTo(x2, y2);
    // A wing from its shoulder; [side] is -1 on the left, 1 on the right.
    void wing(double side) {
      double x(double offset) => 136 + side * offset;
      shape(
        Path()
          ..moveTo(x(19), 118)
          ..quadraticBezierTo(x(40), 126, x(42), 152)
          ..quadraticBezierTo(x(24), 148, x(15), 134)
          ..close(),
        palette.suit,
      );
    }

    // A leg with the foot it stands on.
    void leg(double hip, double ankle, Path foot) {
      final path = segment(hip, 160, ankle, 192);
      canvas
        ..drawPath(path, stroke(9 + 2 * _line))
        ..drawPath(path, stroke(9, palette.suit));
      shape(foot, palette.beak);
    }

    final parts = <(Offset, VoidCallback)>[
      // 1. Base: a mound of snow.
      (
        const Offset(84, 217),
        () => shape(
          Path()
            ..moveTo(12, 230)
            ..quadraticBezierTo(24, 208, 52, 212)
            ..quadraticBezierTo(80, 204, 108, 214)
            ..quadraticBezierTo(140, 208, 156, 230)
            ..close(),
          snow,
        ),
      ),
      // 2. Post: ice blocks.
      (
        const Offset(52, 120),
        () {
          shape(block(42, 26, 20, 188, 7), palette.ice);
          for (final y in [80.0, 134.0, 180.0]) {
            canvas.drawPath(segment(42, y, 62, y), stroke(2.5));
          }
        },
      ),
      // 3. Beam, with its snow and icicles.
      (
        const Offset(98, 35),
        () {
          shape(block(40, 18, 116, 20, 8), palette.ice);
          // Lower than in the mockup, where it covered the outline.
          canvas.drawPath(segment(48, 23, 148, 23), stroke(6, snow));
          shape(
            Path()
              ..moveTo(80, 38)
              ..lineTo(85, 52)
              ..lineTo(90, 38)
              ..close()
              ..moveTo(104, 38)
              ..lineTo(108, 48)
              ..lineTo(112, 38)
              ..close(),
            palette.ice,
          );
        },
      ),
      // 4. Brace.
      (
        const Offset(80, 59),
        () => shape(
          block(54, 52, 52, 14, 6).transform(
            (Matrix4.translationValues(80, 59, 0)
                  ..rotateZ(-math.pi / 4)
                  ..multiply(Matrix4.translationValues(-80, -59, 0)))
                .storage,
          ),
          palette.ice,
        ),
      ),
      // 5. Rope, the colour of the scarf.
      (
        const Offset(136, 49),
        () => canvas.drawPath(
          segment(136, 38, 136, 60),
          stroke(6, palette.scarf),
        ),
      ),
      // 6. Head with its white face.
      (
        const Offset(136, 84),
        () {
          shape(oval(136, 84, 26, 26), palette.suit);
          shape(
            Path()
              ..moveTo(136, 106)
              ..cubicTo(112, 104, 112, 74, 126, 72)
              ..quadraticBezierTo(136, 70, 136, 82)
              ..quadraticBezierTo(136, 70, 146, 72)
              ..cubicTo(160, 74, 160, 104, 136, 106)
              ..close(),
            snow,
          );
        },
      ),
      // 7. Face.
      (
        const Offset(136, 90),
        () {
          for (final x in [126.0, 146.0]) {
            if (mood == HangmanMood.sleepy) {
              // Asleep: closed eyelids. Never scared.
              canvas.drawPath(
                Path()
                  ..moveTo(x - 5, 82)
                  ..quadraticBezierTo(x, 87, x + 5, 82),
                stroke(3, PolarDrawingPalette.face),
              );
            } else {
              canvas.drawCircle(
                Offset(x, 83),
                4,
                fill(PolarDrawingPalette.face),
              );
            }
          }
          shape(
            Path()
              ..moveTo(129, 91)
              ..lineTo(143, 91)
              ..lineTo(136, 100)
              ..close(),
            palette.beak,
          );
        },
      ),
      // 8. Body with its scarf.
      (
        const Offset(136, 135),
        () {
          shape(oval(136, 135, 23, 29), palette.suit);
          canvas.drawPath(oval(136, 139, 13, 20), fill(snow));
          shape(
            Path()
              ..moveTo(118, 107)
              ..quadraticBezierTo(136, 116, 154, 107)
              ..lineTo(156, 117)
              ..quadraticBezierTo(136, 127, 116, 117)
              ..close(),
            palette.scarf,
          );
        },
      ),
      // 9-10. Wings.
      (const Offset(107, 135), () => wing(-1)),
      (const Offset(165, 135), () => wing(1)),
      // 11-12. Legs and feet.
      (
        const Offset(121, 181),
        () => leg(
          126,
          122,
          Path()
            ..moveTo(108, 201)
            ..quadraticBezierTo(122, 185, 134, 201)
            ..close(),
        ),
      ),
      (
        const Offset(151, 181),
        () => leg(
          146,
          150,
          Path()
            ..moveTo(138, 201)
            ..quadraticBezierTo(150, 185, 164, 201)
            ..close(),
        ),
      ),
    ];

    final left = 1 - newPieceRolled;
    return pivoted(
      canvas,
      parts,
      left == 0
          ? null
          : () => canvas
              ..translate(-rollFrom * left, 0)
              ..rotate(rollTurn * left),
    );
  }

  @override
  bool shouldRepaint(covariant PolarHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood ||
      oldDelegate.newPieceRolled != newPieceRolled;
}
