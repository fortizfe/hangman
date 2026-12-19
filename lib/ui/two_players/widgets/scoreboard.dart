import 'package:material_ui/material_ui.dart';

import '../../../domain/models/player_slot.dart';
import '../../../domain/models/two_player_match.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';
import 'player_name.dart';
import 'score_card.dart';

/// Both players' points, the target and who guesses now ([showGuesser]).
class Scoreboard extends StatelessWidget {
  const Scoreboard({super.key, required this.match, this.showGuesser = true});

  final TwoPlayerMatch match;
  final bool showGuesser;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final player in PlayerSlot.values) ...[
              if (player == PlayerSlot.second)
                const SizedBox(width: AppSpacing.s),
              Expanded(
                child: ScoreCard(
                  name: playerName(l10n, match, player),
                  score: match.score(player),
                  guessing: showGuesser && match.guesser == player,
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.playingTo(match.target),
          style: Theme.of(context).textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
