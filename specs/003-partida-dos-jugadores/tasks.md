# Tasks 003 — Partida de dos jugadores

Rama: `hu-001-03-partida-dos-jugadores-HANGMAN-4` · PR: `feat: partida de dos jugadores con marcador (HANGMAN-4)`

1. **Dominio** — `test-first` — tests de `alphabet`, `secret_word` y `two_player_match` → implementación; `LetterKeyboard` y el filtro del teclado físico leen `alphabetFor`. `feat: reglas de la partida de dos jugadores`
2. **Tablero compartido** — `flutter-architecture` + `test-first` — mover los widgets del tablero a `ui/core/widgets/` y extraer `HangmanRoundView` (sus tests primero, moviendo los de `game_screen_test`); `GameScreen` lo usa y sus tests siguen en verde. `refactor: tablero del ahorcado compartido entre modos`
3. **ViewModel** — `test-first` — `TwoPlayerViewModel` con sus fases. `feat: estado de la partida de dos jugadores`
4. **Textos** — ARB ES/EN de los textos nuevos (plurales en los puntos); se borra `comingSoon`. (va con la tarea 5)
5. **Preparación y rutas** — `flutter-design` + `test-first` — `TwoPlayerSetupScreen`, rutas `/two-players` y `/two-players/play` con redirect; se borra `ComingSoonScreen`. `feat: preparar la partida de dos jugadores`
6. **Partida** — `flutter-design` + `test-first` — `TwoPlayerScreen`, escribir, pasar, marcador, resultado, ganador con confeti, diálogo de salir; a11y y 200 % en compacto y expandido. `feat: partida de dos jugadores con marcador y ganador`
7. **Integration test** — `test-first` — `integration_test/two_players_test.dart` en el simulador de iOS. `test: partida completa de dos jugadores`
8. **Docs y gates** — `user-docs` — README (modo 2 jugadores, estructura); gates completos, comprobaciones de arquitectura, `flutter build web`, revisión en Chrome headless (compacto/expandido, claro/oscuro).
