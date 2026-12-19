import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/block_button.dart';
import '../../core/widgets/block_panel.dart';

/// "Leave the game? The score will be lost." A Bloques card on every
/// platform: "Keep playing" is the main block and starts with the focus.
/// The dialog route traps the focus and gives it back when it closes.
class ExitMatchDialog extends StatelessWidget {
  const ExitMatchDialog({super.key});

  static const double _maxWidth = 400;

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
    return Semantics(
      scopesRoute: true,
      namesRoute: true,
      explicitChildNodes: true,
      label: l10n.exitMatchTitle,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.l),
          child: Material(
            type: MaterialType.transparency,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              child: BlockPanel(
                color: palette.surface,
                radius: AppSpacing.radiusButton,
                padding: const EdgeInsets.all(AppSpacing.l),
                child: SingleChildScrollView(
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
                      BlockButton(
                        color: palette.accent,
                        icon: Icons.play_arrow_rounded,
                        label: Text(l10n.keepPlaying),
                        onPressed: () => Navigator.of(context).pop(false),
                        autofocus: true,
                      ),
                      const SizedBox(height: AppSpacing.m),
                      BlockButton.secondary(
                        icon: Icons.logout_rounded,
                        label: Text(l10n.exit),
                        onPressed: () => Navigator.of(context).pop(true),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
