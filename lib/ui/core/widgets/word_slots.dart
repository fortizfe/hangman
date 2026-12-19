import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_palette.dart';
import '../theme/app_spacing.dart';
import '../theme/motion_tokens.dart';

/// One slot per letter, underlined with the drawing's round marker stroke;
/// revealed letters fade in. At the end, [reveal] shows the whole word and
/// the letters that were not guessed sit in a filled, outlined slot (a
/// different shape, not just a colour). Screen readers hear the whole word at
/// once ("O, blank, O").
class WordSlots extends StatelessWidget {
  const WordSlots({super.key, required this.slots, this.reveal});

  /// Key of the filled slot of a letter that was not guessed.
  static ValueKey<String> missedKey(int index) =>
      ValueKey('missed-slot-$index');

  static const double _gap = 8;
  static const double _maxSlotWidth = 56;
  static const double _stroke = 4;

  final List<String?> slots;

  /// The whole word, once it is over.
  final List<String>? reveal;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    final fade = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : MotionTokens.fade;
    final shown = [
      for (var i = 0; i < slots.length; i++) slots[i] ?? reveal?[i],
    ];
    final letters = [
      for (final letter in shown) letter?.toUpperCase() ?? l10n.blank,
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
                  child: _slot(
                    context,
                    index: i,
                    letter: shown[i],
                    missed: slots[i] == null && reveal != null,
                    palette: palette,
                    fade: fade,
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _slot(
    BuildContext context, {
    required int index,
    required String? letter,
    required bool missed,
    required AppPalette palette,
    required Duration fade,
  }) {
    final text = Center(
      child: AnimatedSwitcher(
        duration: fade,
        child: FittedBox(
          key: ValueKey(letter),
          child: Text(
            letter?.toUpperCase() ?? '',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
        ),
      ),
    );
    if (missed) {
      return DecoratedBox(
        key: missedKey(index),
        decoration: BoxDecoration(
          color: palette.muted,
          border: Border.all(
            color: palette.outline,
            width: AppSpacing.outlineWidth,
          ),
          borderRadius: BorderRadius.circular(AppSpacing.radiusControl / 2),
        ),
        child: Padding(padding: const EdgeInsets.all(2), child: text),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(child: text),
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
    );
  }
}
