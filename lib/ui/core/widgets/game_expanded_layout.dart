import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Wide windows: scoreboard (if any) and drawing on the left, the board on
/// the right.
class GameExpandedLayout extends StatelessWidget {
  const GameExpandedLayout({
    super.key,
    required this.topBar,
    required this.drawing,
    required this.board,
    this.scoreboard,
  });

  static const double _maxWidth = 1100;
  static const double _drawingMaxHeight = 420;

  final Widget topBar;
  final Widget drawing;
  final Widget board;
  final Widget? scoreboard;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              topBar,
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          if (scoreboard != null) ...[
                            scoreboard!,
                            const SizedBox(height: AppSpacing.l),
                          ],
                          Expanded(
                            child: Center(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxHeight: _drawingMaxHeight,
                                ),
                                child: drawing,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.xl),
                    Expanded(
                      child: Center(child: SingleChildScrollView(child: board)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
