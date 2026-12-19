import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';

/// "Leave the game? The score will be lost." Focus starts on keep playing.
class ExitMatchDialog extends StatelessWidget {
  const ExitMatchDialog({super.key});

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
    return AlertDialog.adaptive(
      title: Text(l10n.exitMatchTitle),
      content: Text(l10n.exitMatchBody),
      actions: [
        TextButton(
          autofocus: true,
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(l10n.keepPlaying),
        ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.exit),
        ),
      ],
    );
  }
}
