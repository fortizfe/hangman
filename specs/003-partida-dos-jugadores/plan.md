# Plan 003 — Partida de dos jugadores

## Estructura

```
lib/
  domain/models/
    alphabet.dart              (nuevo) alphabetFor(languageCode) → letras del teclado (ES con Ñ, EN sin ella).
                               Se mueve aquí desde LetterKeyboard.lettersFor para que el dominio valide con él.
    secret_word_error.dart     (nuevo) enum SecretWordError { empty, invalidCharacters, tooShort, tooLong }
    secret_word.dart           (nuevo) validateSecretWord(text, languageCode) → SecretWordError?  (recorta, normaliza, cuenta letras)
    player_slot.dart           (nuevo) enum PlayerSlot { first, second } + other
    two_player_match.dart      (nuevo) marcador y turnos, Dart puro:
                               names, target, score(slot), writer, guesser, winner (PlayerSlot?),
                               awardRound({required bool guessed}) → PlayerSlot que puntúa,
                               nextRound() (cambia roles), rematch() → partida nueva con mismos nombres y meta.
                               static const maxMisses = 10.
  ui/
    core/widgets/              (se mueven desde ui/one_player/widgets, sin cambios de comportamiento)
      word_slots.dart, letter_keyboard.dart, letter_key.dart, misses_left.dart, game_top_bar.dart,
      game_compact_layout.dart, game_expanded_layout.dart  (estos dos aceptan un `scoreboard` opcional)
      hangman_round_view.dart  (nuevo) lo común a los dos modos, sacado de GameScreen: Focus + teclado físico
                               filtrado por alfabeto, anuncio de cada letra (o del final, con el texto que da el modo),
                               dibujo con fase y cara, layouts compacto/expandido, foco al control principal del final.
                               Entradas: game, languageCode, onGuess(letter) → GuessOutcome, topBar, endPanel?,
                               endFocusNode, endAnnouncement(game) → String, scoreboard?.
    one_player/widgets/game_screen.dart   (cambia) usa HangmanRoundView; mantiene carga/error y GameOverPanel.
    two_players/
      view_models/
        two_player_phase.dart       enum { writing, handOff, guessing, roundOver, matchOver }
        two_player_view_model.dart  ChangeNotifier: match, phase, game (HangmanGame?), languageCode de la ronda,
                                    wordError; submitWord(text, languageCode), startGuessing(), guess(letter),
                                    nextRound(), rematch().
      widgets/
        two_player_setup_screen.dart   dos TextField (maxLength 12, contador visible), SegmentedButton 3/5/7, «Empezar», «Volver»
        two_player_screen.dart         crea el ViewModel con el setup; elige la vista de la fase; «Salir» → diálogo
        write_word_view.dart           título «<nombre>, escribe una palabra secreta», campo oculto + IconButton ver/ocultar, «Listo»
        hand_off_view.dart             «Pasa el dispositivo a <rival>», «Estoy listo/a» (foco)
        scoreboard.dart                dos tarjetas (nombre, puntos, «adivina» con icono) + «a N puntos»; fila (compacto) / columna (expandido)
        round_over_panel.dart          resultado, palabra, «Siguiente ronda» (foco)
        match_over_view.dart           «¡Ana gana!», marcador final, muñeco sonriente, confeti, «Revancha» (foco), «Menú»
        confetti.dart                  CustomPaint + AnimationController de una pasada; estático con disableAnimations
        exit_match_dialog.dart         AlertDialog.adaptive; devuelve bool
  app/router.dart  (cambia) /two-players → TwoPlayerSetupScreen; /two-players/play → TwoPlayerScreen con
                   `state.extra as TwoPlayerMatch?`; sin extra (recarga, enlace directo) → redirect '/'.
                   Se borra ComingSoonScreen (+ su test y la clave comingSoon).
  l10n/app_es.arb, app_en.arb (cambian) textos nuevos.
integration_test/two_players_test.dart  partida a 3 puntos (simulador iOS)
```

