import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_palette.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/kawaii_button.dart';

/// Friendly message and a real retry when the word list cannot load.
class LoadErrorPanel extends StatelessWidget {
  const LoadErrorPanel({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.loadError,
          style: Theme.of(context).textTheme.headlineSmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.l),
        KawaiiButton(
          color: Theme.of(context).extension<AppPalette>()!.sunflower,
          icon: Icons.refresh_rounded,
          label: Text(l10n.retry),
          onPressed: onRetry,
        ),
      ],
    );
  }
}
