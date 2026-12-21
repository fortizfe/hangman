import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/repositories/word_repository.dart';
import '../l10n/generated/app_localizations.dart';
import '../ui/core/view_models/locale_view_model.dart';
import '../ui/core/view_models/sound_view_model.dart';
import '../ui/core/view_models/theme_view_model.dart';
import '../ui/core/widgets/sound_scope.dart';
import 'locale_resolver.dart';
import 'router.dart';

class App extends StatefulWidget {
  const App({
    super.key,
    required this.localeViewModel,
    required this.themeViewModel,
    required this.soundViewModel,
    required this.wordRepository,
  });

  final LocaleViewModel localeViewModel;
  final ThemeViewModel themeViewModel;
  final SoundViewModel soundViewModel;
  final WordRepository wordRepository;

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  late final GoRouter _router = buildRouter(
    widget.localeViewModel,
    widget.themeViewModel,
    widget.wordRepository,
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SoundScope(
      viewModel: widget.soundViewModel,
      child: ListenableBuilder(
        listenable: Listenable.merge([
          widget.localeViewModel,
          widget.themeViewModel,
        ]),
        builder: (context, _) => MaterialApp.router(
          onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
          debugShowCheckedModeBanner: false,
          theme: widget.themeViewModel.style.light(),
          darkTheme: widget.themeViewModel.style.dark(),
          themeMode: widget.themeViewModel.mode,
          locale: widget.localeViewModel.override,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: [
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          localeListResolutionCallback: (deviceLocales, _) =>
              resolveLocale(deviceLocales),
          routerConfig: _router,
        ),
      ),
    );
  }
}
