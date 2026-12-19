import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/theme/app_palette.dart';
import 'package:hangman/ui/core/widgets/word_slots.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  Widget slotsApp(List<String?> slots, {double width = 800}) => testApp(
    Center(
      child: SizedBox(
        width: width,
        child: WordSlots(slots: slots),
      ),
    ),
  );

  Finder underlines() => find.descendant(
    of: find.byType(WordSlots),
    matching: find.byWidgetPredicate(
      (w) =>
          w is DecoratedBox &&
          w.decoration is BoxDecoration &&
          (w.decoration as BoxDecoration).color == AppPalette.light.ink,
    ),
  );

  testWidgets('roomy slots: 56 wide, 8 apart, letters at 32', (tester) async {
    await tester.pumpWidget(slotsApp(['o', null, 'o']));

    final lines = underlines();
    expect(lines, findsNWidgets(3));
    final first = tester.getRect(lines.at(0));
    final second = tester.getRect(lines.at(1));
    expect(first.width, 56);
    expect(second.left - first.right, 8);
    final letter = tester.widget<Text>(find.text('O').first);
    expect(letter.style!.fontSize, 32);
  });

  testWidgets('each underline is a 4 px marker stroke with round ends', (
    tester,
  ) async {
    await tester.pumpWidget(slotsApp(['o', null, 'o']));

    final line = underlines().first;
    expect(tester.getSize(line).height, 4);
    final decoration =
        tester.widget<DecoratedBox>(line).decoration as BoxDecoration;
    expect(decoration.borderRadius, BorderRadius.circular(2));
  });

  testWidgets('12 letters fit a 358 px phone board', (tester) async {
    await tester.pumpWidget(slotsApp(List.filled(12, 'm'), width: 358));

    expect(tester.takeException(), isNull);
    final lines = underlines();
    expect(
      tester.getRect(lines.last).right,
      lessThanOrEqualTo(tester.getRect(find.byType(WordSlots)).right),
    );
  });
}
