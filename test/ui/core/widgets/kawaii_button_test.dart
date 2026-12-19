import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/widgets/kawaii_button.dart';
import 'package:hangman/ui/core/widgets/pressable.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  testWidgets('a big pressable button with its colour, icon and label', (
    tester,
  ) async {
    var taps = 0;
    await tester.pumpWidget(
      testApp(
        KawaiiButton(
          color: const Color(0xFFA8E6CF),
          icon: Icons.star_rounded,
          label: const Text('Hola'),
          onPressed: () => taps++,
        ),
      ),
    );

    expect(find.byType(Pressable), findsOneWidget);
    expect(find.byIcon(Icons.star_rounded), findsOneWidget);
    final button = tester.widget<FilledButton>(find.byType(FilledButton));
    expect(button.style!.backgroundColor!.resolve({}), const Color(0xFFA8E6CF));
    await tester.tap(find.text('Hola'));
    expect(taps, 1);
  });
}
