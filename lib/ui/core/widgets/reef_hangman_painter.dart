import 'package:material_ui/material_ui.dart';

import '../theme/reef_drawing_palette.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// One stroke of a piece, or a filled shape when [width] is zero.
typedef _Mark = ({Path path, Color color, double width});

/// Paints the «Arrecife» hangman up to [stage] (0 = empty, [stages] =
/// complete): a diver hanging from their air hose and a coral gallows. The
/// newest piece floats up from below ([newPieceDrop] negative) while it
/// appears ([newPieceOpacity]). Geometry from
/// `.hu/006-temas-nuevos/disenos/arrecife/dibujo-claro.svg`.
class ReefHangmanPainter extends StagedHangmanPainter {
  ReefHangmanPainter({
    required super.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    super.newPieceDrop,
    super.newPieceOpacity,
  });

  /// How far below its place a new piece starts to rise.
  static const double riseDistance = 34;

  /// Edge showing around each shape, so it reads on the pale lagoon.
  static const double _outline = 1.5;

  final ReefDrawingPalette palette;
  final HangmanMood mood;

  @override
  List<VoidCallback> pieces(Canvas canvas) => [
    for (final marks in _marks())
      () {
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
      },
  ];

  List<List<_Mark>> _marks() {
    final coral = palette.coral;
    final suit = palette.suit;
    final brass = palette.brass;
    const face = ReefDrawingPalette.face;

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
    Path box(Rect rect, double radius) =>
        Path()
          ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    _Mark fill(Path path, Color color) => (path: path, color: color, width: 0);
    _Mark line(Path path, Color color, double width) =>
        (path: path, color: color, width: width);

    // A round stroke: outline, shaded side and itself.
    List<_Mark> limb(Path path, Reef reef, double width) => [
      line(path, reef.edge, width + 2 * _outline),
      line(path.shift(const Offset(_outline, _outline)), reef.edge, width),
      line(path, reef.fill, width),
    ];
    // A closed shape with its edge around it.
    List<_Mark> shape(Path path, Reef reef) => [
      line(path, reef.edge, 2 * _outline),
      fill(path, reef.fill),
    ];
    List<_Mark> dots(List<(double, double)> at) => [
      for (final (x, y) in at) fill(oval(x, y, 1.8, 1.8), palette.coralDot),
    ];
    // A leg: the suit and the flipper at its end.
    List<_Mark> leg(Path path, Path flipper) => [
      ...limb(path, suit, 12),
      ...shape(flipper, coral),
    ];

    final post = Path()
      ..moveTo(52, 212)
      ..cubicTo(44, 170, 58, 130, 50, 92)
      ..cubicTo(46, 66, 54, 46, 52, 28);
    final beam = Path()
      ..moveTo(52, 28)
      ..cubicTo(80, 20, 108, 34, 142, 26);
    final hose = Path()
      ..moveTo(137, 30)
      ..relativeQuadraticBezierTo(6, 5, 0, 10)
      ..relativeQuadraticBezierTo(-6, 5, 0, 10)
      ..relativeQuadraticBezierTo(5, 4, 0, 10);
    final mound = Path()
      ..moveTo(12, 226)
      ..quadraticBezierTo(18, 206, 42, 210)
      ..quadraticBezierTo(60, 200, 84, 211)
      ..quadraticBezierTo(108, 205, 128, 214)
      ..quadraticBezierTo(152, 212, 162, 226)
      ..close();

    return [
      // 1. Sand, with a shell and a pebble.
      [
        ...shape(mound, palette.sand),
        fill(curve(12, 226, 60, 216, 162, 226)..close(), palette.sand.edge),
        fill(oval(100, 215, 4, 2.4), palette.coralDot),
        fill(
          oval(74, 217, 3, 2),
          ReefDrawingPalette.eyeShine.withValues(alpha: 0.6),
        ),
      ],
      // 2. The coral trunk and its two branches.
      [
        ...limb(post, coral, 13),
        ...limb(curve(50, 150, 34, 142, 32, 122), coral, 8),
        ...limb(curve(51, 178, 68, 172, 70, 158), coral, 7),
        ...dots(const [
          (51, 196),
          (49, 170),
          (53, 130),
          (51, 104),
          (50, 70),
          (33, 130),
        ]),
      ],
      // 3. The top branch.
      [
        ...limb(beam, coral, 12),
        ...limb(curve(74, 26, 72, 14, 80, 8), coral, 6),
        ...limb(curve(112, 28, 118, 18, 114, 10), coral, 6),
        ...dots(const [(66, 26), (90, 27), (128, 28)]),
      ],
      // 4. The brace.
      [
        ...limb(curve(52, 74, 74, 62, 88, 32), coral, 8),
        ...dots(const [(68, 62), (80, 48)]),
      ],
      // 5. The air hose.
      limb(hose, brass, 5),
      // 6. The helmet and its porthole.
      [
        fill(oval(137.5, 88, 29, 28.5), brass.edge),
        ...shape(oval(136, 86, 28, 27.5), brass),
        fill(box(const Rect.fromLTWH(128, 55, 16, 8), 3), brass.edge),
        fill(oval(110, 87, 4.5, 8), brass.edge),
        fill(oval(162, 87, 4.5, 8), brass.edge),
        fill(oval(136, 88, 20.5, 19.5), brass.edge),
        fill(oval(136, 88, 18, 17), ReefDrawingPalette.glass),
        line(
          curve(118, 70, 124, 63, 133, 62),
          ReefDrawingPalette.brassShine,
          3,
        ),
      ],
      // 7. Face.
      [
        if (mood == HangmanMood.sleepy) ...[
          // Asleep: two calm downward curves. Never scared.
          line(curve(125, 85, 129, 89, 133, 85), face, 2.6),
          line(curve(140, 85, 144, 89, 148, 85), face, 2.6),
        ] else ...[
          fill(oval(129, 85, 3, 4), face),
          fill(oval(144, 85, 3, 4), face),
          fill(oval(130, 83.6, 1.1, 1.2), ReefDrawingPalette.eyeShine),
          fill(oval(145, 83.6, 1.1, 1.2), ReefDrawingPalette.eyeShine),
        ],
        line(curve(131, 94, 136.5, 99, 142, 94), face, 2.6),
        fill(oval(124, 93, 3.4, 2.2), ReefDrawingPalette.cheek),
        fill(oval(149, 93, 3.4, 2.2), ReefDrawingPalette.cheek),
        line(
          curve(147, 74, 152, 78, 153, 84),
          ReefDrawingPalette.eyeShine,
          2.4,
        ),
      ],
      // 8. Body and belt.
      [
        fill(box(const Rect.fromLTWH(116.5, 114.5, 42, 49), 17), suit.edge),
        ...shape(box(const Rect.fromLTWH(115, 113, 42, 49), 17), suit),
        line(curve(121, 127, 121, 119, 128, 118), palette.suitShine, 3),
        fill(box(const Rect.fromLTWH(115, 141, 42, 8), 0), brass.edge),
        fill(box(const Rect.fromLTWH(129, 139, 14, 12), 3), brass.fill),
      ],
      // 9-10. Arms and gloves.
      [
        ...limb(curve(119, 124, 104, 128, 97, 146), suit, 11),
        ...shape(oval(96, 150, 7, 7), brass),
      ],
      [
        ...limb(curve(153, 124, 168, 128, 175, 146), suit, 11),
        ...shape(oval(176, 150, 7, 7), brass),
      ],
      // 11-12. Legs and flippers.
      leg(
        Path()
          ..moveTo(127, 162)
          ..lineTo(122, 190),
        Path()
          ..moveTo(116, 189)
          ..lineTo(128, 191)
          ..quadraticBezierTo(126, 204, 106, 211)
          ..quadraticBezierTo(98, 210, 101, 204)
          ..close(),
      ),
      leg(
        Path()
          ..moveTo(145, 162)
          ..lineTo(150, 190),
        Path()
          ..moveTo(156, 189)
          ..lineTo(144, 191)
          ..quadraticBezierTo(146, 204, 166, 211)
          ..quadraticBezierTo(174, 210, 171, 204)
          ..close(),
      ),
    ];
  }

  @override
  bool shouldRepaint(covariant ReefHangmanPainter oldDelegate) =>
      super.shouldRepaint(oldDelegate) ||
      oldDelegate.mood != mood ||
      oldDelegate.palette != palette;
}
