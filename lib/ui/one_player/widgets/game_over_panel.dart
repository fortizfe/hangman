import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/block_button.dart';

/// Win or (kind) loss: the word, "Another word" (focused) and "Menu" —
/// stacked, or side by side in a short window (a phone in landscape).
class GameOverPanel extends StatelessWidget {
  const GameOverPanel({
    super.key,
    required this.won,
    required this.word,
    required this.onAnotherWord,
    required this.onMenu,
    required this.anotherWordFocusNode,
  });

  final bool won;
  final String word;
  final VoidCallback onAnotherWord;
  final VoidCallback onMenu;
  final FocusNode anotherWordFocusNode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    final short = MediaQuery.sizeOf(context).height < AppSpacing.shortHeight;
    final another = BlockButton(
      color: palette.accent,
      icon: Icons.refresh_rounded,
      label: Text(l10n.anotherWord),
      onPressed: onAnotherWord,
      focusNode: anotherWordFocusNode,
    );
    final menu = BlockButton.secondary(
      icon: Icons.home_rounded,
      label: Text(l10n.menu),
      onPressed: onMenu,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            won ? l10n.youWon : l10n.youLost,
            style: short
                ? theme.textTheme.headlineMedium
                : theme.textTheme.displaySmall,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        Text(
          l10n.theWordWas(word.toUpperCase()),
          style: theme.textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: short ? AppSpacing.m : AppSpacing.l),
        if (short)
          Row(
            spacing: AppSpacing.m,
            children: [
              Expanded(child: another),
              Expanded(child: menu),
            ],
          )
        else ...[
          another,
          const SizedBox(height: AppSpacing.m),
          menu,
        ],
      ],
    );
  }
}