## Decisiones
- **Reutilización**: los widgets del tablero pasan a `ui/core/widgets/` porque ahora los usan dos pantallas (regla «dos usos → compartido»). Lo que hoy hace `GameScreen` a mano (teclado físico, anuncios, layout, foco final) se saca a `HangmanRoundView`, y los dos modos lo componen. El motor `HangmanGame` no cambia.
- **Alfabeto en el dominio**: lo necesitan la validación de la palabra (dominio) y el teclado (UI). `LetterKeyboard` lo lee de `alphabetFor`.
- **Palabra de la ronda**: `Word(text: palabra en mayúsculas, category: '')`. La categoría vacía nunca se muestra, porque en 2 jugadores no hay pista.
- **Paso de datos a la partida**: `context.go('/two-players/play', extra: match)`. Que `extra` no sobreviva a una recarga en web es justo el comportamiento que pide la HU, y el redirect cubre el caso. ponytail: sin códec de `extra` ni estado global. Techo: si algún día se quiere conservar la partida al recargar, la solución es persistirla, que el usuario descartó.
- **ViewModel**: lo crea `TwoPlayerScreen` en `initState` a partir del `TwoPlayerMatch` y lo libera en `dispose`. Las fases son un enum y no un sealed: ninguna lleva datos propios, porque todo vive en el ViewModel.
- **Anuncios**: letras y final de palabra a través de `HangmanRoundView`. El final en 2 jugadores es «Punto para Leo. Ana 1, Leo 2», y el ganador se anuncia con «¡Ana gana! Ana 3, Leo 1» al entrar en `matchOver`. El error de la palabra se anuncia al pulsar «Listo».
- **Foco**: cada fase pone el foco en su control principal (campo de la palabra, «Estoy listo/a», «Siguiente ronda», «Revancha»). En `guessing` el foco está en el `Focus` del teclado físico, como en HU-02.
- **Movimiento**: el confeti dura 1,5 s y se dibuja con colores de `AppPalette`. Su duración va en `MotionTokens.celebration`. Con `disableAnimations` se pinta la última imagen quieta. Los cambios de fase usan un `AnimatedSwitcher` con `MotionTokens.fade`, sin duración si el movimiento está reducido.
- **Layouts**: en compacto, el marcador es una fila bajo la barra superior. En expandido, va en la columna izquierda sobre el dibujo, junto al tablero. Escribir y pasar el dispositivo son una columna centrada (máx. 480) en los dos tamaños.
- **Privacidad**: los nombres y la palabra solo están en memoria. El campo de la palabra lleva `autocorrect: false`, `enableSuggestions: false` y `obscureText`, para que el teclado del sistema no la aprenda ni la sugiera.

## Tests (test-first)
| Capa | Fichero | Prueba |
|---|---|---|
| unit | `test/domain/models/alphabet_test.dart` | ES 27 letras con Ñ tras N; EN 26 |
| unit | `test/domain/models/secret_word_test.dart` | válidas (tildes, ñ en ES), vacía, espacios/números/símbolos, ñ en EN, < 3, > 12, recorte |
| unit | `test/domain/models/two_player_match_test.dart` | nombres por defecto, empieza escribiendo el 1, punto a quien adivina / a quien escribe, cambio de roles, meta y ganador, revancha a cero |
| unit | `test/ui/two_players/view_models/two_player_view_model_test.dart` | fases writing→handOff→guessing→roundOver→writing (roles cambiados), error de palabra, idioma de la ronda, matchOver, rematch |
| widget | `test/ui/core/widgets/hangman_round_view_test.dart` | teclado físico filtrado, anuncio por letra y final, foco final (lo que hoy prueba game_screen_test y se mueve aquí) |
| widget | `test/ui/one_player/game_screen_test.dart` (cambia poco) | sigue en verde tras extraer `HangmanRoundView` |
| widget | `test/ui/two_players/two_player_setup_screen_test.dart` | campos, límite 12 visible, meta 5 por defecto, Empezar/Volver, a11y, 200 % |
| widget | `test/ui/two_players/two_player_screen_test.dart` | escribir (oculto, ver/ocultar, errores anunciados), pasar, adivinar con marcador, resultado, ganador, revancha, salir con diálogo (cancelar/confirmar), idioma a mitad, compacto/expandido, a11y, 200 % |
| widget | `test/ui/two_players/confetti_test.dart` | anima sin movimiento reducido; estático con él |
| widget | `test/app/app_test.dart` (cambia) | `/two-players` → preparación; `/two-players/play` sin partida → portada |
| integration | `integration_test/two_players_test.dart` | partida a 3 puntos con nombres, revancha (simulador iOS) |

## Alternativas descartadas
- Una sola ruta con la preparación como fase del ViewModel: una recarga dejaría ver la preparación en vez de la portada, y mezclaría un formulario con la partida.
- Copiar el `GameScreen` de HU-02 para 2 jugadores: duplicaría el teclado físico, los anuncios y los layouts.
- `TwoPlayerMatch` inmutable con `copyWith`: más código que mutarlo dentro del ViewModel, que es su único dueño.
- Sealed de fases con datos: todo el estado ya vive en el ViewModel.
- Confeti con un paquete: unas 40 líneas de `CustomPaint` bastan.
