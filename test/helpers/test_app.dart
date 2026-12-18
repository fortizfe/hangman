import 'package:flutter_test/flutter_test.dart';
import 'package:hangman/l10n/generated/app_localizations.dart';
import 'package:hangman/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Wraps [child] in the app's theme and localizations for widget tests.
Widget testApp(
  Widget child, {
  Locale locale = const Locale('es'),
  TextScaler? textScaler,
}) {
  return MaterialApp(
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
  );
}

/// Sets the test window to a logical [size] for the rest of the test.
void setWindowSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}
