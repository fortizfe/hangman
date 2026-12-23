import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/motion_tokens.dart';
import 'clay_hangman_painter.dart';
import 'comic_hangman_painter.dart';
import 'hangman_art.dart';
import 'hangman_mood.dart';
import 'piece_arrival.dart';
import 'pixel_hangman_painter.dart';
import 'reef_hangman_painter.dart';
import 'staged_hangman_painter.dart';

/// The hangman drawing of the current theme with its screen-reader
/// description. When the stage goes up (a miss), the new piece arrives as the
/// theme says ([PieceArrival]): it drops into place on a short spring, fades in,
/// is drawn stroke by stroke, hops down, plops like clay, floats up, bursts,
/// swings, rolls in or inflates. With reduced motion it fades, or is just there if it
/// would be drawn, hop, plop, float, burst, swing, roll or inflate. Anything else (first build, a new word, the
/// end-of-game face) shows at once. Input never waits for it.
class HangmanDrawing extends StatefulWidget {
  const HangmanDrawing({
    super.key,
    this.semanticLabel,
    this.stage = StagedHangmanPainter.stages,
    this.mood = HangmanMood.happy,
  });

  /// What screen readers hear; the description of the theme's character if null.
  final String? semanticLabel;
  final int stage;
  final HangmanMood mood;

  @override
  State<HangmanDrawing> createState() => _HangmanDrawingState();
}

class _HangmanDrawingState extends State<HangmanDrawing>
    with SingleTickerProviderStateMixin {
  /// Progress of the newest piece: 0 just added, 1 at rest (the spring
  /// overshoots 1 a little while it bounces).
  late final AnimationController _settle = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  @override
  void didUpdateWidget(HangmanDrawing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.stage <= oldWidget.stage) {
      if (widget.stage < oldWidget.stage) _settle.value = 1;
      return;
    }
    switch (_arrival(context)) {
      case PieceArrival.drop || PieceArrival.plop || PieceArrival.burst:
        _settle.animateWith(SpringSimulation(MotionTokens.blockSnap, 0, 1, 0));
      case PieceArrival.swing:
        _settle.animateWith(SpringSimulation(MotionTokens.swing, 0, 1, 0));
      case PieceArrival.lightUp:
        _settle
          ..value = 0
          ..animateTo(1, duration: MotionTokens.fade);
      case PieceArrival.draw:
        _settle
          ..value = 0
          ..animateTo(
            1,
            duration: MotionTokens.draw,
            curve: MotionTokens.drawCurve,
          );
      case PieceArrival.floatUp:
        _settle
          ..value = 0
          ..animateTo(
            1,
            duration: MotionTokens.rise,
            curve: MotionTokens.riseCurve,
          );
      case PieceArrival.roll || PieceArrival.inflate:
        _settle
          ..value = 0
          ..animateTo(
            1,
            duration: MotionTokens.arrive,
            curve: MotionTokens.arriveCurve,
          );
      case PieceArrival.hop:
        _settle
          ..value = 0
          ..animateTo(1, duration: MotionTokens.hop);
      case null:
        _settle.value = 1;
    }
  }

  HangmanArt _art(BuildContext context) =>
      HangmanArt.of(Theme.of(context), AppLocalizations.of(context));

  /// How a new piece arrives here and now; null if it is just there. With
  /// reduced motion nothing drops (it fades), and nothing is drawn, hops, plops,
  /// floats, bursts, swings, rolls or inflates.
  PieceArrival? _arrival(BuildContext context) {
    final arrival = _art(context).arrival;
    if (!MediaQuery.disableAnimationsOf(context)) return arrival;
    return switch (arrival) {
      PieceArrival.draw ||
      PieceArrival.hop ||
      PieceArrival.plop ||
      PieceArrival.floatUp ||
      PieceArrival.burst ||
      PieceArrival.swing ||
      PieceArrival.roll ||
      PieceArrival.inflate => null,
      _ => PieceArrival.lightUp,
    };
  }

  @override
  void dispose() {
    _settle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final arrival = _arrival(context);
    final art = _art(context);
    return Semantics(
      label: widget.semanticLabel ?? art.description,
      image: true,
      child: AspectRatio(
        aspectRatio:
            StagedHangmanPainter.designSize.width /
            StagedHangmanPainter.designSize.height,
        child: AnimatedBuilder(
          animation: _settle,
          builder: (context, _) {
            final t = _settle.value;
            final drop = switch (arrival) {
              PieceArrival.drop => (1 - t) * StagedHangmanPainter.dropDistance,
              PieceArrival.plop => (1 - t) * ClayHangmanPainter.fallDistance,
              PieceArrival.floatUp => (t - 1) * ReefHangmanPainter.riseDistance,
              PieceArrival.hop =>
                PixelHangmanPainter.hopDistance *
                    (1 -
                        (t * MotionTokens.hopSteps).floor() /
                            MotionTokens.hopSteps),
              _ => 0.0,
            };
            final opacity = switch (arrival) {
              PieceArrival.lightUp ||
              PieceArrival.floatUp ||
              PieceArrival.roll ||
              PieceArrival.inflate => t.clamp(0.0, 1.0),
              _ => 1.0,
            };
            final drawn = switch (arrival) {
              PieceArrival.draw ||
              PieceArrival.roll ||
              PieceArrival.inflate => t.clamp(0.0, 1.0),
              // Not clamped: the spring takes it a little past its size.
              PieceArrival.burst =>
                ComicHangmanPainter.burstFrom +
                    (1 - ComicHangmanPainter.burstFrom) * t,
              // Not clamped either: it sways past its place.
              PieceArrival.swing => t,
              _ => 1.0,
            };
            return CustomPaint(
              size: Size.infinite,
              painter: art.painter(
                widget.stage,
                widget.mood,
                drop,
                opacity,
                drawn,
              ),
            );
          },
        ),
      ),
    );
  }
}
