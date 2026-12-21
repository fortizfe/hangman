import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_shape.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/block_button.dart';
import '../../core/widgets/block_panel.dart';
import 'centered_phase.dart';

/// "Pass the device to Leo" between writing and guessing; the word is not
/// shown here. Focus starts on "I'm ready".
class HandOffView extends StatefulWidget {
  const HandOffView({
    super.key,
    required this.guesserName,
    required this.onReady,
    required this.topBar,
  });

  final String guesserName;
  final VoidCallback onReady;
  final Widget topBar;

  @override
  State<HandOffView> createState() => _HandOffViewState();
}

class _HandOffViewState extends State<HandOffView> {
  final _readyFocus = FocusNode(debugLabel: 'ready');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _readyFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _readyFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final palette = theme.extension<AppPalette>()!;
    // A phone in landscape drops the decorative icon so it all fits.
    final short = MediaQuery.sizeOf(context).height < AppSpacing.shortHeight;
    return CenteredPhase(
      topBar: widget.topBar,
      children: [
        if (!short) ...[
          ExcludeSemantics(
            child: Center(
              child: BlockPanel(
                color: palette.lilac,
                radius: AppShape.of(context).radiusButton,
                padding: const EdgeInsets.all(AppSpacing.m),
                child: Icon(
                  Icons.swap_horiz_rounded,
                  size: 56,
                  color: palette.onPiece,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.m),
        ],
        Semantics(
          header: true,
          child: Text(
            l10n.passDevice(widget.guesserName),
            style: theme.textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        Text(
          l10n.noPeeking,
          style: theme.textTheme.titleMedium,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: short ? AppSpacing.m : AppSpacing.xl),
        BlockButton(
          color: palette.sunflower,
          icon: Icons.thumb_up_rounded,
          label: Text(l10n.imReady),
          onPressed: widget.onReady,
          focusNode: _readyFocus,
        ),
      ],
    );
  }
}
