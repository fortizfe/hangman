import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'fill_column.dart';
import 'letter_key.dart';
import 'letter_keyboard.dart';

/// Narrow windows: one column — top bar, scoreboard (if any), [status], the
/// drawing in the room that is left, and the board. It fills the screen
/// without scrolling when everything fits. Below [AppSpacing.tallHeight] it
/// tightens: 4 px gaps and the scoreboard in one row. When it still doesn't
/// fit (below 360×540, enlarged text) the drawing keeps a minimum height and
/// the column scrolls, so no key is ever cut off.
class GameCompactLayout extends StatelessWidget {
  const GameCompactLayout({
    super.key,
    required this.topBar,
    required this.drawing,
    required this.board,
    this.scoreboard,
    this.status,
  });

  static const double _minDrawingHeight = 112;

  /// Side margin: 12 px, so 7 keys of 48 px fit across an iPhone 16.
  static const double _sideMargin = AppSpacing.s + AppSpacing.xs;

  /// On phones narrower than 372 px, 6 px so 7 keys of 48 px still fit.
  static const double _narrowSideMargin = 6;
  static const double _sevenKeys =
      7 * LetterKey.minSize + 6 * LetterKeyboard.minGap;

  final Widget topBar;
  final Widget drawing;
  final Widget board;

  /// Built in one row when the window is short.
  final Widget Function(bool oneRow)? scoreboard;
  final Widget? status;

  @override
  Widget build(BuildContext context) {
    // Each part (drawing, word, keys…) keeps its own screen-reader node.
    return Semantics(
      explicitChildNodes: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final tight = constraints.maxHeight < AppSpacing.tallHeight;
          final space = tight ? AppSpacing.xs : AppSpacing.s;
          final gap = SizedBox(height: space);
          final before = [
            topBar,
            if (scoreboard case final scoreboard?) ...[gap, scoreboard(tight)],
            if (status case final status?) ...[gap, status],
            gap,
          ];
          final padding = EdgeInsets.symmetric(
            horizontal: constraints.maxWidth - 2 * _sideMargin < _sevenKeys
                ? _narrowSideMargin
                : _sideMargin,
            vertical: space,
          );
          return SingleChildScrollView(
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
          );
        },
      ),
    );
  }
}
