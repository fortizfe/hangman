import 'package:material_ui/material_ui.dart';

import '../theme/chalk_drawing_palette.dart';

/// The still background of Pizarra, spread over whatever size there is: the
/// squares of a notebook or the rubbed-out chalk of a board, and four faint
/// doodles (sun, cloud, star and heart). Geometry from
/// `.hu/006-temas-nuevos/disenos/pizarra/fondo-claro.svg`.
class ChalkboardPainter extends CustomPainter {
  const ChalkboardPainter(this.palette);

  final ChalkDrawingPalette palette;

  /// The home screen of the mockup.
  static const _design = Size(390, 844);
  static const double _square = 26;

  /// Centre of each doodle on [_design]: sun, cloud, star and heart.
  static const _centres = [
    Offset(34, 262),
    Offset(353, 298),
    Offset(30, 460),
    Offset(356, 473),
  ];

  /// Where each doodle goes on a screen of [size]; they keep their size.
  Iterable<Offset> doodleCentres(Size size) => [
    for (final centre in _centres)
      Offset(
        centre.dx / _design.width * size.width,
        centre.dy / _design.height * size.height,
      ),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    // Smudges run off the screen; unclipped they would show over the previous
    // one while this one slides in.
    canvas.clipRect(Offset.zero & size);
    if (palette.grid.a > 0) _grid(canvas, size);
    if (palette.smudge.a > 0) _smudges(canvas, size);
    _doodles(canvas, size);
  }

  void _grid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = palette.grid
      ..strokeWidth = 1;
    for (var x = _square; x < size.width; x += _square) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = _square; y < size.height; y += _square) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  void _smudges(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = palette.smudge
      ..style = PaintingStyle.stroke
      ..strokeWidth = 46
      ..strokeCap = StrokeCap.round;
    final stretch = Matrix4.diagonal3Values(
      size.width / _design.width,
      size.height / _design.height,
      1,
    ).storage;
    Path smudge(double y, double cx, double cy, double endY) => Path()
      ..moveTo(-10, y)
      ..quadraticBezierTo(cx, cy, 400, endY);
    for (final path in [
      smudge(160, 200, 90, 190),
      smudge(420, 160, 340, 440),
      smudge(690, 220, 620, 700),
    ]) {
      canvas.drawPath(path.transform(stretch), paint);
    }
  }

  void _doodles(Canvas canvas, Size size) {
    final sun = Path()
      ..addOval(Rect.fromCircle(center: const Offset(34, 262), radius: 13));
    for (final (x, y, dx, dy) in const [
      (34.0, 238.0, 0.0, -8.0), (34.0, 286.0, 0.0, 8.0), //
      (10.0, 262.0, -7.0, 0.0), (58.0, 262.0, 7.0, 0.0), //
      (17.0, 245.0, -6.0, -6.0), (51.0, 245.0, 6.0, -6.0), //
      (17.0, 279.0, -6.0, 6.0), (51.0, 279.0, 6.0, 6.0), //
    ]) {
      sun
        ..moveTo(x, y)
        ..relativeLineTo(dx, dy);
    }
    final cloud = Path()
      ..moveTo(330, 300)
      ..relativeQuadraticBezierTo(4, -16, 18, -10)
      ..relativeQuadraticBezierTo(12, -12, 20, 4)
      ..relativeQuadraticBezierTo(14, 2, 8, 14)
      ..relativeLineTo(-44, 0)
      ..relativeQuadraticBezierTo(-10, -2, -2, -8);
    final star = Path()
      ..moveTo(20, 470)
      ..relativeLineTo(10, -20)
      ..relativeLineTo(10, 20)
      ..relativeLineTo(-22, -13)
      ..relativeLineTo(24, 0)
      ..close();
    final heart = Path()
      ..moveTo(356, 470)
      ..relativeQuadraticBezierTo(-12, -12, -16, -2)
      ..relativeQuadraticBezierTo(0, 10, 16, 20)
      ..relativeQuadraticBezierTo(16, -10, 16, -20)
      ..relativeQuadraticBezierTo(-4, -10, -16, 2);

    final centres = doodleCentres(size).toList();
    for (final (i, (path, colour)) in [
      (sun, palette.yellow),
      (cloud, palette.doodle),
      (star, palette.doodle),
      (heart, palette.red),
    ].indexed) {
      canvas.drawPath(
        path.shift(centres[i] - _centres[i]),
        Paint()
          ..color = colour.withValues(alpha: palette.doodleOpacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.6
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(ChalkboardPainter oldDelegate) =>
      oldDelegate.palette != palette;
}
