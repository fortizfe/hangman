import 'package:material_ui/material_ui.dart';

import '../../../domain/models/difficulty.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_shape.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/back_text_button.dart';
import '../../core/widgets/block_button.dart';
import '../../core/widgets/screen_scaffold.dart';

/// Lets the child pick easy, medium or hard, each with its rules: three
/// blocks stacked, or side by side in a wide, short window (a phone in
/// landscape) so they fit without scrolling.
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
      Difficulty.medium: palette.sunflower,
      Difficulty.hard: palette.tomato,
    };
    const icons = {
      Difficulty.easy: Icons.star_border_rounded,
      Difficulty.medium: Icons.star_half_rounded,
      Difficulty.hard: Icons.star_rounded,
    };

    final size = MediaQuery.sizeOf(context);
    final sideBySide =
        size.width >= AppSpacing.compactBreakpoint &&
        size.height < AppSpacing.shortHeight;
    final blocks = [
      for (final difficulty in Difficulty.values)
        BlockButton(
          color: colors[difficulty]!,
          icon: icons[difficulty]!,
          onPressed: () => onSelected(difficulty),
          label: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.s),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(nameOf(difficulty)),
                Text(
                  l10n.difficultyDetails(
                    difficulty.maxMisses,
                    difficulty.hint.name,
                  ),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: palette.onPiece,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
    ];

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.chooseDifficulty,
            style: sideBySide
                ? theme.textTheme.headlineMedium
                : theme.textTheme.displaySmall,
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: sideBySide ? AppSpacing.m : AppSpacing.xl),
        if (sideBySide)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: AppSpacing.m,
              children: [for (final block in blocks) Expanded(child: block)],
            ),
          )
        else
          for (final block in blocks) ...[
            block,
            const SizedBox(height: AppSpacing.m),
          ],
      ],
    );

    // The bar stays at the top; the title and blocks centre in the rest.
    return ScreenScaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(sideBySide ? AppSpacing.s : AppSpacing.l),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTopBar(
                leading: BackTextButton(label: l10n.back, onPressed: onBack),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: AppShape.of(context).shadowRoom.add(
                      const EdgeInsets.symmetric(vertical: AppSpacing.s),
                    ),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: sideBySide
                            ? AppSpacing.maxContentWidth
                            : _maxWidth,
                      ),
                      child: content,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
