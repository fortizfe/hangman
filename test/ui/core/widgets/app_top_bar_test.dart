import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/widgets/app_top_bar.dart';
import 'package:hangman/ui/core/widgets/back_text_button.dart';
import 'package:hangman/ui/core/widgets/sound_toggle_button.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/test_app.dart';

void main() {
  const actionKey = ValueKey('action');

  const centerKey = ValueKey('center');

  Widget bar({
    Widget? leading,
    List<Widget> actions = const [],
    Widget? center,
  }) => AppTopBar(leading: leading, actions: actions, center: center);

  testWidgets('the sound button is always there, on the right', (tester) async {
    setWindowSize(tester, const Size(390, 844));
    await tester.pumpWidget(
      testApp(Align(alignment: Alignment.topCenter, child: bar())),
    );

    final button = tester.getRect(find.byType(SoundToggleButton));
    expect(button.right, closeTo(390, 1));
  });

  testWidgets('leading on the left, actions before the sound button', (
    tester,
  ) async {
    setWindowSize(tester, const Size(390, 844));
    await tester.pumpWidget(
      testApp(
        Align(
          alignment: Alignment.topCenter,
          child: bar(
            leading: BackTextButton(label: 'Salir', onPressed: () {}),
            actions: const [Text('Pista: Animales', key: actionKey)],
          ),
        ),
      ),
    );

    final back = tester.getRect(find.byType(BackTextButton));
    final action = tester.getRect(find.byKey(actionKey));
    final sound = tester.getRect(find.byType(SoundToggleButton));
    expect(back.left, closeTo(0, 1));
    expect(action.right, lessThanOrEqualTo(sound.left));
    expect(sound.right, closeTo(390, 1));
  });

  testWidgets('text at 200 % on a small phone: no overflow', (tester) async {
    setWindowSize(tester, const Size(320, 640));
    await tester.pumpWidget(
      testApp(
        Align(
          alignment: Alignment.topCenter,
          child: bar(
            leading: BackTextButton(label: 'Salir', onPressed: () {}),
            actions: const [Text('Pista: Profesiones')],
          ),
        ),
        textScaler: const TextScaler.linear(2),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.byType(SoundToggleButton), findsOneWidget);
  });

  testWidgets('center sits between leading and the actions, on one line', (
    tester,
  ) async {
    setWindowSize(tester, const Size(640, 320));
    await tester.pumpWidget(
      testApp(
        Align(
          alignment: Alignment.topCenter,
          child: bar(
            leading: BackTextButton(label: 'Salir', onPressed: () {}),
            center: const Text('Te quedan 5 fallos', key: centerKey),
            actions: const [Text('Pista: Animales', key: actionKey)],
          ),
        ),
      ),
    );

    final back = tester.getRect(find.byType(BackTextButton));
    final center = tester.getRect(find.byKey(centerKey));
    final action = tester.getRect(find.byKey(actionKey));
    expect(center.left, greaterThanOrEqualTo(back.right));
    expect(center.right, lessThanOrEqualTo(action.left));
    expect(center.center.dy, closeTo(back.center.dy, 1));
  });

  testWidgets('with center, text at 200 % wraps without overflow', (
    tester,
  ) async {
    setWindowSize(tester, const Size(640, 320));
    await tester.pumpWidget(
      testApp(
        Align(
          alignment: Alignment.topCenter,
          child: bar(
            leading: BackTextButton(label: 'Salir', onPressed: () {}),
            center: const Text('Te quedan 5 fallos', key: centerKey),
            actions: const [Text('Pista: Profesiones')],
          ),
        ),
        textScaler: const TextScaler.linear(2),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.byKey(centerKey), findsOneWidget);
  });
}
