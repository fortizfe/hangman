# Tasks 002 — Partida de un jugador
Rama: `hu-001-02-partida-un-jugador-HANGMAN-3` · PR: `feat: partida de un jugador (HANGMAN-3)`

Commit por tarea (conventional commit) con los gates en verde.

1. **Dominio** — `test-first` + `flutter-architecture` — tests de `Difficulty`, `normalizeLetter`, `GuessOutcome` y `HangmanGame` → implementación en `lib/domain/models/`. `feat: motor del ahorcado con tildes, Ñ y fases del dibujo`
2. **Listas de palabras** — `test-first` — test de validación de los assets → `assets/words/es.json` y `en.json` (≥ 20 por dificultad e idioma) y `pubspec.yaml`. `feat: listas de palabras para niños ES/EN`
3. **Datos** — `test-first` + `flutter-architecture` — tests de `WordListAsset` y `WordRepository` → implementación. `feat: repositorio de palabras sin repetición`
4. **ViewModel** — `test-first` — tests de `GameViewModel` con repositorio fake → implementación. `feat: estado de la partida de un jugador`
5. **Dibujo** — `test-first` + `flutter-design` — `mood` y fundido en `KawaiiHangman`; test de coherencia de fases con el motor. `feat: caras de victoria y derrota del ahorcado`
6. **Textos** — ARB es/en con plurales. (Se commitea con la tarea 7.)
7. **Dificultad y rutas** — `test-first` + `flutter-design` — tests de `DifficultyScreen` y rutas → implementación; `WordRepository` en `main`/`App`/router. `feat: elegir dificultad`
8. **Pantalla de partida** — `test-first` + `flutter-design` — tests de `GameScreen` (estados, layouts, teclado, a11y, 200 %) → `GameScreen`, layouts, `WordSlots`, `LetterKeyboard`, `LetterKey`, `MissesLeft`, `GameOverPanel`, `LoadErrorPanel`. `feat: pantalla de partida de un jugador`
9. **Integration test** — `test-first` — `integration_test/one_player_test.dart`, ejecutado en el simulador de iOS. `test: partida completa de un jugador`
10. **Docs y gates** — README (cómo añadir palabras), gates completos, comprobaciones de arquitectura, `flutter build web`, prueba en Chrome headless (compacto/expandido, claro/oscuro).
