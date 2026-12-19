import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import 'hangman_mood.dart';

/// Paints the «Bloques» hangman up to [stage] (0 = empty, [stages] =
/// complete): a gallows of chunky toy blocks and a horned lilac monster, all
/// outlined. Order: base, post, beam, brace, rope, head, face, body, arms,
/// legs. Geometry from the «Opción D · Bloques» mockup (200 × 240 canvas).
class BlockHangmanPainter extends CustomPainter {
  BlockHangmanPainter({
    required this.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
    this.newPieceDrop = 0,
    this.newPieceOpacity = 1,
  }) : assert(stage >= 0 && stage <= stages, 'stage must be 0-$stages'),
       assert(
         newPieceOpacity >= 0 && newPieceOpacity <= 1,
         'newPieceOpacity must be 0-1',
       );

  static const int stages = 12;

  /// Stage to draw after [misses] of [maxMisses]: every miss adds at least one
  /// part and the last allowed miss completes the figure.
  static int stageFor({required int misses, required int maxMisses}) =>
      (misses * stages / maxMisses).ceil();

  /// Design canvas; the drawing is scaled to fit the available size.
  static const Size designSize = Size(200, 240);

  /// How far above its place a new piece starts its fall, in design units.
  static const double dropDistance = 14;

  // Pure white in both themes, as in the mockup: shine on the blocks, the
  // whites of the eyes, the belly and the tooth.
  static const Color _white = Colors.white;

  final int stage;
  final AppPalette palette;
  final HangmanMood mood;

  /// How far above its place the newest piece (number [stage]) is drawn, in
  /// design units; negative while it bounces just past its place.
  final double newPieceDrop;

  /// Opacity of the newest piece (fading in with reduced motion).
  final double newPieceOpacity;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(
      size.width / designSize.width,
      size.height / designSize.height,
    );
    canvas
      ..save()
      ..translate(
        (size.width - designSize.width * scale) / 2,
        (size.height - designSize.height * scale) / 2,
      )
      ..scale(scale);
    final pieces = _pieces(canvas);
    for (final piece in pieces.take(math.max(0, stage - 1))) {
      piece();
    }
    if (stage > 0) _newPiece(canvas, pieces[stage - 1]);
    canvas.restore();
  }

  void _newPiece(Canvas canvas, VoidCallback piece) {
    final fading = newPieceOpacity < 1;
    canvas.save();
    if (fading) {
      canvas.saveLayer(
        null,
        Paint()..color = Color.fromRGBO(0, 0, 0, newPieceOpacity),
      );
    }
    canvas.translate(0, -newPieceDrop);
    piece();
    if (fading) canvas.restore();
    canvas.restore();
  }

  List<VoidCallback> _pieces(Canvas canvas) {
    Paint stroke(double width, [Color? color]) => Paint()
      ..color = color ?? palette.outline
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    Paint fill(Color color) => Paint()..color = color;

    void block(RRect shape, Color color, [double outline = 4]) => canvas
      ..drawRRect(shape, fill(color))
      ..drawRRect(shape, stroke(outline));
    void shine(Offset from, Offset to, double opacity) =>
        canvas.drawLine(from, to, stroke(3, _white.withValues(alpha: opacity)));
    void triangle(List<Offset> points, Color color) {
      final path = Path()..addPolygon(points, true);
      canvas
        ..drawPath(path, fill(color))
        ..drawPath(path, stroke(3));
    }

    // A limb is a wide outline stroke with the monster's colour on top.
    void limb(Offset from, Offset to) => canvas
      ..drawLine(from, to, stroke(15))
      ..drawLine(from, to, stroke(8, palette.lilac));

    RRect rect(double x, double y, double w, double h, double r) =>
        RRect.fromLTRBR(x, y, x + w, y + h, Radius.circular(r));

    return [
      // 1. Base.
      () {
        block(rect(16, 212, 132, 20, 6), palette.tomato);
        shine(const Offset(26, 219), const Offset(60, 219), .6);
      },
      // 2. Post.
      () {
        block(rect(42, 26, 20, 188, 6), palette.sunflower);
        shine(const Offset(49, 40), const Offset(49, 90), .6);
      },
      // 3. Beam.
      () {
        block(rect(42, 18, 112, 20, 6), palette.cobalt);
        shine(const Offset(76, 25), const Offset(120, 25), .5);
      },
      // 4. Diagonal brace, turned −45° about its centre.
      () {
        canvas
          ..save()
          ..translate(80, 59)
          ..rotate(-math.pi / 4)
          ..translate(-80, -59);
        block(rect(56, 52, 48, 14, 5), palette.mint);
        canvas.restore();
      },
      // 5. Rope with its knot.
      () {
        canvas.drawLine(
          const Offset(136, 38),
          const Offset(136, 58),
          stroke(5),
        );
        block(rect(130, 54, 12, 8, 3), palette.sunflower, 3);
      },
      // 6. Horned head.
      () {
        triangle(const [
          Offset(117, 66),
          Offset(112, 50),
          Offset(127, 61),
        ], palette.sunflower);
        triangle(const [
          Offset(155, 66),
          Offset(160, 50),
          Offset(145, 61),
        ], palette.sunflower);
        block(rect(110, 60, 52, 48, 18), palette.lilac);
      },
      // 7. Face.
      () => _face(canvas, stroke, fill),
      // 8. Body with a light belly.
      () {
        block(rect(116, 110, 40, 50, 14), palette.mint);
        canvas.drawOval(
          Rect.fromCenter(
            center: const Offset(136, 138),
            width: 22,
            height: 26,
          ),
          fill(_white.withValues(alpha: .45)),
        );
      },
      // 9-12. Arms and legs.
      () => limb(const Offset(118, 124), const Offset(98, 146)),
      () => limb(const Offset(154, 124), const Offset(174, 146)),
      () => limb(const Offset(126, 160), const Offset(118, 198)),
      () => limb(const Offset(146, 160), const Offset(154, 198)),
    ];
  }

  void _face(
    Canvas canvas,
    Paint Function(double width, [Color? color]) stroke,
    Paint Function(Color color) fill,
  ) {
    // Features in onPiece, not the outline: the light outline of the dark
    // theme would vanish on the lilac head.
    final ink = palette.onPiece;
    // Smile with one little tooth, the same awake or asleep.
    canvas
      ..drawPath(
        Path()
          ..moveTo(128, 95)
          ..quadraticBezierTo(136, 102, 144, 95),
        stroke(3, ink),
      )
      ..drawRRect(
        RRect.fromLTRBR(133, 97.5, 138, 101.5, const Radius.circular(1)),
        fill(_white),
      );
    for (final x in [125.0, 147.0]) {
      if (mood == HangmanMood.sleepy) {
        // Asleep: closed eyelids, two calm downward curves. Never scared.
        canvas.drawPath(
          Path()
            ..moveTo(x - 6, 81)
            ..quadraticBezierTo(x, 88, x + 6, 81),
          stroke(3, ink),
        );
        continue;
      }
      canvas
        ..drawCircle(Offset(x, 82), 7, fill(_white))
        ..drawCircle(Offset(x, 82), 7, stroke(3, ink))
        ..drawCircle(Offset(x + 1, 83), 3.4, fill(ink));
    }
  }

  @override
  bool shouldRepaint(BlockHangmanPainter oldDelegate) =>
      oldDelegate.stage != stage ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood ||
      oldDelegate.newPieceDrop != newPieceDrop ||
      oldDelegate.newPieceOpacity != newPieceOpacity;
}
