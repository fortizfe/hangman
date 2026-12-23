import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/comic_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// Paints the «Cómic» hangman up to [stage] (0 = empty, [stages] = complete):
/// a gallows of inked panels and a masked superhero. The newest piece is
/// [newPieceGrown] of its size, about its own centre, to burst into place.
/// Geometry from `.hu/007-temas-de-aventura/disenos/comic/dibujo-claro.svg`.
class ComicHangmanPainter extends StagedHangmanPainter {
  ComicHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    this.newPieceGrown = 1,
  });

  /// The size a new piece bursts from.
  static const double burstFrom = 0.3;

  /// Width of the ink line, and how far the panels' hard shadow is cast.
  static const double _line = 4;

  final ComicDrawingPalette palette;
  final HangmanMood mood;
  final double newPieceGrown;

  @override
  List<VoidCallback> pieces(Canvas canvas) {
    Paint stroke(double width, [Color? color]) => Paint()
      ..color = color ?? palette.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    Paint fill(Color color) => Paint()..color = color;

    Path box(double x, double y, double w, double h, double r) =>
        Path()
          ..addRRect(RRect.fromLTRBR(x, y, x + w, y + h, Radius.circular(r)));
    Path disc(double x, double y, double r) =>
        Path()..addOval(Rect.fromCircle(center: Offset(x, y), radius: r));
    void shape(Path path, Color color) => canvas
      ..drawPath(path, fill(color))
      ..drawPath(path, stroke(_line));
    // A panel of the gallows, with its hard shadow down and to the right.
    void panel(Path path, Color color) {
      canvas.drawPath(
        path.shift(const Offset(_line, _line)),
        fill(palette.ink),
      );
      shape(path, color);
    }

    // A limb is a wide ink stroke with the suit on top, and a glove or a boot.
    void limb(Offset from, Offset to) => canvas
      ..drawLine(from, to, stroke(15))
      ..drawLine(from, to, stroke(9, palette.suit));

    return _burst(canvas, [
      // 1. Base.
      (
        const Offset(82, 221),
        () => panel(box(16, 212, 132, 18, 2), palette.cape),
      ),
      // 2. Post.
      (
        const Offset(52, 119),
        () => panel(box(42, 26, 20, 186, 2), palette.gold),
      ),
      // 3. Beam.
      (
        const Offset(98, 28),
        () => panel(box(42, 18, 112, 20, 2), palette.suit),
      ),
      // 4. Brace, turned −45° about its centre.
      (
        const Offset(80, 59),
        () {
          canvas
            ..save()
            ..translate(80, 59)
            ..rotate(-math.pi / 4)
            ..translate(-80, -59);
          shape(box(54, 52, 52, 14, 1), palette.gold);
          canvas.restore();
        },
      ),
      // 5. Rope.
      (
        const Offset(136, 49),
        () => canvas.drawLine(
          const Offset(136, 38),
          const Offset(136, 60),
          stroke(5),
        ),
      ),
      // 6. Head with its mask.
      (
        const Offset(136, 84),
        () {
          shape(disc(136, 84, 26), ComicDrawingPalette.skin);
          shape(box(110, 74, 52, 17, 0), ComicDrawingPalette.mask);
        },
      ),
      // 7. Face.
      (const Offset(136, 89), () => _face(canvas, stroke, fill)),
      // 8. Cape, body and emblem.
      (
        const Offset(136, 147),
        () {
          shape(
            Path()
              ..moveTo(122, 112)
              ..cubicTo(98, 130, 92, 164, 102, 182)
              ..lineTo(136, 160)
              ..lineTo(170, 182)
              ..cubicTo(180, 164, 174, 130, 150, 112)
              ..close(),
            palette.cape,
          );
          shape(box(118, 110, 36, 50, 10), palette.suit);
          shape(
            Path()..addPolygon(const [
              Offset(136, 122),
              Offset(147, 133),
              Offset(136, 147),
              Offset(125, 133),
            ], true),
            palette.gold,
          );
        },
      ),
      // 9-10. Arms with their gloves.
      (
        const Offset(108, 135),
        () {
          limb(const Offset(118, 124), const Offset(98, 146));
          shape(disc(98, 146, 7), palette.gold);
        },
      ),
      (
        const Offset(164, 135),
        () {
          limb(const Offset(154, 124), const Offset(174, 146));
          shape(disc(174, 146, 7), palette.gold);
        },
      ),
      // 11-12. Legs with their boots.
      (
        const Offset(121, 180),
        () {
          limb(const Offset(126, 158), const Offset(118, 198));
          shape(box(107, 192, 18, 12, 4), palette.cape);
        },
      ),
      (
        const Offset(151, 180),
        () {
          limb(const Offset(146, 158), const Offset(154, 198));
          shape(box(147, 192, 18, 12, 4), palette.cape);
        },
      ),
    ]);
  }

  /// Each piece as [StagedHangmanPainter] wants it, the newest one scaled
  /// about its centre while it bursts.
  List<VoidCallback> _burst(
    Canvas canvas,
    List<(Offset, VoidCallback)> parts,
  ) => [
    for (final (index, (centre, paint)) in parts.indexed)
      if (index != stage - 1 || newPieceGrown == 1)
        paint
      else
        () {
          canvas
            ..save()
            ..translate(centre.dx, centre.dy)
            ..scale(newPieceGrown)
            ..translate(-centre.dx, -centre.dy);
          paint();
          canvas.restore();
        },
  ];

  void _face(
    Canvas canvas,
    Paint Function(double width, [Color? color]) stroke,
    Paint Function(Color color) fill,
  ) {
    canvas.drawPath(
      Path()
        ..moveTo(128, 96)
        ..quadraticBezierTo(136, 104, 144, 96),
      stroke(3, ComicDrawingPalette.mask),
    );
    for (final x in [126.0, 146.0]) {
      if (mood == HangmanMood.sleepy) {
        // Asleep: closed eyelids on the mask. Never scared.
        canvas.drawPath(
          Path()
            ..moveTo(x - 5, 81)
            ..quadraticBezierTo(x, 86, x + 5, 81),
          stroke(3, ComicDrawingPalette.eye),
        );
      } else {
        canvas.drawCircle(Offset(x, 82), 4, fill(ComicDrawingPalette.eye));
      }
    }
  }

  @override
  bool shouldRepaint(covariant ComicHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood ||
      oldDelegate.newPieceGrown != newPieceGrown;
}
