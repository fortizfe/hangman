import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/kawaii_button.dart';

/// The two big "1 player" / "2 players" buttons, stacked and stretched.
/// Both wear the accent: they are equal choices.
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
        KawaiiButton(
          key: onePlayerKey,
          color: palette.accent,
          icon: Icons.person_rounded,
          label: Text(l10n.onePlayer),
          onPressed: onOnePlayer,
        ),
        const SizedBox(height: AppSpacing.m),
        KawaiiButton(
          key: twoPlayersKey,
          color: palette.accent,
          icon: Icons.people_rounded,
          label: Text(l10n.twoPlayers),
          onPressed: onTwoPlayers,
        ),
      ],
    );
  }
}
