# Plan 002 — Partida de un jugador

## Estructura (nuevos salvo indicación)

```
assets/words/
  es.json, en.json            {"categories": [{"name": "Animales", "words": ["gato", …]}, …]}
lib/
  domain/models/
    difficulty.dart           enum Difficulty {easy, medium, hard}: minLetters, maxLetters, maxMisses, showsHint, matches(word)
    word.dart                 Word(text, category): text tal cual del JSON (con tildes), category ya traducida
    letter_normalizer.dart    normalizeLetter(String) → letra base en mayúsculas (Á→A, Ü→U; Ñ se queda Ñ)
    guess_outcome.dart        sealed: Hit(count) | Miss(remaining) | AlreadyTried | Ignored  (part/part of, una subclase por fichero)
    hangman_game.dart         motor: guess(letter) → GuessOutcome; slots, misses, remaining, triedLetters,
                              hits/misses por letra, isWon, isLost, isOver, drawingStage (0-12)
  data/
    services/word_list_asset.dart     carga y parsea assets/words/<idioma>.json con un AssetBundle inyectado
    repositories/word_repository.dart nextWord(language, difficulty): caché por idioma, sin repetir hasta agotar, Random inyectable
  ui/
    core/widgets/
      kawaii_hangman_painter.dart   (cambia) + `mood`: happy | sleepy (ojos cerrados en la derrota)
      kawaii_hangman.dart           (cambia) pasa stage y mood; transición de fase con fundido de 200 ms (sin animación con movimiento reducido)
    one_player/
      view_models/game_view_model.dart  estado: loading | error | playing | won | lost; start(), guess(letter), nextWord(), retry()
      widgets/
        difficulty_screen.dart          tres opciones (Pressable + FilledButton grandes) con descripción; «Volver»
        game_screen.dart                crea el ViewModel, teclado físico (Focus.onKeyEvent), anuncios, elige layout
        game_compact_layout.dart        columna: barra (Salir, fallos), dibujo, pista, huecos, teclado/panel
        game_expanded_layout.dart       dibujo | (pista, huecos, fallos, teclado/panel)
        word_slots.dart                 huecos con Semantics única («_ A _ _ A, 5 letras»)
        letter_keyboard.dart            Wrap de LetterKey; orden alfabético por idioma
        letter_key.dart                 tecla ≥ 48×48; estados sin probar / acierto (✓ + mint) / fallo (✗ + gris); Semantics «A, acierto»
        misses_left.dart                «Fallos: 4 de 10» con iconos y texto
        game_over_panel.dart            «¡Muy bien!» / «¡Casi!», «La palabra era …», «Otra palabra» (foco), «Menú»
        load_error_panel.dart           mensaje amable + «Reintentar»
  app/
    router.dart          (cambia) /one-player → DifficultyScreen; /one-player/:difficulty → GameScreen; dificultad inválida → '/'
    app.dart, main.dart  (cambian) WordRepository creado en main y pasado por constructor, como LocaleViewModel
  l10n/app_es.arb, app_en.arb (cambian) textos nuevos (plurales con ICU)
pubspec.yaml (cambia) assets/words/
integration_test/one_player_test.dart   partida completa con un repositorio fake (local, simulador iOS)
```

## Dependencias y estado
- Regla de dependencias: `domain/` no importa Flutter; `ui/` usa `domain/` y `data/repositories/`; nada de `ui/` importa `data/services/`.
- `WordRepository` es uno por app (la memoria de "palabras ya salidas" dura la sesión). Se crea en `main.dart` con `WordListAsset(rootBundle)` y viaja por constructor: `App` → `buildRouter` → `GameScreen`.
- ponytail: sigue sin `provider`. Solo el router consume los dos objetos compartidos. Techo: cuando una pantalla profunda necesite algo compartido que el router no le pueda pasar (p.ej. el servicio de sonido de HU-04 en varios sitios), se introduce `provider` en `app/`.
- `GameViewModel` lo crea `GameScreen` en `initState` (uno por partida) con el repositorio, la dificultad y el idioma actual (`Localizations.localeOf`) y lo libera en `dispose`.

## Motor (`HangmanGame`)
- Se construye con `Word` y `maxMisses`. La comparación usa `normalizeLetter` sobre cada letra de la palabra: pulsar A revela A, Á, À, Ä; Ñ solo revela Ñ.
- `guess(letter)` (siempre en mayúsculas, ya normalizada):
  - partida terminada o letra no válida → `Ignored`;
  - ya probada → `AlreadyTried`;
  - presente → `Hit(count)`; ausente → `Miss(remaining)`.
- `slots`: lista de `String?` (letra original con su tilde si está revelada, null si no).
- `drawingStage = (misses * 12 / maxMisses).ceil()`; `HangmanGame.drawingStages = 12`, y un test comprueba que coincide con `KawaiiHangmanPainter.stages`.
- Inmutable hacia fuera: el ViewModel guarda el juego y notifica tras cada `guess`.

