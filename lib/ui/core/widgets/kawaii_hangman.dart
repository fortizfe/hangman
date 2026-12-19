import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import '../theme/motion_tokens.dart';
import 'hangman_mood.dart';
import 'kawaii_hangman_painter.dart';

/// The kawaii hangman drawing with its screen-reader description. Each new
/// stage or mood cross-fades in, instantly when the system reduces motion.
class KawaiiHangman extends StatelessWidget {
  const KawaiiHangman({
    super.key,
    required this.semanticLabel,
    this.stage = KawaiiHangmanPainter.stages,
    this.mood = HangmanMood.happy,
  });

  final String semanticLabel;
  final int stage;
  final HangmanMood mood;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      label: semanticLabel,
      image: true,
      child: AspectRatio(
        aspectRatio:
            KawaiiHangmanPainter.designSize.width /
            KawaiiHangmanPainter.designSize.height,
        child: AnimatedSwitcher(
          duration: reduceMotion ? Duration.zero : MotionTokens.fade,
          child: CustomPaint(
            key: ValueKey((stage, mood)),
            size: Size.infinite,
            painter: KawaiiHangmanPainter(
              stage: stage,
              mood: mood,
              palette: Theme.of(context).extension<AppPalette>()!,
            ),
          ),
        ),
      ),
    );
  }
}
