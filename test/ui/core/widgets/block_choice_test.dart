import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/widgets/block_choice.dart';
import 'package:hangman/ui/core/widgets/block_pressable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  late List<int> chosen;

  Widget choice({int selected = 5, ThemeData? theme}) {
    chosen = [];
    return testApp(
      theme: theme,
      Center(
        child: BlockChoice<int>(
          label: 'A cuántos puntos',
          options: const [(3, '3 puntos'), (5, '5 puntos'), (7, '7 puntos')],
          selected: selected,
          onSelected: chosen.add,
        ),
      ),
    );
  }

  Finder checkIn(String label) => find.descendant(
    of: find.ancestor(
      of: find.text(label),
      matching: find.byType(FilledButton),
    ),
    matching: find.byIcon(Icons.check_rounded),
  );

  testWidgets('the chosen option wears a check and the sunflower colour', (
    tester,
  ) async {
    await tester.pumpWidget(choice());

    expect(checkIn('5 puntos'), findsOneWidget);
    expect(checkIn('3 puntos'), findsNothing);
    final palette = AppTheme.light().extension<AppPalette>()!;
    Color? fill(String label) => tester
        .widget<FilledButton>(
          find.ancestor(
            of: find.text(label),
            matching: find.byType(FilledButton),
          ),
        )
        .style
        ?.backgroundColor
        ?.resolve({});
    expect(fill('5 puntos'), palette.sunflower);
    expect(fill('3 puntos'), palette.surface);
  });

  testWidgets('a sample is drawn before the text of each option', (
    tester,
  ) async {
    await tester.pumpWidget(
      testApp(
        Center(
          child: BlockChoice<int>(
            label: 'Tema',
            options: const [(1, 'Uno'), (2, 'Dos')],
            selected: 1,
            onSelected: (_) {},
            sample: (value) => Text('muestra $value'),
          ),
        ),
      ),
    );

    expect(find.text('muestra 1'), findsOneWidget);
    expect(find.text('muestra 2'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('muestra 2')).dx,
      lessThan(tester.getTopLeft(find.text('Dos')).dx),
    );
    expect(checkIn('Uno'), findsOneWidget);
    expect(checkIn('Dos'), findsNothing);
  });

  testWidgets('every option is a block that sinks', (tester) async {
    await tester.pumpWidget(choice());

    expect(find.byType(BlockPressable), findsNWidgets(3));
  });

  testWidgets('tapping an option chooses it', (tester) async {
    await tester.pumpWidget(choice());

    await tester.tap(find.text('7 puntos'));

    expect(chosen, [7]);
  });

  testWidgets('read as a named group of options, the chosen one selected', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(choice());

    expect(find.bySemanticsLabel('A cuántos puntos'), findsOneWidget);
    expect(
      tester.getSemantics(find.text('5 puntos')),
      isSemantics(
        label: '5 puntos',
        isButton: true,
        isSelected: true,
        isInMutuallyExclusiveGroup: true,
      ),
    );
    expect(
      tester.getSemantics(find.text('3 puntos')),
      isSemantics(
        label: '3 puntos',
        isButton: true,
        isSelected: false,
        isInMutuallyExclusiveGroup: true,
      ),
    );
    handle.dispose();
  });

  testWidgets('the keyboard reaches and chooses each option', (tester) async {
    await tester.pumpWidget(choice());

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();

    expect(chosen, [5]);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light()),
    ('dark', AppTheme.dark()),
  ]) {
    testWidgets('$name: meets the a11y guidelines', (tester) async {
      await tester.pumpWidget(choice(theme: theme));

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }
}
