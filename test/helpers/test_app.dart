import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/data/repositories/sound_repository.dart';
import 'package:hangman/l10n/generated/app_localizations.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:hangman/ui/core/view_models/sound_view_model.dart';
import 'package:hangman/ui/core/widgets/sound_scope.dart';
import 'package:material_ui/material_ui.dart';

import 'fake_sound_effect_player.dart';

/// Wraps [child] in the app's theme, localizations and sound for widget
/// tests. Sounds are recorded, never played: pass [sounds] to inspect them.
Widget testApp(
  Widget child, {
  Locale locale = const Locale('es'),
  TextScaler? textScaler,
  SoundViewModel? sounds,
  ThemeData? theme,
}) {
  return SoundScope(
    viewModel:
        sounds ?? SoundViewModel(SoundRepository(FakeSoundEffectPlayer())),
    child: MaterialApp(
      builder: textScaler == null
          ? null
          : (context, app) => MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: textScaler),
              child: app!,
            ),
      theme: theme ?? AppTheme.light(),
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      home: Scaffold(body: child),
    ),
  );
}

/// Sets the test window to a logical [size] for the rest of the test.
void setWindowSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

/// Sets the test window to a phone of logical [size] whose system UI (notch or
/// Dynamic Island, home indicator) takes [padding], for the rest of the test.
void setPhone(WidgetTester tester, Size size, EdgeInsets padding) {
  setWindowSize(tester, size);
  final fake = FakeViewPadding(
    left: padding.left,
    top: padding.top,
    right: padding.right,
    bottom: padding.bottom,
  );
  tester.view.padding = fake;
  tester.view.viewPadding = fake;
}

/// iPhone 16 in portrait: Dynamic Island on top, home indicator below.
const iPhonePortrait = (Size(393, 852), EdgeInsets.only(top: 59, bottom: 34));

/// iPhone 16 in landscape: the island on one side, the indicator below.
const iPhoneLandscape = (
  Size(852, 393),
  EdgeInsets.only(left: 59, right: 59, bottom: 21),
);
