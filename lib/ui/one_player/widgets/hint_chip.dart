import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_shape.dart';
import '../../core/theme/app_spacing.dart';

/// The word's category, shown as a hint in easy and medium.
class HintChip extends StatelessWidget {
  const HintChip({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>()!;
    final shape = AppShape.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.m,
        vertical: AppSpacing.s,
      ),
      decoration: BoxDecoration(
        color: palette.surface,
        border: Border.all(color: palette.outline, width: shape.outlineWidth),
        borderRadius: BorderRadius.circular(shape.radiusControl),
      ),
      child: Text(
        AppLocalizations.of(context).hint(category),
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(color: palette.ink),
        textAlign: TextAlign.center,
      ),
    );
  }
}
