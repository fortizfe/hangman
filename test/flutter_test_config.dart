import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Widget tests measure text with the bundled Fredoka, Baloo 2, Nunito, Lexend,
/// Playpen Sans, Jersey 10, Sniglet and Quicksand, not the square test font, so layout
/// checks (what fits on one line) match the app.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  final fredoka = FontLoader('Fredoka')
    ..addFont(rootBundle.load('assets/fonts/Fredoka-Variable.ttf'));
  await fredoka.load();
  final baloo = FontLoader('Baloo 2')
    ..addFont(rootBundle.load('assets/fonts/Baloo2-Variable.ttf'));
  await baloo.load();
  final nunito = FontLoader('Nunito')
    ..addFont(rootBundle.load('assets/fonts/Nunito-Variable.ttf'));
  await nunito.load();
  final lexend = FontLoader('Lexend')
    ..addFont(rootBundle.load('assets/fonts/Lexend-Variable.ttf'));
  await lexend.load();
  final playpen = FontLoader('Playpen Sans')
    ..addFont(rootBundle.load('assets/fonts/PlaypenSans-Variable.ttf'));
  await playpen.load();
  final jersey = FontLoader('Jersey 10')
    ..addFont(rootBundle.load('assets/fonts/Jersey10-Regular.ttf'));
  await jersey.load();
  final sniglet = FontLoader('Sniglet')
    ..addFont(rootBundle.load('assets/fonts/Sniglet-Regular.ttf'))
    ..addFont(rootBundle.load('assets/fonts/Sniglet-ExtraBold.ttf'));
  await sniglet.load();
  final quicksand = FontLoader('Quicksand')
    ..addFont(rootBundle.load('assets/fonts/Quicksand-Variable.ttf'));
  await quicksand.load();
  await testMain();
}
