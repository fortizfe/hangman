import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import 'misses_left.dart';

/// "Exit" on the left, misses left on the right.
class GameTopBar extends StatelessWidget {
  const GameTopBar({super.key, required this.onExit, this.remaining});

  final VoidCallback onExit;
  final int? remaining;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>()!;
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.m,
      children: [
        TextButton.icon(
          onPressed: onExit,
          style: TextButton.styleFrom(
            foregroundColor: palette.ink,
            minimumSize: const Size(48, 48),
          ),
          icon: const Icon(Icons.arrow_back_rounded),
          label: Text(AppLocalizations.of(context).exit),
        ),
        if (remaining != null) MissesLeft(remaining: remaining!),
      ],
    );
  }
}
