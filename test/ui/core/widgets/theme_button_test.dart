import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/view_models/theme_view_model.dart';
import 'package:hangman/ui/core/widgets/theme_button.dart';
import 'package:hangman/ui/core/widgets/theme_panel.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  Widget button({Locale locale = const Locale('es')}) => testApp(
    locale: locale,
    Center(child: ThemeButton(viewModel: ThemeViewModel())),
  );

  testWidgets('is a palette button of at least 48 px', (tester) async {
    await tester.pumpWidget(button());

    expect(find.byIcon(Icons.palette_rounded), findsOneWidget);
    final size = tester.getSize(find.byType(IconButton));
    expect(size.width, greaterThanOrEqualTo(48));
    expect(size.height, greaterThanOrEqualTo(48));
  });

  testWidgets('a screen reader hears "Tema" (or "Theme") as a button', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(button());
    expect(
      tester.getSemantics(find.byType(ThemeButton)),
      isSemantics(label: 'Tema', isButton: true),
    );

    await tester.pumpWidget(button(locale: const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.byTooltip('Theme'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('tapping it opens the theme panel', (tester) async {
    await tester.pumpWidget(button());
    expect(find.byType(ThemePanel), findsNothing);

    await tester.tap(find.byType(ThemeButton));
    await tester.pumpAndSettle();

    expect(find.byType(ThemePanel), findsOneWidget);
  });
}
