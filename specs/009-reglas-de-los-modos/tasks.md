# 009 · Modos con reglas que sí cambian la dificultad — tareas

Rama: `hu-003-01-reglas-de-los-modos-HANGMAN-13` · PR: `feat: modos de dificultad por letras, fallos y pista (HANGMAN-13)`

0. Commit del plan 003 y de este diseño — `docs: plan de dificultad y diseño de HU-01 (HANGMAN-13)`.
1. **Puntuación y reparto** — `flutter-architecture` + `test-first` — `word_difficulty.dart`, `minWordLetters` en `word.dart`, y sus tests. `feat: puntuar palabras por sus letras y repartirlas en tercios (HANGMAN-13)`
2. **Modos con fallos 12/9/6 y palabras por tercio** — `test-first` — `difficulty.dart`, `word_repository.dart`, el test de los JSON reales con la señal de éxito. `feat: modos de dificultad por letras y fallos 12/9/6 (HANGMAN-13)`
3. **Pantalla de dificultad** — `flutter-design` + `test-first` — ARB (`difficultyDetails` con `select`), `difficulty_screen.dart` y su test. `feat: cada modo dice sus fallos y su pista (HANGMAN-13)`
4. **Dos jugadores: mínimo 4 letras** — `test-first` — `secret_word.dart`, `wordErrorTooShort` y tests. `feat: la palabra secreta tiene al menos 4 letras (HANGMAN-13)`
5. **Documentación** — `CLAUDE.md` y `README.md`. `docs: reglas de los modos de dificultad (HANGMAN-13)`
6. **Revisión** — gates (`dart format`, `flutter analyze`, `flutter test`), comprobaciones de `flutter-architecture` y `integration_test` de un jugador en el simulador.
