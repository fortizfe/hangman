import 'package:material_ui/material_ui.dart';

import '../../../l10n/generated/app_localizations.dart';
import '../theme/app_spacing.dart';
import '../view_models/theme_view_model.dart';
import 'theme_panel.dart';

/// Palette button of the top bar: opens the panel to pick the theme and the
/// light or dark mode.
class ThemeButton extends StatelessWidget {
  const ThemeButton({super.key, required this.viewModel});

  final ThemeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final label = AppLocalizations.of(context).theme;
    void open() => ThemePanel.show(context, viewModel);
    return Semantics(
      button: true,
      label: label,
      onTap: open,
      excludeSemantics: true,
      child: IconButton(
        tooltip: label,
        onPressed: open,
        // Desktop themes shrink icon buttons to 40; keep 48 everywhere.
        constraints: const BoxConstraints(
          minWidth: AppSpacing.xxl,
          minHeight: AppSpacing.xxl,
        ),
        icon: const Icon(Icons.palette_rounded),
      ),
    );
  }
}
