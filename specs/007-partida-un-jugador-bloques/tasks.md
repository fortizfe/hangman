# 007 · Partida de un jugador Bloques — tareas

Rama: `hu-002-03-partida-un-jugador-bloques-HANGMAN-10` · PR: `feat: partida de un jugador Bloques sin scroll en iPhone (HANGMAN-10)`

0. Commit de este diseño — `docs: diseño de la partida de un jugador Bloques (HANGMAN-10)`.
1. **Teclas-ficha** — `flutter-design` + `test-first` — `BlockPressable.enabled`; `LetterKey` con `BlockPressable`, girasol ✓, gris tachado ✗; se borran `Pressable` y `pressedScale`. `feat: teclas-ficha que se hunden (HANGMAN-10)`
2. **Teclado-rejilla** — `flutter-design` + `test-first` — columnas según el ancho (7, o 6 si no caben 48 px; hasta 9). `feat: teclado en rejilla de 7 columnas (HANGMAN-10)`
3. **Fallos y huecos** — `test-first` — `MissesLeft` con puntos; `WordSlots.reveal`. `feat: puntos de fallos y letras no adivinadas resaltadas (HANGMAN-10)`
4. **Partida sin scroll** — `flutter-architecture` + `flutter-design` + `test-first` — layouts compacto y ancho, contador en la ronda, pista en la barra (1 jugador y 2 jugadores). `feat: partida sin scroll en iPhone (HANGMAN-10)`
5. **Dificultad** — `test-first` — fichas en fila en horizontal. `feat: dificultad sin scroll en horizontal (HANGMAN-10)`
6. **Revisión** — gates, comprobaciones de arquitectura, `integration_test` si se puede ejecutar, `flutter build web` y el simulador (vertical y horizontal).