## Datos
- `WordListAsset.load(languageCode)` → `List<Word>`; ruta `assets/words/<code>.json`. JSON malformado o asset ausente → lanza `FormatException`/`FlutterError` (el ViewModel lo trata como error de carga).
- `WordRepository.nextWord(languageCode, difficulty, {Random?})`: filtra por `difficulty.matches(word)` (letras contadas tras normalizar), elige al azar entre las no salidas; cuando se agotan, vacía la memoria de esa pareja idioma/dificultad y sigue. Si la carga falla, no cachea el error (reintentar vuelve a intentarlo).
- Contenido: palabras comunes y amables para niños, solo letras, 3-12 letras, sin repetidas, ≥ 20 por dificultad e idioma. Categorías: animales, frutas y verduras, comida, juguetes y juegos, naturaleza, cosas de casa, transportes.

## UI
- Rutas: `/one-player` (dificultad) y `/one-player/easy|medium|hard`. Desde dificultad se navega con `context.go`; «Salir» de la partida → `/one-player`; «Menú» → `/`.
- Teclado: orden alfabético, `Wrap` de teclas de 52×52 (mín. 48) con separación de 6; en 390 px caben 6 por fila (5 filas). Cada tecla: `Semantics(button, label: 'A', value: 'acierto'|'fallo'|'')`, desactivada tras probarla.
- Teclado físico: `Focus(autofocus, onKeyEvent)` envuelve la pantalla; `event.character` → `normalizeLetter` → `guess`. Ignora modificadores y teclas no letra. La Ñ física funciona en teclados españoles; en inglés se ignora.
- Anuncios para lector de pantalla: tras cada `guess` la pantalla llama a `SemanticsService.announce` (o la API equivalente de 3.50) con el texto del resultado; al terminar, anuncia el resultado y mueve el foco a «Otra palabra».
- Movimiento: revelar letra y cambio de fase del dibujo con `AnimatedSwitcher`/fundido de 200 ms desde `MotionTokens`; con `disableAnimations`, duración cero.
- Layouts: compacto < 600 px (columna con scroll vertical si el texto crece); expandido: dibujo a la izquierda (máx. 420 px de alto), juego a la derecha.
- Colores de teclas: sin probar `surface` + borde `ink`; acierto `mint` + ✓; fallo fondo apagado + ✗. Nunca solo color.

## Tests (test-first)
| Capa | Fichero | Prueba |
|---|---|---|
| unit | `test/domain/models/difficulty_test.dart` | rangos, fallos, pista, `matches` con tildes |
| unit | `test/domain/models/letter_normalizer_test.dart` | Á/À/Ä→A, É→E, Ü→U, Ñ→Ñ, minúsculas→mayúsculas |
| unit | `test/domain/models/hangman_game_test.dart` | acierto múltiple, tildes, Ñ≠N, fallo, repetida, victoria, derrota, ignorar tras terminar, fases 12/10/8 (último fallo = 12) |
| unit | `test/data/services/word_list_asset_test.dart` | parseo con un `AssetBundle` fake; JSON malformado → error |
| unit | `test/data/repositories/word_repository_test.dart` | longitud por dificultad, no repite hasta agotar, idiomas separados, reintento tras error |
| unit | `test/data/word_lists_test.dart` | assets reales: solo letras, 3-12, sin duplicados, ≥ 20 por dificultad e idioma, categorías no vacías |
| unit | `test/ui/one_player/view_models/game_view_model_test.dart` | loading→playing, error→retry, guess, won/lost, nextWord, idioma fijo |
| widget | `test/ui/one_player/difficulty_screen_test.dart` | 3 opciones con descripción, navegación, a11y, 200 % |
| widget | `test/ui/one_player/game_screen_test.dart` | estados × compacto/expandido, Ñ sí/no, tecla en pantalla y física, pista sí/no, error + reintentar, victoria (foco), derrota (palabra), salir, a11y, 200 % |
| widget | `test/ui/core/widgets/kawaii_hangman_test.dart` (cambia) | `mood`, fases coherentes con el motor |
| widget | `test/app/app_test.dart` (cambia) | `/one-player`, `/one-player/easy`, dificultad inválida → `/` |
| integration | `integration_test/one_player_test.dart` | elegir fácil, ganar, «Otra palabra», perder, «Menú» (con repositorio fake; `flutter test integration_test -d <simulador iOS>`) |

## Alternativas descartadas
- Guardar la dificultad en el JSON — duplicaría lo que ya dice la longitud.
- Teclado QWERTY — pensado para quien teclea; el alfabético es más fácil de recorrer para un niño (el físico ya cubre a quien teclea).
- Pantalla de resultado aparte (ruta) — perdería el dibujo y complicaría «Otra palabra»; un panel en la misma pantalla basta.
- `provider` ya — ver ponytail arriba.
- API externa de palabras — descartada por el usuario.
