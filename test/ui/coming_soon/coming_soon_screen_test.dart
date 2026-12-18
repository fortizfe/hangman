import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/coming_soon/widgets/coming_soon_screen.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  late int backTaps;

  Widget comingSoon({TextScaler textScaler = TextScaler.noScaling}) {
    backTaps = 0;
    return testApp(
      textScaler: textScaler,
      ComingSoonScreen(title: '1 jugador', onBack: () => backTaps++),
    );
  }

  for (final (name, size) in [
    ('compact', const Size(390, 844)),
    ('expanded', const Size(1280, 800)),
  ]) {
    testWidgets('$name: title, message and Back meet the a11y guidelines', (
      tester,
    ) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(comingSoon());

      expect(find.text('1 jugador'), findsOneWidget);
      expect(find.text('¡Próximamente!'), findsOneWidget);
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });

    testWidgets('$name: text at 200% does not overflow', (tester) async {
      setWindowSize(tester, size);
      await tester.pumpWidget(
        comingSoon(textScaler: const TextScaler.linear(2)),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('Volver'), findsOneWidget);
    });
  }

  testWidgets('Back reports the tap', (tester) async {
    await tester.pumpWidget(comingSoon());

    await tester.tap(find.text('Volver'));

    expect(backTaps, 1);
  });

  testWidgets('title is announced as a header', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(comingSoon());

    expect(
      tester.getSemantics(find.text('1 jugador')),
      matchesSemantics(label: '1 jugador', isHeader: true),
    );
    handle.dispose();
  });
}
