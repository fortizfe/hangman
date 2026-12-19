import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_spacing.dart';

/// Wide windows: drawing on the left, the board on the right.
class GameExpandedLayout extends StatelessWidget {
  const GameExpandedLayout({
    super.key,
    required this.topBar,
    required this.drawing,
    required this.board,
  });

  static const double _maxWidth = 1100;
  static const double _drawingMaxHeight = 420;

  final Widget topBar;
  final Widget drawing;
  final Widget board;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.l),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              topBar,
              Expanded(
                child: Row(
                  children: [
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
