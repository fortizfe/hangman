import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/motion_tokens.dart';

/// One slot per letter, underlined with the drawing's round marker stroke;
/// revealed letters fade in. Screen readers hear the whole word at once
/// ("O, blank, O").
class WordSlots extends StatelessWidget {
  const WordSlots({super.key, required this.slots});

  static const double _gap = 8;
  static const double _maxSlotWidth = 56;
  static const double _stroke = 4;

  final List<String?> slots;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    final fade = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : MotionTokens.fade;
    final letters = [
      for (final slot in slots) slot?.toUpperCase() ?? l10n.blank,
    ];

    return Semantics(
      label: l10n.wordProgress(slots.length, letters.join(', ')),
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = math.min(
            _maxSlotWidth,
            (constraints.maxWidth - _gap * (slots.length - 1)) / slots.length,
          );
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < slots.length; i++) ...[
                if (i > 0) const SizedBox(width: _gap),
                SizedBox(
                  width: width,
                  height: width * 1.25,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: Center(
                          child: AnimatedSwitcher(
                            duration: fade,
                            child: FittedBox(
                              key: ValueKey(slots[i]),
                              child: Text(
                                slots[i]?.toUpperCase() ?? '',
                                style: theme.textTheme.headlineMedium,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(
                        height: _stroke,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: palette.ink,
                            borderRadius: BorderRadius.circular(_stroke / 2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
