import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/pressable.dart';

/// The two big "1 player" / "2 players" buttons, stacked and stretched.
class ModeButtons extends StatelessWidget {
  const ModeButtons({
    super.key,
    required this.onOnePlayer,
    required this.onTwoPlayers,
  });

  static const onePlayerKey = ValueKey('mode-one-player');
  static const twoPlayersKey = ValueKey('mode-two-players');

  final VoidCallback onOnePlayer;
  final VoidCallback onTwoPlayers;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = Theme.of(context).extension<AppPalette>()!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Pressable(
          child: FilledButton.icon(
            key: onePlayerKey,
            onPressed: onOnePlayer,
            icon: const Icon(Icons.person_rounded),
            label: Text(l10n.onePlayer),
          ),
        ),
        const SizedBox(height: AppSpacing.m),
        Pressable(
          child: FilledButton.icon(
            key: twoPlayersKey,
            onPressed: onTwoPlayers,
            style: ButtonStyle(
              backgroundColor: WidgetStatePropertyAll(palette.mint),
            ),
            icon: const Icon(Icons.people_rounded),
            label: Text(l10n.twoPlayers),
          ),
        ),
      ],
    );
  }
}
