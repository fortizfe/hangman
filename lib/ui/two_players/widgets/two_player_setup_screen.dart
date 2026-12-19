import 'package:material_ui/material_ui.dart';

import '../../../domain/models/two_player_match.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/back_text_button.dart';
import '../../core/widgets/kawaii_button.dart';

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
  static const double _maxWidth = 480;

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
      textCapitalization: TextCapitalization.words,
      textInputAction: number == 1
          ? TextInputAction.next
          : TextInputAction.done,
      onSubmitted: number == 1 ? null : (_) => _start(),
      decoration: InputDecoration(labelText: l10n.playerNameLabel(number)),
    );

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.l),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _maxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: BackTextButton(
                      label: l10n.back,
                      onPressed: widget.onBack,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.m),
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.setupTitle,
                      style: theme.textTheme.displaySmall,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  nameField(1, _firstName),
                  const SizedBox(height: AppSpacing.m),
                  nameField(2, _secondName),
                  const SizedBox(height: AppSpacing.l),
                  Text(l10n.playTo, style: theme.textTheme.titleMedium),
                  const SizedBox(height: AppSpacing.s),
                  Semantics(
                    label: l10n.playTo,
                    child: SegmentedButton<int>(
                      showSelectedIcon: false,
                      segments: [
                        for (final target in TwoPlayerMatch.targets)
                          ButtonSegment(
                            value: target,
                            label: Text(l10n.points(target)),
                          ),
                      ],
                      selected: {_target},
                      onSelectionChanged: (selection) =>
                          setState(() => _target = selection.single),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  KawaiiButton(
                    color: palette.mint,
                    icon: Icons.play_arrow_rounded,
                    label: Text(l10n.start),
                    onPressed: _start,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
