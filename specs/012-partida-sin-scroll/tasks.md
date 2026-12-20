# 012 · Partida sin scroll en móviles bajos — tareas

Rama: `hu-004-01-partida-sin-scroll-HANGMAN-17` · PR: `feat: partida sin scroll en móviles bajos (HANGMAN-17)`

0. **Commit del plan y del diseño**: `.hu/004-sin-scroll-en-moviles/` y `specs/012-partida-sin-scroll/`. `docs: plan sin scroll en móviles y diseño de la partida (HANGMAN-17)`
1. **Matriz de viewports**, con `test-first`: `test/helpers/devices.dart`. Se escribe y se usa en los tests de la tarea 5. `test: matriz de viewports del rango soportado (HANGMAN-17)`
2. **Teclado denso**, con `flutter-design` + `test-first`: `letter_keyboard.dart` (columnas con hueco ≥ 2, `maxKeySize`) y `letter_keyboard_test`. `feat: teclado con más columnas en pantallas estrechas (HANGMAN-17)`
3. **Hueco central en la barra**, con `flutter-design` + `test-first`: `app_top_bar.dart` y su test. `feat: hueco central en la barra superior (HANGMAN-17)`
4. **Marcador en una fila**, con `flutter-design` + `test-first`: `score_card.dart` (`compact`), `scoreboard.dart` (`oneRow`) y sus tests. `feat: marcador de dos jugadores en una fila (HANGMAN-17)`
5. **Layouts de la partida**, con `flutter-architecture` + `flutter-design` + `test-first`:
   - `app_spacing.dart` (`tallHeight`), `game_compact_layout.dart`, `game_expanded_layout.dart`;
   - `hangman_round_view.dart` (`leading`/`actions`, `short`, fallos en la barra, builder del marcador);
   - `game_screen.dart` y `two_player_screen.dart`;
   - tests de matriz en `game_screen_test`, `two_player_screen_test` y `hangman_round_view_test`.

   `feat: partida sin scroll en móviles bajos (HANGMAN-17)`
6. **Revisión**: los gates (`dart format --output=none --set-exit-if-changed .`, `flutter analyze`, `flutter test`) y las comprobaciones de `flutter-architecture` (una clase por fichero, tokens solo en `theme/`). Repetir la prueba de medición en la matriz completa (incluidas las tablets).
