import 'package:material_ui/material_ui.dart';

import '../theme/clay_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// One stroke of a piece, or a filled shape when [width] is zero.
typedef _Mark = ({Path path, Color color, double width});

/// Paints the «Plastilina» hangman up to [stage] (0 = empty, [stages] =
/// complete): an orange clay bear and a gallows of clay rolls. The newest
/// piece falls stretched and squashes as it lands, from how far above its
/// place it is ([newPieceDrop]). Geometry from
/// `.hu/006-temas-nuevos/disenos/plastilina/dibujo-claro.svg`.
class ClayHangmanPainter extends StagedHangmanPainter {
  ClayHangmanPainter({
    required super.stage,
    this.mood = HangmanMood.happy,
    super.newPieceDrop,
  });

  /// How far above its place a new piece starts its fall.
  static const double fallDistance = 26;

  /// Edge showing around each roll and ball, so it reads on a pale sky.
  static const double _outline = 1.5;

  final HangmanMood mood;

  @override
  List<VoidCallback> pieces(Canvas canvas) => [
    for (final (i, marks) in _marks().indexed)
      () {
        canvas.save();
        if (i + 1 == stage && newPieceDrop != 0) _stretch(canvas, marks);
        for (final mark in marks) {
          canvas.drawPath(
            mark.path,
            Paint()
              ..color = mark.color
              ..style = mark.width == 0
                  ? PaintingStyle.fill
                  : PaintingStyle.stroke
              ..strokeWidth = mark.width
              ..strokeCap = StrokeCap.round
              ..strokeJoin = StrokeJoin.round,
          );
        }
        canvas.restore();
      },
  ];

  /// Long and thin while falling, short and wide past its place, from its foot.
  void _stretch(Canvas canvas, List<_Mark> marks) {
    final bounds = marks
        .map((m) => m.path.getBounds())
        .reduce((a, b) => a.expandToInclude(b));
    final fall = newPieceDrop / fallDistance;
    canvas
      ..translate(bounds.center.dx, bounds.bottom)
      ..scale(1 - 0.1 * fall, 1 + 0.12 * fall)
      ..translate(-bounds.center.dx, -bounds.bottom);
  }

  List<List<_Mark>> _marks() {
    const orange = ClayDrawingPalette.orange;
    const cream = ClayDrawingPalette.cream;
    const face = ClayDrawingPalette.face;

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
    Path oval(double cx, double cy, double rx, double ry) => Path()
      ..addOval(
        Rect.fromCenter(center: Offset(cx, cy), width: rx * 2, height: ry * 2),
      );
    _Mark fill(Path path, Color color) => (path: path, color: color, width: 0);
    _Mark line(Path path, Color color, double width) =>
        (path: path, color: color, width: width);

    // A roll of clay: outline, shaded side, itself and a shine.
    List<_Mark> roll(Path path, Clay clay, double width) => [
      line(path, clay.edge, width + 2 * _outline),
      line(path.shift(const Offset(1, 3)), clay.edge, width),
      line(path, clay.fill, width),
      line(
        path.shift(Offset(-width * 0.18, -width * 0.2)),
        clay.shine.withValues(alpha: 0.75),
        width * 0.2,
      ),
    ];
    // A ball, flattened or not, lit from the top left.
    List<_Mark> ball(double cx, double cy, double rx, double ry, Clay clay) => [
      fill(oval(cx, cy, rx + _outline, ry + _outline), clay.edge),
      fill(oval(cx + 1, cy + 3, rx, ry), clay.edge),
      fill(oval(cx, cy, rx, ry), clay.fill),
      fill(
        oval(cx - rx * 0.38, cy - ry * 0.5, rx * 0.3, ry * 0.16),
        clay.shine.withValues(alpha: 0.8),
      ),
    ];
    // A thumbprint: three arches.
    List<_Mark> print(double x, double y) => [
      for (var i = 1; i <= 3; i++)
        line(
          curve(x - 3 * i, y, x, y - 4.5 * i, x + 3 * i, y),
          ClayDrawingPalette.print,
          1.3,
        ),
    ];

    return [
      // 1. Base.
      [
        ...roll(
          curve(24, 220, 84, 213, 156, 221),
          ClayDrawingPalette.green,
          19,
        ),
        ...print(36, 222),
      ],
      // 2. Post.
      roll(curve(50, 212, 46, 120, 51, 30), ClayDrawingPalette.yellow, 17),
      // 3. Beam.
      [
        ...roll(curve(44, 28, 95, 23, 144, 29), ClayDrawingPalette.blue, 17),
        ...print(66, 29),
      ],
      // 4. Brace.
      roll(curve(55, 74, 76, 58, 92, 34), ClayDrawingPalette.red, 11),
      // 5. Rope and its knot.
      [
        ...roll(curve(136, 36, 139, 46, 136, 60), ClayDrawingPalette.purple, 6),
        ...ball(136, 60, 6, 5, ClayDrawingPalette.purple),
      ],
      // 6. Ears and head.
      [
        ...ball(115, 68, 9.5, 9, orange),
        ...ball(157, 68, 9.5, 9, orange),
        fill(oval(115, 69, 4.5, 4), cream),
        fill(oval(157, 69, 4.5, 4), cream),
        ...ball(136, 86, 28, 24, orange),
      ],
      // 7. Face.
      [
        if (mood == HangmanMood.sleepy) ...[
          // Asleep: two calm downward curves. Never scared.
          line(curve(122, 82, 127, 87, 131, 82), face, 2.8),
          line(curve(141, 82, 145, 87, 150, 82), face, 2.8),
        ] else ...[
          fill(oval(127, 82, 3.4, 4.4), face),
          fill(oval(145, 82, 3.4, 4.4), face),
          fill(oval(128.2, 80.4, 1.2, 1.4), ClayDrawingPalette.eyeShine),
          fill(oval(146.2, 80.4, 1.2, 1.4), ClayDrawingPalette.eyeShine),
        ],
        fill(oval(136, 95, 12, 8.5), cream),
        fill(oval(136, 91, 4, 2.8), face),
        line(curve(130, 96, 136, 102, 142, 96), face, 2.4),
        fill(oval(117, 93, 4.5, 3), ClayDrawingPalette.cheek),
        fill(oval(155, 93, 4.5, 3), ClayDrawingPalette.cheek),
      ],
      // 8. Body and belly.
      [
        ...ball(136, 136, 22, 27, orange),
        fill(oval(136, 140, 13, 17), cream),
        ...print(136, 146),
      ],
      // 9-10. Arms.
      roll(curve(119, 124, 106, 132, 98, 150), orange, 13),
      roll(curve(153, 124, 166, 132, 174, 150), orange, 13),
      // 11-12. Legs and feet.
      [
        ...roll(curve(126, 160, 122, 180, 117, 198), orange, 15),
        ...ball(113, 201, 11, 7, orange),
      ],
      [
        ...roll(curve(146, 160, 150, 180, 155, 198), orange, 15),
        ...ball(159, 201, 11, 7, orange),
      ],
    ];
  }

  @override
  bool shouldRepaint(covariant ClayHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) || oldDelegate.mood != mood;
}
