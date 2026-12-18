import 'package:material_ui/material_ui.dart';

import '../theme/app_palette.dart';
import 'kawaii_hangman_painter.dart';

/// The kawaii hangman drawing with its screen-reader description.
class KawaiiHangman extends StatelessWidget {
  const KawaiiHangman({
    super.key,
    required this.semanticLabel,
    this.stage = KawaiiHangmanPainter.stages,
  });

  final String semanticLabel;
  final int stage;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      image: true,
      child: AspectRatio(
        aspectRatio:
            KawaiiHangmanPainter.designSize.width /
            KawaiiHangmanPainter.designSize.height,
        child: CustomPaint(
          painter: KawaiiHangmanPainter(
            stage: stage,
            palette: Theme.of(context).extension<AppPalette>()!,
          ),
        ),
      ),
    );
  }
}
