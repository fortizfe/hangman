import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';

/// One player's name and points; the one guessing now wears a badge (icon
/// and word, never colour alone).
class ScoreCard extends StatelessWidget {
  const ScoreCard({
    super.key,
    required this.name,
    required this.score,
    required this.guessing,
  });

  final String name;
  final int score;
  final bool guessing;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    final label = l10n.scoreOf(name, score);
    return Semantics(
      label: guessing ? '$label, ${l10n.guessingNow}' : label,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.s),
        decoration: BoxDecoration(
          color: guessing ? palette.sunflower : palette.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusControl),
          border: Border.all(
            color: palette.outline,
            width: AppSpacing.outlineWidth,
          ),
        ),
        child: Column(
          children: [
            Text(
              name,
              style: theme.textTheme.titleMedium?.copyWith(
                color: guessing ? palette.onPiece : palette.ink,
              ),
              textAlign: TextAlign.center,
            ),
            Text(
              '$score',
              style: theme.textTheme.headlineSmall?.copyWith(
                color: guessing ? palette.onPiece : palette.ink,
              ),
            ),
            if (guessing)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.search_rounded, size: 18, color: palette.onPiece),
                  const SizedBox(width: AppSpacing.xs),
                  Flexible(
                    child: Text(
                      l10n.guessingNow,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: palette.onPiece,
                      ),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
