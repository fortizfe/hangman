import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'fill_column.dart';
import 'letter_key.dart';
import 'letter_keyboard.dart';
import '../theme/app_shape.dart';

/// Wide windows: scoreboard (if any) and drawing on the left third, [status]
/// and the board on the right two thirds. [short] windows (a phone in
/// landscape) tighten margins and gaps so it all fits, and widen the board to
/// at least [_minShortBoardWidth] so the keys fit in 3 rows. When the side
/// doesn't fit (enlarged text) the drawing keeps a minimum height and the
/// side scrolls, like the compact column.
class GameExpandedLayout extends StatelessWidget {
  const GameExpandedLayout({
    super.key,
    required this.short,
    required this.topBar,
    required this.drawing,
    required this.board,
    this.scoreboard,
    this.status,
  });

  static const double _maxWidth = 1100;
  static const double _drawingMaxHeight = 420;

  /// 9 keys of 48 px, 2 px apart: 3 rows for 26 or 27 letters.
  static const double _minShortBoardWidth =
      9 * LetterKey.minSize + 8 * LetterKeyboard.minGap;

  /// A phone in landscape: decided by the round view, which also moves the
  /// misses left into the bar and keeps the keys at 48 px.
  final bool short;
  final Widget topBar;
  final Widget drawing;
  final Widget board;
  final Widget? scoreboard;
  final Widget? status;

  @override
  Widget build(BuildContext context) {
    final gap = short ? AppSpacing.s : AppSpacing.xl;
    return Semantics(
      explicitChildNodes: true,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: _maxWidth),
          child: Padding(
            padding: EdgeInsets.all(gap),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                topBar,
                if (short) const SizedBox(height: AppSpacing.s),
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final share = (constraints.maxWidth - gap) * 2 / 3;
                      // The keys keep their width beside the shadow's room.
                      final least =
                          _minShortBoardWidth +
                          AppShape.of(context).shadowRoom.right;
                      final boardWidth = short && share < least ? least : share;
                      return Row(
                        children: [
                          Expanded(child: _side(gap)),
                          SizedBox(width: gap),
                          SizedBox(width: boardWidth, child: _board(context)),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _side(double gap) {
    final children = [
      if (scoreboard case final scoreboard?) ...[
        scoreboard,
        SizedBox(height: gap),
      ],
      Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxHeight: _drawingMaxHeight),
          child: drawing,
        ),
      ),
    ];
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: AppShape.of(context).shadowRoom,
        child: FillColumn(
          fillIndex: children.length - 1,
          minFillHeight: AppSpacing.minSideDrawingHeight,
          height: constraints.maxHeight,
          children: children,
        ),
      ),
    );
  }

  Widget _board(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: AppShape.of(context).shadowRoom,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (status case final status?) ...[
              status,
              const SizedBox(height: AppSpacing.s),
            ],
            board,
          ],
        ),
      ),
    );
  }
}
