import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'fill_column.dart';

/// Narrow windows: one column — top bar, scoreboard (if any), [status], the
/// drawing in the room that is left, and the board. It fills the screen
/// without scrolling when everything fits; when it doesn't (a small phone,
/// enlarged text) the drawing keeps a minimum height and the column scrolls,
/// so no key is ever cut off.
class GameCompactLayout extends StatelessWidget {
  const GameCompactLayout({
    super.key,
    required this.topBar,
    required this.drawing,
    required this.board,
    this.scoreboard,
    this.status,
  });

  static const double _minDrawingHeight = 190;

  /// Side margin: 12 px, so 7 keys of 48 px fit across an iPhone 16.
  static const double _sideMargin = AppSpacing.s + AppSpacing.xs;

  final Widget topBar;
  final Widget drawing;
  final Widget board;
  final Widget? scoreboard;
  final Widget? status;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: AppSpacing.s);
    final before = [
      topBar,
      if (scoreboard case final scoreboard?) ...[gap, scoreboard],
      if (status case final status?) ...[gap, status],
      gap,
    ];
    const padding = EdgeInsets.symmetric(
      horizontal: _sideMargin,
      vertical: AppSpacing.s,
    );
    // Each part (drawing, word, keys…) keeps its own screen-reader node.
    return Semantics(
      explicitChildNodes: true,
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          padding: padding,
          child: FillColumn(
            fillIndex: before.length,
            minFillHeight: _minDrawingHeight,
            height: constraints.maxHeight - padding.vertical,
            children: [
              ...before,
              Center(child: drawing),
              gap,
              board,
            ],
          ),
        ),
      ),
    );
  }
}
