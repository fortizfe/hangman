import 'package:material_ui/material_ui.dart';

import '../../../domain/models/difficulty.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/kawaii_button.dart';

/// Lets the child pick easy, medium or hard, each with its rules.
class DifficultyScreen extends StatelessWidget {
  const DifficultyScreen({
    super.key,
    required this.onSelected,
    required this.onBack,
  });

  static const double _maxWidth = 480;

  final ValueChanged<Difficulty> onSelected;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;

    String nameOf(Difficulty d) => switch (d) {
      Difficulty.easy => l10n.easy,
      Difficulty.medium => l10n.medium,
      Difficulty.hard => l10n.hard,
    };
    final colors = {
      Difficulty.easy: palette.mint,
      Difficulty.medium: palette.butter,
      Difficulty.hard: palette.pink,
    };
    const icons = {
      Difficulty.easy: Icons.star_border_rounded,
      Difficulty.medium: Icons.star_half_rounded,
      Difficulty.hard: Icons.star_rounded,
    };

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: onBack,
                      style: TextButton.styleFrom(
                        foregroundColor: palette.ink,
                        minimumSize: const Size(48, 48),
                      ),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: Text(l10n.back),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.chooseDifficulty,
                      style: theme.textTheme.displaySmall,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  for (final difficulty in Difficulty.values) ...[
                    KawaiiButton(
                      color: colors[difficulty]!,
                      icon: icons[difficulty]!,
                      onPressed: () => onSelected(difficulty),
                      label: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: AppSpacing.s,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(nameOf(difficulty)),
                            Text(
                              l10n.difficultyDetails(
                                difficulty.minLetters,
                                difficulty.maxLetters,
                                difficulty.maxMisses,
                              ),
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: palette.onPastel,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.m),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
