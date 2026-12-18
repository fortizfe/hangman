import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../../core/theme/app_spacing.dart';

/// Game title (announced as a header) and its tagline.
class HomeTitle extends StatelessWidget {
  const HomeTitle({super.key, this.textAlign = TextAlign.center});

  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final textTheme = Theme.of(context).textTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: textAlign == TextAlign.center
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(
            l10n.appTitle,
            style: textTheme.displaySmall,
            textAlign: textAlign,
          ),
        ),
        const SizedBox(height: AppSpacing.s),
        Text(l10n.tagline, style: textTheme.titleMedium, textAlign: textAlign),
      ],
    );
  }
}
