import 'package:go_router/go_router.dart';

import '../l10n/generated/app_localizations.dart';
import '../ui/coming_soon/widgets/coming_soon_screen.dart';
import '../ui/core/view_models/locale_view_model.dart';
import '../ui/home/widgets/home_screen.dart';
import '../ui/one_player/widgets/difficulty_screen.dart';

abstract final class Routes {
  static const home = '/';
  static const onePlayer = '/one-player';
  static const twoPlayers = '/two-players';
}

GoRouter buildRouter(LocaleViewModel localeViewModel) {
  return GoRouter(
    routes: [
      GoRoute(
        path: Routes.home,
        builder: (context, state) => HomeScreen(
          localeViewModel: localeViewModel,
          onOnePlayer: () => context.go(Routes.onePlayer),
          onTwoPlayers: () => context.go(Routes.twoPlayers),
        ),
      ),
      GoRoute(
        path: Routes.onePlayer,
        builder: (context, state) => DifficultyScreen(
          onSelected: (difficulty) =>
              context.go('${Routes.onePlayer}/${difficulty.name}'),
          onBack: () => context.go(Routes.home),
        ),
      ),
      GoRoute(
        path: Routes.twoPlayers,
        builder: (context, state) => ComingSoonScreen(
          title: AppLocalizations.of(context).twoPlayers,
          onBack: () => context.go(Routes.home),
        ),
      ),
    ],
    // Unknown addresses (old links, typos) go to the home page.
    onException: (context, state, router) => router.go(Routes.home),
  );
}
