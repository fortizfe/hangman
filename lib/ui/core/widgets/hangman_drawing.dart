import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/motion_tokens.dart';
import 'block_hangman_painter.dart';
import 'hangman_mood.dart';
import 'staged_hangman_painter.dart';

/// The hangman drawing of the current theme with its screen-reader description. When the
/// stage goes up (a miss), the new piece drops into place on a short spring;
/// with reduced motion it fades in instead. Anything else (first build, a new
/// word, the end-of-game face) shows at once. Input never waits for it.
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
    if (MediaQuery.disableAnimationsOf(context)) {
      _settle
        ..value = 0
        ..animateTo(1, duration: MotionTokens.fade);
    } else {
      _settle.animateWith(SpringSimulation(MotionTokens.blockSnap, 0, 1, 0));
    }
  }

  @override
  void dispose() {
    _settle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final palette = Theme.of(context).extension<AppPalette>()!;
    return Semantics(
      label:
          widget.semanticLabel ??
          AppLocalizations.of(context).hangmanIllustration,
      image: true,
      child: AspectRatio(
        aspectRatio:
            StagedHangmanPainter.designSize.width /
            StagedHangmanPainter.designSize.height,
        child: AnimatedBuilder(
          animation: _settle,
          builder: (context, _) {
            final t = _settle.value;
            return CustomPaint(
              size: Size.infinite,
              painter: BlockHangmanPainter(
                stage: widget.stage,
                mood: widget.mood,
                palette: palette,
                newPieceDrop: reduceMotion
                    ? 0
                    : (1 - t) * StagedHangmanPainter.dropDistance,
                newPieceOpacity: reduceMotion ? t.clamp(0, 1) : 1,
              ),
            );
          },
        ),
      ),
    );
  }
}
