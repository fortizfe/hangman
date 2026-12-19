import 'package:material_ui/material_ui.dart';

import '../../../domain/models/alphabet.dart';
import '../../../domain/models/letter_state.dart';
import '../theme/app_spacing.dart';
import 'letter_key.dart';

/// Alphabetical on-screen keyboard: a grid of as many columns as fit keys of
/// at least [LetterKey.minSize] (7 on an iPhone 16, 6 on narrower phones, up
/// to [maxColumns]), every row centred.
class LetterKeyboard extends StatelessWidget {
  const LetterKeyboard({
    super.key,
    required this.languageCode,
    required this.stateOf,
    required this.onLetter,
  });

  static const double gap = AppSpacing.xs;
  static const int maxColumns = 9;

  final String languageCode;
  final LetterState Function(String letter) stateOf;
  final ValueChanged<String> onLetter;

  @override
  Widget build(BuildContext context) {
    final letters = alphabetFor(languageCode);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = ((width + gap) / (LetterKey.minSize + gap))
            .floor()
            .clamp(1, maxColumns);
        // Floored so rounding never makes a row wider than the board.
        final size = ((width - gap * (columns - 1)) / columns)
            .floorToDouble()
            .clamp(LetterKey.minSize, LetterKey.maxSize);
        return Column(
          mainAxisSize: MainAxisSize.min,
          spacing: gap,
          children: [
            for (var start = 0; start < letters.length; start += columns)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: gap,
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
