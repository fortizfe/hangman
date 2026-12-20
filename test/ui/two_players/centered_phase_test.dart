import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/two_players/widgets/centered_phase.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_app.dart';

void main() {
  const barKey = ValueKey('bar');

  Future<Rect> bar(WidgetTester tester, Size size) async {
    setWindowSize(tester, size);
    await tester.pumpWidget(
      testApp(
        const CenteredPhase(
          topBar: SizedBox(key: barKey, height: 48),
          children: [Text('body')],
        ),
      ),
    );
    return tester.getRect(find.byKey(barKey));
  }

  testWidgets('a roomy window keeps 16 px margins', (tester) async {
    final rect = await bar(tester, const Size(393, 852));
    expect((rect.left, rect.top), (16, 16));
  });

  testWidgets('a short window tightens them to 8 px', (tester) async {
    final rect = await bar(tester, const Size(360, 540));
    expect((rect.left, rect.top), (8, 8));
  });
}
