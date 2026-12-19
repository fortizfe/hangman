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
      theme: AppTheme.light(),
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
