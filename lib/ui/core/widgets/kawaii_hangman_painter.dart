import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import 'hangman_mood.dart';

/// Paints the kawaii hangman up to [stage] (0 = empty, [stages] = complete).
/// Order: base, post, beam, brace, rope, head, face, body, arms, legs.
class KawaiiHangmanPainter extends CustomPainter {
  KawaiiHangmanPainter({
    required this.stage,
    required this.palette,
    this.mood = HangmanMood.happy,
  }) : assert(stage >= 0 && stage <= stages, 'stage must be 0-$stages');

  static const int stages = 12;

  /// Stage to draw after [misses] of [maxMisses]: every miss adds at least one
  /// part and the last allowed miss completes the figure.
  static int stageFor({required int misses, required int maxMisses}) =>
      (misses * stages / maxMisses).ceil();

  /// Design canvas; the drawing is scaled to fit the available size.
  static const Size designSize = Size(200, 240);

  final int stage;
  final AppPalette palette;
  final HangmanMood mood;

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

    final outline = Paint()
      ..color = palette.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final limb = Paint()
      ..color = palette.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;
    Paint fill(Color color) => Paint()..color = color;

    void woodPiece(RRect piece) {
      canvas
        ..drawRRect(piece, fill(palette.lilac))
        ..drawRRect(piece, outline);
    }

    final steps = <VoidCallback>[
      () => woodPiece(
        RRect.fromLTRBR(16, 216, 144, 232, const Radius.circular(8)),
      ),
      () =>
          woodPiece(RRect.fromLTRBR(42, 28, 58, 220, const Radius.circular(8))),
      () =>
          woodPiece(RRect.fromLTRBR(42, 22, 152, 38, const Radius.circular(8))),
      () => canvas..drawLine(const Offset(58, 76), const Offset(92, 38), limb),
      () => canvas.drawLine(
        const Offset(130, 38),
        const Offset(130, 62),
        Paint()
          ..color = palette.sunflower
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round,
      ),
      () => canvas
        ..drawCircle(const Offset(130, 86), 24, fill(palette.sunflower))
        ..drawCircle(const Offset(130, 86), 24, outline),
      () => _face(canvas),
      () {
        final body = RRect.fromLTRBR(
          113,
          112,
          147,
          162,
          const Radius.circular(17),
        );
        canvas
          ..drawRRect(body, fill(palette.tomato))
          ..drawRRect(body, outline);
      },
      () =>
          canvas.drawLine(const Offset(114, 126), const Offset(94, 148), limb),
      () =>
          canvas.drawLine(const Offset(146, 126), const Offset(166, 148), limb),
      () =>
          canvas.drawLine(const Offset(122, 162), const Offset(112, 196), limb),
      () =>
          canvas.drawLine(const Offset(138, 162), const Offset(148, 196), limb),
    ];

    for (final step in steps.take(stage)) {
      step();
    }
    canvas.restore();
  }

  void _face(Canvas canvas) {
    final eye = Paint()..color = palette.onPiece;
    final sparkle = Paint()..color = Colors.white;
    final blush = Paint()..color = palette.tomato;
    final smile = Paint()
      ..color = palette.onPiece
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawOval(
        Rect.fromCenter(center: const Offset(116, 95), width: 9, height: 5),
        blush,
      )
      ..drawOval(
        Rect.fromCenter(center: const Offset(144, 95), width: 9, height: 5),
        blush,
      )
      ..drawArc(
        Rect.fromCenter(center: const Offset(130, 92), width: 12, height: 9),
        0.2,
        2.74,
        false,
        smile,
      );
    if (mood == HangmanMood.sleepy) {
      // Closed eyes: two little downward arcs, a calm "zzz" face.
      for (final x in [121.0, 139.0]) {
        canvas.drawArc(
          Rect.fromCenter(center: Offset(x, 83), width: 8, height: 6),
          0.3,
          2.54,
          false,
          smile,
        );
      }
      return;
    }
    canvas
      ..drawCircle(const Offset(121, 84), 3.5, eye)
      ..drawCircle(const Offset(139, 84), 3.5, eye)
      ..drawCircle(const Offset(122.2, 82.8), 1.2, sparkle)
      ..drawCircle(const Offset(140.2, 82.8), 1.2, sparkle);
  }

  @override
  bool shouldRepaint(KawaiiHangmanPainter oldDelegate) =>
      oldDelegate.stage != stage ||
      oldDelegate.palette != palette ||
      oldDelegate.mood != mood;
}
