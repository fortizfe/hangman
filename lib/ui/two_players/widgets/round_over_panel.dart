import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/kawaii_button.dart';

/// End of a word: who got the point, the word and "Next round".
class RoundOverPanel extends StatelessWidget {
  const RoundOverPanel({
    super.key,
    required this.guessed,
    required this.guesserName,
    required this.scorerName,
    required this.word,
    required this.onNextRound,
    required this.nextRoundFocusNode,
  });

  final bool guessed;
  final String guesserName;
  final String scorerName;
  final String word;
  final VoidCallback onNextRound;
  final FocusNode nextRoundFocusNode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            guessed
                ? l10n.guessedRound(guesserName)
                : l10n.missedRound(guesserName),
            style: theme.textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        Text(
          l10n.pointFor(scorerName),
          style: theme.textTheme.titleLarge,
          textAlign: TextAlign.center,
        ),
        Text(
          l10n.theWordWas(word.toUpperCase()),
          style: theme.textTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.l),
        KawaiiButton(
          color: theme.extension<AppPalette>()!.mint,
          icon: Icons.arrow_forward_rounded,
          label: Text(l10n.nextRound),
          onPressed: onNextRound,
          focusNode: nextRoundFocusNode,
        ),
      ],
    );
  }
}
