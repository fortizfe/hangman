import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/motion_tokens.dart';

/// One underlined slot per letter; revealed letters fade in. Screen readers
/// hear the whole word at once ("O, blank, O").
class WordSlots extends StatelessWidget {
  const WordSlots({super.key, required this.slots});

  static const double _gap = 6;
  static const double _maxSlotWidth = 44;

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
                Container(
                  width: width,
                  height: width * 1.25,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: palette.ink, width: 3),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: AnimatedSwitcher(
                    duration: fade,
                    child: FittedBox(
                      key: ValueKey(slots[i]),
                      child: Text(
                        slots[i]?.toUpperCase() ?? '',
                        style: theme.textTheme.headlineSmall,
                      ),
                    ),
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
