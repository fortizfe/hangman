import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';
import 'letter_key.dart';
import 'letter_keyboard.dart';

/// Wide windows: scoreboard (if any) and drawing on the left third, [status]
/// and the board on the right two thirds. Short windows (a phone in
/// landscape) tighten margins and gaps so it all fits, and widen the board to
/// at least [_minShortBoardWidth] so the keys fit in 3 rows.
class GameExpandedLayout extends StatelessWidget {
  const GameExpandedLayout({
    super.key,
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

  final Widget topBar;
  final Widget drawing;
  final Widget board;
  final Widget? scoreboard;
  final Widget? status;

  @override
  Widget build(BuildContext context) {
    final short = MediaQuery.sizeOf(context).height < AppSpacing.shortHeight;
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
                      final boardWidth = short && share < _minShortBoardWidth
                          ? _minShortBoardWidth
                          : share;
                      return Row(
                        children: [
                          Expanded(child: _side(gap)),
                          SizedBox(width: gap),
                          SizedBox(width: boardWidth, child: _board()),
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
    return Column(
      children: [
        if (scoreboard case final scoreboard?) ...[
          scoreboard,
          SizedBox(height: gap),
        ],
        Expanded(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: _drawingMaxHeight),
              child: drawing,
            ),
          ),
        ),
      ],
    );
  }

  Widget _board() {
    return Center(
      child: SingleChildScrollView(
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
