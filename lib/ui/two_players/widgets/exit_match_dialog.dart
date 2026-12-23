import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_shape.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/block_button.dart';
import '../../core/widgets/block_panel.dart';

/// "Leave the game? The score will be lost." A Bloques card on every
/// platform: "Keep playing" is the main block and starts with the focus.
/// The dialog route traps the focus and gives it back when it closes.
class ExitMatchDialog extends StatelessWidget {
  const ExitMatchDialog({super.key});

  static const double _maxWidth = 400;

  /// Room for both buttons side by side.
  static const double _maxShortWidth = 520;

  /// True when the players confirm they want to leave.
  static Future<bool> show(BuildContext context) async =>
      await showDialog<bool>(
        context: context,
        builder: (_) => const ExitMatchDialog(),
      ) ??
      false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    // A phone in landscape: the two buttons side by side, as in the match
    // over, so the dialog fits without scrolling.
    final short = MediaQuery.sizeOf(context).height < AppSpacing.shortHeight;
    final keepPlaying = BlockButton(
      color: palette.accent,
      icon: Icons.play_arrow_rounded,
      label: Text(l10n.keepPlaying),
      onPressed: () => Navigator.of(context).pop(false),
      autofocus: true,
    );
    final exit = BlockButton.secondary(
      icon: Icons.logout_rounded,
      label: Text(l10n.exit),
      onPressed: () => Navigator.of(context).pop(true),
    );
    return Dialog(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: short ? _maxShortWidth : _maxWidth,
        ),
        child: BlockPanel(
          color: palette.surface,
          radius: AppShape.of(context).radiusButton,
          padding: const EdgeInsets.all(AppSpacing.l),
          child: SingleChildScrollView(
            padding: AppShape.of(context).shadowRoom,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Semantics(
                  header: true,
                  child: Text(
                    l10n.exitMatchTitle,
                    style: theme.textTheme.headlineSmall,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: AppSpacing.s),
                Text(
                  l10n.exitMatchBody,
                  style: theme.textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppSpacing.l),
                if (short)
                  Row(
                    spacing: AppSpacing.m,
                    children: [
                      Expanded(child: keepPlaying),
                      Expanded(child: exit),
                    ],
                  )
                else ...[
                  keepPlaying,
                  const SizedBox(height: AppSpacing.m),
                  exit,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
