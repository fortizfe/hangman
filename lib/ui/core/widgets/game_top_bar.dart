import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_spacing.dart';
import 'back_text_button.dart';
import 'misses_left.dart';

/// "Exit" on the left, misses left on the right.
class GameTopBar extends StatelessWidget {
  const GameTopBar({super.key, required this.onExit, this.remaining});

  final VoidCallback onExit;
  final int? remaining;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.m,
      children: [
        BackTextButton(
          label: AppLocalizations.of(context).exit,
          onPressed: onExit,
        ),
        if (remaining != null) MissesLeft(remaining: remaining!),
      ],
    );
  }
}
