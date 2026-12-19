import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations.dart';
import 'package:hangman/ui/core/view_models/locale_view_model.dart';
import 'package:hangman/ui/core/widgets/language_selector.dart';
import 'package:hangman/ui/core/widgets/block_choice.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  Widget selectorApp(LocaleViewModel viewModel) => ListenableBuilder(
    listenable: viewModel,
    builder: (context, _) => testApp(
      locale: viewModel.override ?? const Locale('es'),
      Builder(
        builder: (context) => Column(
          children: [
            Text(AppLocalizations.of(context).appTitle),
            LanguageSelector(viewModel: viewModel),
          ],
        ),
      ),
    ),
  );

  testWidgets('shows both languages with the current one selected', (
    tester,
  ) async {
    await tester.pumpWidget(selectorApp(LocaleViewModel()));

    final selector = tester.widget<BlockChoice<Locale>>(
      find.byType(BlockChoice<Locale>),
    );
    expect(selector.selected, const Locale('es'));
    expect(find.text('Español'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
  });

  testWidgets('choosing English switches the texts without reloading', (
    tester,
  ) async {
    final viewModel = LocaleViewModel();
    await tester.pumpWidget(selectorApp(viewModel));
    expect(find.text('Ahorcado'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(viewModel.override, const Locale('en'));
    expect(find.text('Hangman'), findsOneWidget);
  });

  testWidgets('is announced as the language selector', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(selectorApp(LocaleViewModel()));

    expect(find.bySemanticsLabel('Idioma'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('the chosen language wears a check mark, not just a colour', (
    tester,
  ) async {
    final viewModel = LocaleViewModel();
    await tester.pumpWidget(selectorApp(viewModel));

    Finder checkIn(String label) => find.descendant(
      of: find.ancestor(
        of: find.text(label),
        matching: find.byType(FilledButton),
      ),
      matching: find.byIcon(Icons.check_rounded),
    );
    expect(checkIn('Español'), findsOneWidget);
    expect(checkIn('English'), findsNothing);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(checkIn('English'), findsOneWidget);
    expect(checkIn('Español'), findsNothing);
  });
}
