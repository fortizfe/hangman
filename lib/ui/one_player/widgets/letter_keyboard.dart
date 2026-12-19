import 'package:material_ui/material_ui.dart';

import '../../../domain/models/alphabet.dart';
import '../../../domain/models/letter_state.dart';
import '../../core/theme/app_spacing.dart';
import 'letter_key.dart';

/// Alphabetical on-screen keyboard; rows wrap to the available width.
class LetterKeyboard extends StatelessWidget {
  const LetterKeyboard({
    super.key,
    required this.languageCode,
    required this.stateOf,
    required this.onLetter,
  });

  final String languageCode;
  final LetterState Function(String letter) stateOf;
  final ValueChanged<String> onLetter;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: AppSpacing.s - 2,
      runSpacing: AppSpacing.s - 2,
      children: [
        for (final letter in alphabetFor(languageCode))
          LetterKey(
            letter: letter,
            state: stateOf(letter),
            onPressed: () => onLetter(letter),
          ),
      ],
    );
  }
}
