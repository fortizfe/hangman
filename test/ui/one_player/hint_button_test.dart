import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/widgets/block_pressable.dart';
import 'package:hangman/ui/one_player/widgets/hint_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  Widget button({required bool enabled, VoidCallback? onPressed}) => Center(
    child: HintButton(enabled: enabled, onPressed: onPressed ?? () {}),
  );

  FilledButton filled(WidgetTester tester) =>
      tester.widget<FilledButton>(find.byType(FilledButton));

  testWidgets('offers the hint for one miss, in sunflower', (tester) async {
    var pressed = 0;
    await tester.pumpWidget(
      testApp(button(enabled: true, onPressed: () => pressed++)),
    );

    expect(find.text('Pista (−1 fallo)'), findsOneWidget);
    expect(find.byIcon(Icons.lightbulb_rounded), findsOneWidget);
    expect(
      filled(tester).style!.backgroundColor!.resolve({}),
      AppPalette.light.sunflower,
    );
    expect(tester.getSize(find.byType(FilledButton)).height, 48);

    await tester.tap(find.byType(HintButton));
    expect(pressed, 1);
  });

  testWidgets('with one miss left it says why and does nothing', (
    tester,
  ) async {
    var pressed = 0;
    await tester.pumpWidget(
      testApp(button(enabled: false, onPressed: () => pressed++)),
    );

    expect(find.text('Te queda solo 1 fallo'), findsOneWidget);
    expect(find.text('Pista (−1 fallo)'), findsNothing);
    expect(filled(tester).onPressed, isNull);
    expect(
      filled(tester).style!.backgroundColor!.resolve({WidgetState.disabled}),
      AppPalette.light.muted,
    );
    expect(
      tester.widget<BlockPressable>(find.byType(BlockPressable)).enabled,
      isFalse,
    );

    await tester.tap(find.byType(HintButton), warnIfMissed: false);
    expect(pressed, 0);
  });

  testWidgets('a screen reader hears a button, disabled with its reason', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(testApp(button(enabled: false)));

    expect(
      tester.getSemantics(find.byType(FilledButton)),
      matchesSemantics(
        label: 'Te queda solo 1 fallo',
        isButton: true,
        hasEnabledState: true,
        isEnabled: false,
        isFocusable: false,
      ),
    );
    handle.dispose();
  });

  testWidgets('English texts', (tester) async {
    await tester.pumpWidget(
      testApp(locale: const Locale('en'), button(enabled: true)),
    );
    expect(find.text('Hint (−1 miss)'), findsOneWidget);

    await tester.pumpWidget(
      testApp(locale: const Locale('en'), button(enabled: false)),
    );
    expect(find.text('Only 1 miss left'), findsOneWidget);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    for (final enabled in [true, false]) {
      testWidgets('$name, enabled: $enabled: meets the a11y guidelines', (
        tester,
      ) async {
        await tester.pumpWidget(
          testApp(theme: theme, button(enabled: enabled)),
        );

        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      });
    }
  }
}
