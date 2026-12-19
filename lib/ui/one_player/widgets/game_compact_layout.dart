import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';

/// Narrow windows: one scrolling column.
class GameCompactLayout extends StatelessWidget {
  const GameCompactLayout({
    super.key,
    required this.topBar,
    required this.drawing,
    required this.board,
  });

  static const double _drawingMaxHeight = 190;

  final Widget topBar;
  final Widget drawing;
  final Widget board;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.m),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          topBar,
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
