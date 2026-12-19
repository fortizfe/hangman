import 'package:material_ui/material_ui.dart';

import '../../../domain/models/letter_state.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/pressable.dart';

/// One keyboard letter. Once tried it is disabled and wears a ✓ or ✗ badge in
/// its corner (never colour alone), and screen readers hear its state.
class LetterKey extends StatelessWidget {
  const LetterKey({
    super.key,
    required this.letter,
    required this.state,
    required this.onPressed,
  });

  static const double size = 52;
  static const double _badgeSize = 20;
  static const double _badgeIconSize = 14;
  static const double _badgeOffset = 5;

  final String letter;
  final LetterState state;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final palette = Theme.of(context).extension<AppPalette>()!;
    final (background, foreground, mark, stateLabel) = switch (state) {
      LetterState.untried => (palette.surface, palette.ink, null, null),
      LetterState.hit => (
        palette.mint,
        palette.onPastel,
        Icons.check_rounded,
        l10n.keyHit,
      ),
      LetterState.miss => (
        palette.muted,
        palette.ink,
        Icons.close_rounded,
        l10n.keyMiss,
      ),
    };

    final button = SizedBox.square(
      dimension: size,
      child: FilledButton(
        onPressed: state == LetterState.untried ? onPressed : null,
        style: ButtonStyle(
          minimumSize: const WidgetStatePropertyAll(Size.square(size)),
          padding: const WidgetStatePropertyAll(EdgeInsets.zero),
          backgroundColor: WidgetStatePropertyAll(background),
          foregroundColor: WidgetStatePropertyAll(foreground),
          shape: const WidgetStatePropertyAll(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(AppSpacing.radiusControl),
              ),
            ),
          ),
          side: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.focused)
                ? BorderSide(color: palette.focusRing, width: 3)
                : BorderSide(color: palette.ink, width: 1.5),
          ),
        ),
        child: Text(letter),
      ),
    );

    if (mark == null) {
      return MergeSemantics(child: Pressable(child: button));
    }
    return MergeSemantics(
      child: Semantics(
        value: stateLabel,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            button,
            Positioned(
              top: -_badgeOffset,
              right: -_badgeOffset,
              child: Container(
                width: _badgeSize,
                height: _badgeSize,
                decoration: BoxDecoration(
                  color: palette.ink,
                  shape: BoxShape.circle,
                ),
                child: Icon(mark, size: _badgeIconSize, color: palette.surface),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
