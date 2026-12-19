import 'package:material_ui/material_ui.dart';

import '../theme/app_spacing.dart';

/// Wide windows: scoreboard (if any) and drawing on the left third, [status]
/// and the board on the right two thirds. Short windows (a phone in
/// landscape) tighten margins and gaps so it all fits.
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
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          children: [
                            if (scoreboard case final scoreboard?) ...[
                              scoreboard,
                              SizedBox(height: gap),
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
                      SizedBox(width: gap),
                      Expanded(
                        flex: 2,
                        child: Center(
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
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
