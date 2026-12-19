import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';

/// "5 misses left", with a heart.
class MissesLeft extends StatelessWidget {
  const MissesLeft({super.key, required this.remaining});

  final int remaining;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>()!;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.favorite_rounded, color: palette.tomato),
        const SizedBox(width: AppSpacing.xs),
        Flexible(
          child: Text(
            AppLocalizations.of(context).missesLeft(remaining),
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
          ),
        ),
      ],
    );
  }
}
