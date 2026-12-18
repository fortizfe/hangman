import 'package:material_ui/material_ui.dart';

import '../../../app/locale_resolver.dart';
import '../../../l10n/generated/app_localizations.dart';
import '../view_models/locale_view_model.dart';

/// ES | EN switch. Languages are shown by their own names (autonyms) so a
/// child can find theirs whatever the current language is.
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({super.key, required this.viewModel});

  final LocaleViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final current = Localizations.localeOf(context);
    return Semantics(
      label: AppLocalizations.of(context).language,
      container: true,
      child: SegmentedButton<Locale>(
        showSelectedIcon: false,
        segments: const [
          ButtonSegment(value: spanish, label: Text('Español')),
          ButtonSegment(value: english, label: Text('English')),
        ],
        selected: {Locale(current.languageCode)},
        onSelectionChanged: (selection) => viewModel.select(selection.first),
      ),
    );
  }
}
