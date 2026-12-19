import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Narrow windows: one column that fills the screen without scrolling — top
/// bar, scoreboard (if any), [status], the drawing in the room that is left,
/// and the board. With enlarged text or a short window it scrolls instead and
/// the drawing keeps a fixed height.
class GameCompactLayout extends StatelessWidget {
  const GameCompactLayout({
    super.key,
    required this.topBar,
    required this.drawing,
    required this.board,
    this.scoreboard,
    this.status,
  });

  /// Up to this text scale the game fits; beyond it, it scrolls.
  static const double _maxFillTextScale = 1.3;
  static const double _scrollingDrawingHeight = 190;

  /// Side margin: 12 px, so 7 keys of 48 px fit across an iPhone 16.
  static const double _sideMargin = AppSpacing.s + AppSpacing.xs;

  final Widget topBar;
  final Widget drawing;
  final Widget board;
  final Widget? scoreboard;
  final Widget? status;

  @override
  Widget build(BuildContext context) {
    final fills =
        MediaQuery.textScalerOf(context).scale(1) <= _maxFillTextScale &&
        MediaQuery.sizeOf(context).height >= AppSpacing.shortHeight;
    final centredDrawing = Center(child: drawing);
    final column = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        topBar,
        if (scoreboard case final scoreboard?) ...[
          const SizedBox(height: AppSpacing.s),
          scoreboard,
        ],
        if (status case final status?) ...[
          const SizedBox(height: AppSpacing.s),
          status,
        ],
        const SizedBox(height: AppSpacing.s),
        if (fills)
          Expanded(child: centredDrawing)
        else
          SizedBox(height: _scrollingDrawingHeight, child: centredDrawing),
        const SizedBox(height: AppSpacing.s),
        board,
      ],
    );
    const padding = EdgeInsets.symmetric(
      horizontal: _sideMargin,
      vertical: AppSpacing.s,
    );
    // Each part (drawing, word, keys…) keeps its own screen-reader node, as
    // the scroll view gave them before.
    return Semantics(
      explicitChildNodes: true,
      child: fills
          ? Padding(padding: padding, child: column)
          : SingleChildScrollView(padding: padding, child: column),
    );
  }
}
