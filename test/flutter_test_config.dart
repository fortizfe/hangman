import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Widget tests measure text with the bundled Fredoka and Baloo 2, not the
/// square test font, so layout checks (what fits on one line) match the app.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fredoka = FontLoader('Fredoka')
    ..addFont(rootBundle.load('assets/fonts/Fredoka-Variable.ttf'));
  await fredoka.load();
  final baloo = FontLoader('Baloo 2')
    ..addFont(rootBundle.load('assets/fonts/Baloo2-Variable.ttf'));
  await baloo.load();
  await testMain();
}
