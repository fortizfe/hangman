import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/paper_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// Paints the «Papel» hangman up to [stage] (0 = empty, [stages] = complete):
/// a gallows of paper strips on a mound of grass and a child with a mustard
/// scarf, every piece casting a soft shadow down and to the right. Order:
/// grass, post, beam, brace, rope, head, face, body, arms, legs. Geometry from
/// the «Opción B · Papel» mockup (`specs/015-tema-papel/papel-dibujo.svg`).
class PaperHangmanPainter extends StagedHangmanPainter {
  PaperHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    super.newPieceDrop,
    super.newPieceOpacity,
  });

  final PaperDrawingPalette palette;
  final HangmanMood mood;

  /// Where a piece's shadow falls, in design units.
  static const _shadowOffset = Offset(3, 4);

  @override
  List<VoidCallback> pieces(Canvas canvas) {
    Paint fill(Color color) => Paint()..color = color;
    Paint stroke(Color color, double width) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    /// Draws a piece twice: its shadow, then the piece itself.
    void cast(void Function(Color color) draw, Color color) {
      canvas
        ..save()
        ..translate(_shadowOffset.dx, _shadowOffset.dy);
      draw(palette.shadow);
      canvas.restore();
      draw(color);
    }

    RRect rect(double x, double y, double w, double h, double r) =>
        RRect.fromLTRBR(x, y, x + w, y + h, Radius.circular(r));

    /// A strip turned [degrees] about ([cx], [cy]).
    void strip(RRect shape, double degrees, double cx, double cy, Color c) {
      void draw(Color color) {
        canvas
          ..save()
          ..translate(cx, cy)
          ..rotate(degrees * math.pi / 180)
          ..translate(-cx, -cy)
          ..drawRRect(shape, fill(color))
          ..restore();
      }

      cast(draw, c);
    }

    void limb(Offset from, Offset to, Color color) =>
        cast((c) => canvas.drawLine(from, to, stroke(c, 10)), color);

    final mound = Path()
      ..moveTo(8, 230)
      ..cubicTo(40, 204, 132, 204, 170, 230)
      ..close();
    final rope = Path()
      ..moveTo(134, 36)
      ..quadraticBezierTo(138, 48, 134, 60);
    final hair = Path()
      ..moveTo(114, 76)
      ..quadraticBezierTo(118, 58, 134, 60)
      ..quadraticBezierTo(150, 58, 156, 74)
      ..quadraticBezierTo(146, 66, 136, 70)
      ..quadraticBezierTo(124, 64, 114, 76)
      ..close();

    return [
      // 1. Grass mound.
      () => cast((c) => canvas.drawPath(mound, fill(c)), palette.grass),
      // 2. Post, a hair off the vertical like a hand-cut strip.
      () => strip(rect(44, 28, 16, 192, 6), -1, 52, 120, palette.wood),
      // 3. Beam.
      () => strip(rect(40, 22, 108, 16, 6), 1, 94, 30, palette.wood),
      // 4. Diagonal brace in the darker strip.
      () => strip(rect(58, 45, 46, 11, 5), -45, 81, 50, palette.woodDark),
      // 5. Rope.
      () => cast(
        (c) =>
            canvas.drawPath(rope, stroke(c, 5)..style = PaintingStyle.stroke),
        palette.rope,
      ),
      // 6. Head, then the hair on top (the hair casts no shadow).
      () {
        cast(
          (c) => canvas.drawCircle(const Offset(134, 86), 24, fill(c)),
          palette.face,
        );
        canvas.drawPath(hair, fill(palette.hair));
      },
      // 7. Face: cheeks, smile and eyes.
      _face(canvas, fill, stroke),
      // 8. Body with its scarf and the scarf's tail.
      () {
        final body = rect(116, 112, 36, 48, 14);
        final scarf = rect(113, 106, 42, 11, 5.5);
        final tail = rect(143, 110, 10, 22, 5);
        canvas
          ..save()
          ..translate(_shadowOffset.dx, _shadowOffset.dy)
          ..drawRRect(body, fill(palette.shadow))
          ..drawRRect(scarf, fill(palette.shadow))
          ..drawRRect(tail, fill(palette.shadow))
          ..restore()
          ..drawRRect(body, fill(palette.body))
          ..drawRRect(scarf, fill(palette.scarf))
          ..drawRRect(tail, fill(palette.scarf));
      },
      // 9-12. Arms and legs.
      () => limb(const Offset(121, 124), const Offset(100, 148), palette.body),
      () => limb(const Offset(147, 124), const Offset(168, 148), palette.body),
      () => limb(const Offset(127, 160), const Offset(119, 198), palette.legs),
      () => limb(const Offset(141, 160), const Offset(149, 198), palette.legs),
    ];
  }

  VoidCallback _face(
    Canvas canvas,
    Paint Function(Color color) fill,
    Paint Function(Color color, double width) stroke,
  ) => () {
    for (final x in [120.0, 148.0]) {
      // A rounded rect with radii half its size is an ellipse.
      canvas.drawRRect(
        RRect.fromRectXY(
          Rect.fromCenter(center: Offset(x, 95), width: 10, height: 6),
          5,
          3,
        ),
        fill(palette.cheek),
      );
    }
    // Smile, the same awake or asleep.
    canvas.drawPath(
      Path()
        ..moveTo(128, 96)
        ..quadraticBezierTo(134, 102, 140, 96),
      stroke(palette.ink, 3),
    );
    if (mood == HangmanMood.sleepy) {
      // Asleep: two calm downward curves. Never scared.
      for (final x in [122.0, 138.0]) {
        canvas.drawPath(
          Path()
            ..moveTo(x, 86)
            ..quadraticBezierTo(x + 4, 90, x + 8, 86),
          stroke(palette.ink, 3),
        );
      }
      return;
    }
    for (final x in [126.0, 142.0]) {
      canvas
        ..drawCircle(Offset(x, 86), 3.4, fill(palette.ink))
        ..drawCircle(Offset(x + 1.2, 84.8), 1.1, fill(palette.highlight));
    }
  };

  @override
  bool shouldRepaint(covariant PaperHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood;
}
