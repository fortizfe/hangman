import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// What every hangman drawing shares: twelve pieces on a 200 × 240 canvas,
/// shown one by one as the misses add up ([stages] = the complete figure).
/// The newest piece may be lifted by [newPieceDrop] (it falls into place) or
/// faded by [newPieceOpacity]. A theme's painter only says how to draw each
/// piece in [pieces].
abstract class StagedHangmanPainter extends CustomPainter {
  StagedHangmanPainter({
    required this.stage,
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

  final int stage;

  /// How far above its place the newest piece (number [stage]) is drawn, in
  /// design units; negative while it bounces just past its place.
  final double newPieceDrop;

  /// Opacity of the newest piece (fading in with reduced motion).
  final double newPieceOpacity;

  /// The [stages] pieces in the order they appear, each one a function that
  /// paints it on [canvas] in design units.
  List<VoidCallback> pieces(Canvas canvas);

  /// [parts], each with the point it moves about, as [pieces] wants them:
  /// [move], if any, transforms the newest one about that point.
  @protected
  List<VoidCallback> pivoted(
    Canvas canvas,
    List<(Offset, VoidCallback)> parts,
    VoidCallback? move,
  ) => [
    for (final (index, (pivot, paint)) in parts.indexed)
      if (move == null || index != stage - 1)
        paint
      else
        () {
          canvas
            ..save()
            ..translate(pivot.dx, pivot.dy);
          move();
          canvas.translate(-pivot.dx, -pivot.dy);
          paint();
          canvas.restore();
        },
  ];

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
    final all = pieces(canvas);
    for (final piece in all.take(math.max(0, stage - 1))) {
      piece();
    }
    if (stage > 0) _newPiece(canvas, all[stage - 1]);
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

  @override
  bool shouldRepaint(covariant StagedHangmanPainter oldDelegate) =>
      oldDelegate.stage != stage ||
      oldDelegate.newPieceDrop != newPieceDrop ||
      oldDelegate.newPieceOpacity != newPieceOpacity;
}
