import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Narrow windows: one scrolling column; the scoreboard, if any, under the
/// top bar.
class GameCompactLayout extends StatelessWidget {
  const GameCompactLayout({
    super.key,
    required this.topBar,
    required this.drawing,
    required this.board,
    this.scoreboard,
  });

  static const double _drawingMaxHeight = 190;

  final Widget topBar;
  final Widget drawing;
  final Widget board;
  final Widget? scoreboard;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          topBar,
          if (scoreboard != null) ...[
            const SizedBox(height: AppSpacing.s),
            scoreboard!,
          ],
          const SizedBox(height: AppSpacing.s),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: _drawingMaxHeight),
              child: drawing,
            ),
          ),
          const SizedBox(height: AppSpacing.m),
          board,
        ],
      ),
    );
  }
}
