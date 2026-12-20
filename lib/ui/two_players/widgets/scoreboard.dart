import 'package:material_ui/material_ui.dart';

import '../../../domain/models/player_slot.dart';
import '../../../domain/models/two_player_match.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import 'player_name.dart';
import 'score_card.dart';

/// Both players' points, the target and who guesses now ([showGuesser]).
/// [oneRow] fits it all on one line for short windows: card, target, card.
class Scoreboard extends StatelessWidget {
  const Scoreboard({
    super.key,
    required this.match,
    this.showGuesser = true,
    this.oneRow = false,
  });

  final TwoPlayerMatch match;
  final bool showGuesser;
  final bool oneRow;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    Widget card(PlayerSlot player) => ScoreCard(
      name: playerName(l10n, match, player),
      score: match.score(player),
      guessing: showGuesser && match.guesser == player,
      compact: oneRow,
    );
    final target = Text(
      l10n.playingTo(match.target),
      style: Theme.of(context).textTheme.bodyMedium,
      textAlign: TextAlign.center,
    );
    if (oneRow) {
      return Row(
        spacing: AppSpacing.s,
        children: [
          Expanded(child: card(PlayerSlot.first)),
          target,
          Expanded(child: card(PlayerSlot.second)),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final player in PlayerSlot.values) ...[
              if (player == PlayerSlot.second)
                const SizedBox(width: AppSpacing.s),
              Expanded(child: card(player)),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        target,
      ],
    );
  }
}
