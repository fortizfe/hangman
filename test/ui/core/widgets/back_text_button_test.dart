import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/widgets/back_text_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  testWidgets('a back arrow with its label, at least 48×48', (tester) async {
    var taps = 0;
    await tester.pumpWidget(
      testApp(BackTextButton(label: 'Volver', onPressed: () => taps++)),
    );

    expect(find.byIcon(Icons.arrow_back_rounded), findsOneWidget);
    expect(
      tester.getSize(find.byType(TextButton)).height,
      greaterThanOrEqualTo(48),
    );
    await tester.tap(find.text('Volver'));
    expect(taps, 1);
  });
}
