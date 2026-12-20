import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/block_panel.dart';

/// One player's name and points; the one guessing now wears a badge (icon
/// and word, never colour alone). [compact] puts it all on one line for short
/// windows: the badge keeps its icon and screen readers still hear the word.
class ScoreCard extends StatelessWidget {
  const ScoreCard({
    super.key,
    required this.name,
    required this.score,
    required this.guessing,
    this.compact = false,
  });

  final String name;
  final int score;
  final bool guessing;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    final label = l10n.scoreOf(name, score);
    final ink = guessing ? palette.onPiece : palette.ink;
    return Semantics(
      label: guessing ? '$label, ${l10n.guessingNow}' : label,
      excludeSemantics: true,
      child: BlockPanel(
        color: guessing ? palette.sunflower : palette.surface,
        padding: compact
            ? const EdgeInsets.symmetric(
                horizontal: AppSpacing.s,
                vertical: AppSpacing.xs,
              )
            : const EdgeInsets.all(AppSpacing.s),
        child: compact
            ? _oneLine(theme, ink, palette)
            : _stacked(theme, ink, l10n, palette),
      ),
    );
  }

  Widget _stacked(
    ThemeData theme,
    Color ink,
    AppLocalizations l10n,
    AppPalette palette,
  ) {
    return Column(
      children: [
        Text(
          name,
          style: theme.textTheme.titleMedium?.copyWith(color: ink),
          textAlign: TextAlign.center,
        ),
        Text(
          '$score',
          style: theme.textTheme.headlineSmall?.copyWith(color: ink),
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
    );
  }

  Widget _oneLine(ThemeData theme, Color ink, AppPalette palette) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: AppSpacing.xs,
      children: [
        if (guessing) Icon(Icons.search_rounded, size: 18, color: ink),
        Flexible(
          child: Text(
            name,
            style: theme.textTheme.titleMedium?.copyWith(color: ink),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Text('$score', style: theme.textTheme.titleLarge?.copyWith(color: ink)),
      ],
    );
  }
}
