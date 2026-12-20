import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';

/// "5 misses left" and a row of [total] dots, one per miss allowed: the
/// [remaining] ones filled, the used ones hollow. The text carries the
/// information; the dots are decoration and screen readers skip them.
/// [stacked] puts the dots above the text, to sit narrow in the top bar.
class MissesLeft extends StatelessWidget {
  const MissesLeft({
    super.key,
    required this.remaining,
    required this.total,
    this.stacked = false,
  });

  static const double _dot = 12;
  static const double _dotBorder = 2;

  final int remaining;
  final int total;
  final bool stacked;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<AppPalette>()!;
    final children = [
      ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.xs,
          children: [
            for (var i = 0; i < total; i++)
              SizedBox.square(
                dimension: _dot,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < remaining ? palette.tomato : null,
                    border: Border.all(
                      color: palette.outline,
                      width: _dotBorder,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      Text(
        AppLocalizations.of(context).missesLeft(remaining),
        style: Theme.of(context).textTheme.titleMedium
            ?.copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
      ),
    ];
    if (stacked) {
      return Column(mainAxisSize: MainAxisSize.min, children: children);
    }
    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.s,
      runSpacing: AppSpacing.xs,
      children: children,
    );
  }
}
