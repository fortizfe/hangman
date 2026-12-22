import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/chalk_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// One line (or filled dot) of a piece. A [pen] stroke goes over itself a
/// second time, as a hand does, and in chalk carries grain.
typedef _Mark = ({
  Path path,
  Color color,
  double width,
  double opacity,
  bool pen,
  bool fill,
});

/// Paints the «Pizarra» hangman up to [stage] (0 = empty, [stages] = complete):
/// a child with spiky hair drawn by hand. The newest piece is drawn stroke by
/// stroke up to [newPieceDrawn]. Geometry from
/// `.hu/006-temas-nuevos/disenos/pizarra/dibujo-claro.svg`.
class ChalkHangmanPainter extends StagedHangmanPainter {
  ChalkHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    this.newPieceDrawn = 1,
    super.newPieceDrop,
    super.newPieceOpacity,
  });

  final ChalkDrawingPalette palette;
  final HangmanMood mood;

  /// How much of the newest piece is on the board: 0 nothing, 1 all of it.
  final double newPieceDrawn;

  @override
  List<VoidCallback> pieces(Canvas canvas) {
    final marks = _marks();
    return [
      for (final (i, piece) in marks.indexed)
        () => _draw(canvas, piece, i + 1 == stage ? newPieceDrawn : 1),
    ];
  }

  List<List<_Mark>> _marks() {
    final ink = palette.line;
    final yellow = palette.yellow;
    final red = palette.red;
    final blue = palette.blue;

    _Mark pen(Path path, Color color, double width) => (
      path: path,
      color: color,
      width: width,
      opacity: 1,
      pen: true,
      fill: false,
    );
    _Mark line(Path path, Color color, double width, [double opacity = 1]) => (
      path: path,
      color: color,
      width: width,
      opacity: opacity,
      pen: false,
      fill: false,
    );
    _Mark eye(double x, double y) => (
      path: Path()
        ..addOval(
          Rect.fromCenter(center: Offset(x, y), width: 5.6, height: 7.6),
        ),
      color: ink,
      width: 0,
      opacity: 1,
      pen: false,
      fill: true,
    );
    Path curve(
      double x,
      double y,
      double cx,
      double cy,
      double ex,
      double ey,
    ) => Path()
      ..moveTo(x, y)
      ..quadraticBezierTo(cx, cy, ex, ey);
    Path lines(List<(double, double)> points) =>
        Path()..addPolygon([for (final (x, y) in points) Offset(x, y)], false);
    // Three short lines from one point: a hand or the blush of a cheek.
    Path spokes(double x, double y, List<(double, double)> ends) {
      final path = Path();
      for (final (dx, dy) in ends) {
        path
          ..moveTo(x, y)
          ..relativeLineTo(dx, dy);
      }
      return path;
    }

    Path cheek(double x) => Path()
      ..moveTo(x, 91)
      ..relativeLineTo(6, 4)
      ..moveTo(x + 1, 95)
      ..relativeLineTo(4, 3);

    return [
      // 1. Base.
      [
        pen(
          curve(20, 221, 60, 217, 92, 221)
            ..quadraticBezierTo(124, 225, 158, 219),
          ink,
          6,
        ),
      ],
      // 2. Post.
      [
        pen(
          curve(51, 221, 48, 150, 52, 96)..quadraticBezierTo(56, 42, 50, 24),
          ink,
          6,
        ),
      ],
      // 3. Beam.
      [pen(curve(44, 27, 90, 23, 143, 26), ink, 6)],
      // 4. Brace.
      [pen(curve(51, 68, 70, 50, 90, 27), ink, 4.5)],
      // 5. Rope.
      [
        pen(
          curve(136, 27, 139, 40, 136, 50)..quadraticBezierTo(131, 58, 137, 60),
          yellow,
          4,
        ),
      ],
      // 6. Head and spiky hair.
      [
        pen(
          Path()
            ..moveTo(136, 61)
            ..cubicTo(118, 60, 110, 74, 111, 88)
            ..cubicTo(112, 104, 125, 111, 138, 110)
            ..cubicTo(153, 109, 162, 99, 161, 84)
            ..cubicTo(160, 69, 150, 61, 133, 62),
          ink,
          4.5,
        ),
        pen(
          lines([
            (115, 72), (118, 58), (125, 66), (130, 53), (137, 63), //
            (145, 52), (148, 65), (157, 59), (157, 72),
          ]),
          yellow,
          4,
        ),
      ],
      // 7. Face.
      [
        if (mood == HangmanMood.sleepy) ...[
          // Asleep: two calm downward curves. Never scared.
          line(curve(122, 82, 127, 87, 131, 82), ink, 3),
          line(curve(140, 81, 144, 86, 149, 81), ink, 3),
        ] else ...[
          eye(127, 82),
          eye(144, 81),
        ],
        line(curve(127, 95, 136, 104, 146, 94), ink, 3.2),
        line(cheek(115), red, 2),
        line(cheek(151), red, 2),
      ],
      // 8. Shirt, coloured in with a zigzag.
      [
        pen(
          curve(124, 113, 118, 138, 117, 162)
            ..lineTo(155, 162)
            ..quadraticBezierTo(154, 138, 148, 113),
          red,
          4.5,
        ),
        line(
          lines([
            (124, 121), (148, 117), (121, 131), (151, 127), (119, 141), //
            (152, 137), (119, 151), (153, 147), (120, 159), (152, 156),
          ]),
          red,
          3,
          .75,
        ),
      ],
      // 9-10. Arms and hands.
      [
        pen(curve(121, 122, 108, 132, 98, 150), ink, 4.5),
        line(spokes(98, 150, [(-7, 2), (-3, 7), (4, 6)]), ink, 3),
      ],
      [
        pen(curve(151, 122, 164, 132, 174, 148), ink, 4.5),
        line(spokes(174, 148, [(7, 1), (3, 7), (-4, 6)]), ink, 3),
      ],
      // 11-12. Legs and shoes.
      [
        pen(curve(127, 164, 124, 182, 121, 200), blue, 5),
        pen(curve(121, 201, 112, 199, 108, 204), ink, 4.5),
      ],
      [
        pen(curve(145, 164, 149, 182, 152, 200), blue, 5),
        pen(curve(152, 201, 161, 199, 165, 204), ink, 4.5),
      ],
    ];
  }

  /// Draws [marks] up to [drawn] of their total length, in order.
  void _draw(Canvas canvas, List<_Mark> marks, double drawn) {
    if (drawn >= 1) {
      for (final mark in marks) {
        _paintMark(canvas, mark, mark.path);
      }
      return;
    }
    var budget = drawn * marks.fold(0.0, (sum, m) => sum + _length(m));
    for (final mark in marks) {
      if (budget <= 0) return;
      if (mark.fill) {
        _paintMark(canvas, mark, mark.path);
        continue;
      }
      final partial = Path();
      for (final metric in mark.path.computeMetrics()) {
        if (budget <= 0) break;
        partial.addPath(
          metric.extractPath(0, math.min(metric.length, budget)),
          Offset.zero,
        );
        budget -= metric.length;
      }
      _paintMark(canvas, mark, partial);
    }
  }

  double _length(_Mark mark) => mark.fill
      ? 0
      : mark.path.computeMetrics().fold(0, (sum, m) => sum + m.length);

  void _paintMark(Canvas canvas, _Mark mark, Path path) {
    Paint paint(Color color, double width, double opacity) => Paint()
      ..color = color.withValues(alpha: color.a * opacity)
      ..style = mark.fill ? PaintingStyle.fill : PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, paint(mark.color, mark.width, mark.opacity));
    if (!mark.pen) return;
    canvas.drawPath(
      path.shift(const Offset(1.8, -1.6)),
      paint(mark.color, mark.width * .55, .7),
    );
    if (palette.grain.a == 0) return;
    canvas
      ..drawPath(
        _dashed(path, const [
          1,
          9,
          3,
          5,
          1,
          14,
          2,
          7,
        ]).shift(const Offset(1.5, 1.3)),
        paint(palette.grain, .9, .7),
      )
      ..drawPath(
        _dashed(path, const [
          2,
          11,
          1,
          6,
          1,
          17,
        ]).shift(const Offset(-1.3, -1.1)),
        paint(palette.grain, .8, .6),
      );
  }

  /// [source] cut into dashes: on and off lengths taken in turn from
  /// [pattern].
  Path _dashed(Path source, List<double> pattern) {
    final dashes = Path();
    for (final metric in source.computeMetrics()) {
      var start = 0.0;
      for (var i = 0; start < metric.length; i++) {
        final length = pattern[i % pattern.length];
        if (i.isEven) {
          dashes.addPath(
            metric.extractPath(start, start + length),
            Offset.zero,
          );
        }
        start += length;
      }
    }
    return dashes;
  }

  @override
  bool shouldRepaint(covariant ChalkHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.newPieceDrawn != newPieceDrawn ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood;
}
