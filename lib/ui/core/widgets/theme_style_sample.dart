import 'package:material_ui/material_ui.dart';

import '../../../domain/models/letter_state.dart';
import '../theme/app_theme_style.dart';
import 'letter_key.dart';

/// A small keyboard key painted with [style], in light or dark like the app
/// is now, so the player sees what that theme looks like before picking it.
/// Decorative: no focus, no touch, nothing for screen readers.
class ThemeStyleSample extends StatelessWidget {
  const ThemeStyleSample({super.key, required this.style});

  final AppThemeStyle style;

  static const double size = 32;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.brightnessOf(context) == Brightness.dark
        ? style.dark()
        : style.light();
    return ExcludeSemantics(
      child: ExcludeFocus(
        child: IgnorePointer(
          child: Theme(
            data: theme,
            child: LetterKey(
              letter: 'A',
              state: LetterState.untried,
              onPressed: () {},
              size: size,
            ),
          ),
        ),
      ),
    );
  }
}
