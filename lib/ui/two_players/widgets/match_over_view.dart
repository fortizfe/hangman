import 'package:material_ui/material_ui.dart';

import '../../../domain/models/two_player_match.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/kawaii_button.dart';
import 'centered_phase.dart';
import 'confetti.dart';
import 'scoreboard.dart';

/// The winner, the final score, confetti, "Rematch" (focused) and "Menu".
class MatchOverView extends StatefulWidget {
  const MatchOverView({
    super.key,
    required this.match,
    required this.winnerName,
    required this.lastWord,
    required this.onRematch,
    required this.onMenu,
  });

  final TwoPlayerMatch match;
  final String winnerName;

  /// The word of the round that decided the match, shown so nobody loses
  /// without seeing it.
  final String lastWord;
  final VoidCallback onRematch;
  final VoidCallback onMenu;

  @override
  State<MatchOverView> createState() => _MatchOverViewState();
}

class _MatchOverViewState extends State<MatchOverView> {
  final _rematchFocus = FocusNode(debugLabel: 'rematch');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _rematchFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _rematchFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    return Stack(
      children: [
        const Positioned.fill(child: Confetti()),
        CenteredPhase(
          topBar: const AppTopBar(),
          children: [
            ExcludeSemantics(
              child: Icon(
                Icons.emoji_events_rounded,
                size: 96,
                color: palette.sunflower,
              ),
            ),
            Semantics(
              header: true,
              child: Text(
                l10n.winner(widget.winnerName),
                style: theme.textTheme.displaySmall,
                textAlign: TextAlign.center,
              ),
            ),
            Text(
              l10n.theWordWas(widget.lastWord),
              style: theme.textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.l),
            Scoreboard(match: widget.match, showGuesser: false),
            const SizedBox(height: AppSpacing.xl),
            KawaiiButton(
              color: palette.mint,
              icon: Icons.replay_rounded,
              label: Text(l10n.rematch),
              onPressed: widget.onRematch,
              focusNode: _rematchFocus,
            ),
            const SizedBox(height: AppSpacing.m),
            KawaiiButton(
              color: palette.sunflower,
              icon: Icons.home_rounded,
              label: Text(l10n.menu),
              onPressed: widget.onMenu,
            ),
          ],
        ),
      ],
    );
  }
}
