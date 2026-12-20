import 'package:material_ui/material_ui.dart';

import '../../../domain/models/alphabet.dart';
import '../../../domain/models/letter_state.dart';
import '../theme/app_spacing.dart';
import 'letter_key.dart';

/// Alphabetical on-screen keyboard: a grid of as many columns as fit keys of
/// at least [LetterKey.minSize] at least [minGap] apart (7 on any phone of
/// 360 px or more, up to [maxColumns]), every row centred. Keys grow up to
/// [maxKeySize] and the gap up to [gap] when there is room.
class LetterKeyboard extends StatelessWidget {
  const LetterKeyboard({
    super.key,
    required this.languageCode,
    required this.stateOf,
    required this.onLetter,
    this.maxKeySize = LetterKey.maxSize,
  });

  static const double gap = AppSpacing.xs;
  static const double minGap = 2;
  static const int maxColumns = 9;

  final String languageCode;
  final LetterState Function(String letter) stateOf;
  final ValueChanged<String> onLetter;

  /// Short windows pass [LetterKey.minSize] so the board stays low.
  final double maxKeySize;

  @override
  Widget build(BuildContext context) {
    final letters = alphabetFor(languageCode);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = ((width + minGap) / (LetterKey.minSize + minGap))
            .floor()
            .clamp(1, maxColumns);
        final spacing = columns == 1
            ? gap
            : ((width - LetterKey.minSize * columns) / (columns - 1)).clamp(
                minGap,
                gap,
              );
        // Floored so rounding never makes a row wider than the board.
        final size = ((width - spacing * (columns - 1)) / columns)
            .floorToDouble()
            .clamp(LetterKey.minSize, maxKeySize);
        return Column(
          mainAxisSize: MainAxisSize.min,
          spacing: spacing,
          children: [
            for (var start = 0; start < letters.length; start += columns)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: spacing,
                children: [
                  for (final letter in letters.skip(start).take(columns))
                    LetterKey(
                      letter: letter,
                      state: stateOf(letter),
                      size: size,
                      onPressed: () => onLetter(letter),
                    ),
                ],
              ),
          ],
        );
      },
    );
  }
}
