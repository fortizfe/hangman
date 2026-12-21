import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../data/repositories/word_repository.dart';
import '../domain/models/difficulty.dart';
import '../domain/models/two_player_match.dart';
import '../ui/core/view_models/locale_view_model.dart';
import '../ui/core/view_models/theme_view_model.dart';
import '../ui/home/widgets/home_screen.dart';
import '../ui/one_player/widgets/difficulty_screen.dart';
import '../ui/one_player/widgets/game_screen.dart';
import '../ui/two_players/widgets/two_player_screen.dart';
import '../ui/two_players/widgets/two_player_setup_screen.dart';

abstract final class Routes {
  static const home = '/';
  static const onePlayer = '/one-player';
  static const twoPlayers = '/two-players';
  static const twoPlayersPlay = '/two-players/play';
}

GoRouter buildRouter(
  LocaleViewModel localeViewModel,
  ThemeViewModel themeViewModel,
  WordRepository wordRepository,
) {
  return GoRouter(
    routes: [
      GoRoute(
        path: Routes.home,
        builder: (context, state) => HomeScreen(
          localeViewModel: localeViewModel,
          themeViewModel: themeViewModel,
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
        routes: [
          GoRoute(
            path: ':difficulty',
            redirect: (context, state) =>
                Difficulty.fromName(state.pathParameters['difficulty']!) == null
                ? Routes.home
                : null,
            builder: (context, state) => GameScreen(
              key: ValueKey(state.pageKey),
              repository: wordRepository,
              difficulty: Difficulty.fromName(
                state.pathParameters['difficulty']!,
              )!,
              onExit: () => context.go(Routes.onePlayer),
              onMenu: () => context.go(Routes.home),
            ),
          ),
        ],
      ),
      GoRoute(
        path: Routes.twoPlayers,
        builder: (context, state) => TwoPlayerSetupScreen(
          onStart: (match) => context.go(Routes.twoPlayersPlay, extra: match),
          onBack: () => context.go(Routes.home),
        ),
        routes: [
          GoRoute(
            path: 'play',
            // The match lives only in memory: after a reload there is none,
            // and the children start again from home.
            redirect: (context, state) =>
                state.extra is TwoPlayerMatch ? null : Routes.home,
            builder: (context, state) => TwoPlayerScreen(
              match: state.extra! as TwoPlayerMatch,
              onExit: () => context.go(Routes.home),
              onMenu: () => context.go(Routes.home),
            ),
          ),
        ],
      ),
    ],
    // Unknown addresses (old links, typos) go to the home page.
    onException: (context, state, router) => router.go(Routes.home),
  );
}
