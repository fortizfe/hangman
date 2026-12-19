import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_spacing.dart';
import 'sound_scope.dart';

/// Speaker button that mutes or unmutes every sound effect.
///
/// Screen readers hear the state as the label and the action as the hint,
/// e.g. "Sonido activado, botón, Silenciar".
class SoundToggleButton extends StatelessWidget {
  const SoundToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final sounds = SoundScope.of(context);
    return ListenableBuilder(
      listenable: sounds,
      builder: (context, _) {
        final muted = sounds.muted;
        final action = muted ? l10n.unmute : l10n.mute;
        return Semantics(
          button: true,
          label: muted ? l10n.soundOff : l10n.soundOn,
          hint: action,
          onTap: sounds.toggle,
          excludeSemantics: true,
          child: IconButton(
            tooltip: action,
            onPressed: sounds.toggle,
            // Desktop themes shrink icon buttons to 40; keep 48 everywhere.
            constraints: const BoxConstraints(
              minWidth: AppSpacing.xxl,
              minHeight: AppSpacing.xxl,
            ),
            icon: Icon(
              muted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
            ),
          ),
        );
      },
    );
  }
}
