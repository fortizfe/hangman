import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/motion_tokens.dart';
import 'block_hangman_painter.dart';
import 'hangman_mood.dart';

/// The «Bloques» hangman drawing with its screen-reader description. When the
/// stage goes up (a miss), the new piece drops into place on a short spring;
/// with reduced motion it fades in instead. Anything else (first build, a new
/// word, the end-of-game face) shows at once. Input never waits for it.
class BlockHangman extends StatefulWidget {
  const BlockHangman({
    super.key,
    required this.semanticLabel,
    this.stage = BlockHangmanPainter.stages,
    this.mood = HangmanMood.happy,
  });

  final String semanticLabel;
  final int stage;
  final HangmanMood mood;

  @override
  State<BlockHangman> createState() => _BlockHangmanState();
}

class _BlockHangmanState extends State<BlockHangman>
    with SingleTickerProviderStateMixin {
  /// Progress of the newest piece: 0 just added, 1 at rest (the spring
  /// overshoots 1 a little while it bounces).
  late final AnimationController _settle = AnimationController.unbounded(
    vsync: this,
    value: 1,
  );

  @override
  void didUpdateWidget(BlockHangman oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.stage <= oldWidget.stage) {
      if (widget.stage < oldWidget.stage) _settle.value = 1;
      return;
    }
    if (MediaQuery.disableAnimationsOf(context)) {
      _settle
        ..value = 0
        ..animateTo(1, duration: MotionTokens.blockFade);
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
      label: widget.semanticLabel,
      image: true,
      child: AspectRatio(
        aspectRatio:
            BlockHangmanPainter.designSize.width /
            BlockHangmanPainter.designSize.height,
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
                    : (1 - t) * BlockHangmanPainter.dropDistance,
                newPieceOpacity: reduceMotion ? t.clamp(0, 1) : 1,
              ),
            );
          },
        ),
      ),
    );
  }
}
