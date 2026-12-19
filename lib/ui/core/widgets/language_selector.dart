import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_locales.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/locale_view_model.dart';
import 'block_choice.dart';

/// ES | EN switch. Languages are shown by their own names (autonyms) so a
/// child can find theirs whatever the current language is.
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key, required this.viewModel});

  final LocaleViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final current = Localizations.localeOf(context);
    return BlockChoice<Locale>(
      label: AppLocalizations.of(context).language,
      options: const [(spanish, 'Español'), (english, 'English')],
      selected: Locale(current.languageCode),
      onSelected: viewModel.select,
    );
  }
}
