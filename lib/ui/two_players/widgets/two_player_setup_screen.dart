import 'package:material_ui/material_ui.dart';

import '../../../domain/models/two_player_match.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/back_text_button.dart';
import '../../core/widgets/block_button.dart';
import '../../core/widgets/block_choice.dart';
import '../../core/widgets/window_height.dart';
import '../../core/widgets/screen_scaffold.dart';
import 'centered_phase.dart';

/// Optional names and the points to win, before a two-player game.
class TwoPlayerSetupScreen extends StatefulWidget {
  const TwoPlayerSetupScreen({
    super.key,
    required this.onStart,
    required this.onBack,
  });

  final ValueChanged<TwoPlayerMatch> onStart;
  final VoidCallback onBack;

  @override
  State<TwoPlayerSetupScreen> createState() => _TwoPlayerSetupScreenState();
}

class _TwoPlayerSetupScreenState extends State<TwoPlayerSetupScreen> {
  /// Up to this text scale the points and Start share a row.
  static const double _maxRowTextScale = 1.3;

  final _firstName = TextEditingController();
  final _secondName = TextEditingController();
  int _target = TwoPlayerMatch.defaultTarget;

  @override
  void dispose() {
    _firstName.dispose();
    _secondName.dispose();
    super.dispose();
  }

  void _start() => widget.onStart(
    TwoPlayerMatch(
      firstName: _firstName.text,
      secondName: _secondName.text,
      target: _target,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;

    Widget nameField(int number, TextEditingController controller) => TextField(
      controller: controller,
      autofocus: number == 1,
      maxLength: TwoPlayerMatch.maxNameLength,
      // Children's names stay in memory only: no browser form history.
      autofillHints: null,
      textCapitalization: TextCapitalization.words,
      textInputAction: number == 1
          ? TextInputAction.next
          : TextInputAction.done,
      onSubmitted: number == 1 ? null : (_) => _start(),
      decoration: InputDecoration(labelText: l10n.playerNameLabel(number)),
    );

    // A phone in landscape: names side by side, points beside Start. Larger
    // text goes back to the stacked column (with scroll), where Start keeps
    // the full width.
    final size = MediaQuery.sizeOf(context);
    final wide =
        size.width >= AppSpacing.compactBreakpoint &&
        size.height < AppSpacing.shortHeight &&
        MediaQuery.textScalerOf(context).scale(1) <= _maxRowTextScale;
    // A short phone in portrait: a smaller title and gaps, so it all fits.
    final small = wide || isTightWindow(context);
    final gap = small ? AppSpacing.m : AppSpacing.xl;
    final points = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.playTo, style: theme.textTheme.titleMedium),
        const SizedBox(height: AppSpacing.s),
        BlockChoice<int>(
          label: l10n.playTo,
          options: [
            for (final target in TwoPlayerMatch.targets)
              (target, l10n.points(target)),
          ],
          selected: _target,
          onSelected: (target) => setState(() => _target = target),
        ),
      ],
    );
    final start = BlockButton(
      color: palette.mint,
      icon: Icons.play_arrow_rounded,
      label: Text(l10n.start),
      onPressed: _start,
    );

    return ScreenScaffold(
      body: CenteredPhase(
        maxWidth: wide
            ? AppSpacing.maxContentWidth
            : CenteredPhase.defaultMaxWidth,
        topBar: AppTopBar(
          leading: BackTextButton(label: l10n.back, onPressed: widget.onBack),
        ),
        children: [
          Semantics(
            header: true,
            child: Text(
              l10n.setupTitle,
              style: small
                  ? theme.textTheme.headlineMedium
                  : theme.textTheme.displaySmall,
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: gap),
          if (wide) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.m,
              children: [
                Expanded(child: nameField(1, _firstName)),
                Expanded(child: nameField(2, _secondName)),
              ],
            ),
            const SizedBox(height: AppSpacing.s),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              spacing: AppSpacing.l,
              children: [
                points,
                Expanded(child: start),
              ],
            ),
          ] else ...[
            nameField(1, _firstName),
            const SizedBox(height: AppSpacing.m),
            nameField(2, _secondName),
            const SizedBox(height: AppSpacing.l),
            points,
            SizedBox(height: gap),
            start,
          ],
        ],
      ),
    );
  }
}
