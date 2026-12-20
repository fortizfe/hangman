import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/ui/core/widgets/window_height.dart';
import 'package:material_ui/material_ui.dart';

import '../../../helpers/devices.dart';
import '../../../helpers/test_app.dart';

void main() {
  Future<bool> tight(WidgetTester tester, Device device) async {
    setPhone(tester, device.$2, device.$3);
    late bool result;
    await tester.pumpWidget(
      testApp(
        Builder(
          builder: (context) {
            result = isTightWindow(context);
            return const SizedBox();
          },
        ),
      ),
    );
    return result;
  }

  Device named(String name) =>
      supportedDevices.firstWhere((device) => device.$1 == name);

  testWidgets('iPhone 16 (852 − 93 = 759 usable) is not tight', (tester) async {
    expect(await tight(tester, named('iPhone 16 393×852')), isFalse);
  });

  testWidgets('iPhone mini (812 − 84 = 728 usable) is tight', (tester) async {
    expect(await tight(tester, named('iPhone mini 375×812')), isTrue);
  });

  testWidgets('a phone in the browser and in landscape are tight', (
    tester,
  ) async {
    expect(await tight(tester, named('iPhone 16 Safari 393×659')), isTrue);
    expect(await tight(tester, named('640×320')), isTrue);
  });

  testWidgets('tablets are not tight', (tester) async {
    for (final device in tablets) {
      expect(await tight(tester, device), isFalse, reason: device.$1);
    }
  });
}
