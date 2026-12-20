# 012 · Partida sin scroll en móviles bajos — plan

## Ficheros

| Fichero | Cambio |
|---|---|
| `lib/ui/core/theme/app_spacing.dart` | `tallHeight = 740`: alto útil (dentro del `SafeArea`) por debajo del cual el layout compacto se aprieta. Va junto a `shortHeight` (500), que sigue marcando el horizontal bajo. |
| `lib/ui/core/widgets/letter_keyboard.dart` | Columnas: tantas como quepan con teclas de 48 px y un hueco de **al menos 2 px** (`minGap`), hasta 9. El hueco crece hasta 4 px (`gap`) si sobra sitio. Parámetro nuevo `maxKeySize` (por defecto `LetterKey.maxSize`). La tecla mide `clamp(48, maxKeySize)`. |
| `lib/ui/core/widgets/app_top_bar.dart` | Hueco opcional `center`: `Wrap(spaceBetween)` con `[leading, center, trailing]`. Si no cabe en una línea, pasa a la siguiente, como hoy. |
| `lib/ui/core/widgets/hangman_round_view.dart` | Construye él la barra: `topBar` se cambia por `leading` + `actions`, que reenvía a `AppTopBar`. Calcula `short` (expandido y alto < `shortHeight`). En `short`, pasa `MissesLeft` a la barra (`center`) en lugar de a `status`, y `maxKeySize: LetterKey.minSize` al teclado. `scoreboard` pasa a ser `Widget Function(bool oneRow)?`. |
| `lib/ui/core/widgets/misses_left.dart` | Parámetro `stacked`: los puntos encima del texto (< 48 px de alto, unos 190 px de ancho). Se usa en la barra en horizontal bajo. Al implementar se vio que, en fila, los 12 puntos de fácil más la pista no caben en una línea a 640 px y la barra pasaba a dos. |
| `lib/ui/core/widgets/game_compact_layout.dart` | `tight = constraints.maxHeight < AppSpacing.tallHeight` (el `LayoutBuilder` ya está dentro del `SafeArea`). Con `tight`: huecos y relleno vertical de 4 px y `scoreboard(true)`. Sin él, `scoreboard(false)`. Dibujo con un mínimo de **112** px (antes 190). Margen lateral de 6 px en lugar de 12 cuando, con 12, no caben 7 teclas de 48 px con huecos de 2 px (ancho < 372). |
| `lib/ui/core/widgets/game_expanded_layout.dart` | En `short`, la columna del tablero mide como mínimo 448 px (9 × 48 + 8 × 2), y el dibujo se queda con lo que sobra. Fuera de `short` no cambia (tercios). Recibe `scoreboard` ya construido: `HangmanRoundView` le pasa `scoreboard(false)`. |
| `lib/ui/two_players/widgets/scoreboard.dart` | Parámetro `oneRow`. Una fila: `[ScoreCard] playingTo [ScoreCard]`, con las tarjetas en su variante compacta. Si es `false`, como hoy. |
| `lib/ui/two_players/widgets/score_card.dart` | Parámetro `compact`: una sola línea con el nombre (`Flexible`, puntos suspensivos), los puntos y, si adivina, el icono `search_rounded`. La palabra «adivina» solo se quita de la vista. El `Semantics` sigue siendo `scoreOf` + `guessingNow`, con el nombre completo, y el girasol junto con el icono distinguen a quien adivina sin depender del color. |
| `lib/ui/one_player/widgets/game_screen.dart` | Pasa `leading` + `actions` en lugar de `topBar`. |
| `lib/ui/two_players/widgets/two_player_screen.dart` | Lo mismo, y `scoreboard: (oneRow) => Scoreboard(match: …, showGuesser: …, oneRow: oneRow)`. |
| `test/helpers/devices.dart` (nuevo) | Records con nombre de viewport (`(String, Size, EdgeInsets)`): `supportedPortrait`, `supportedLandscape`, `tablets` y `belowRange`, con los tamaños de la HU. `iPhonePortrait`/`iPhoneLandscape` se quedan en `test_app.dart`, que se usan en muchos tests. |

No se crean widgets nuevos: las variantes son parámetros de los que ya
existen, porque comparten datos, semántica y estilo.

## Decisiones de diseño
- **Una regla de columnas para todo el teclado** («caben con hueco ≥ 2 px»).
  Solo cambia el resultado donde el hueco de 4 px quitaba una columna: en
  360-392 px de ancho y en columnas de tablero de unos 400-450 px. En el
  iPhone 16 (369 px de tablero) y en las tablets salen las mismas columnas
  que hoy. Un test fija las columnas a 348, 363, 369, 416 y 448 px.
- **`tight` por la altura útil, no por «¿cabe?»**: es un umbral fijo
  (`tallHeight`), así que el layout no se decide midiendo dos veces.
  - 740 deja como hoy al iPhone 16 (759 útiles), al 412×915 y al 440×956.
  - Aprieta al mini (728), al 393×659 y a todos los Android en Chrome.
  - El 360×800 (752 útiles) sigue sin apretar y cabe gracias al teclado y al
    mínimo del dibujo.
- **El mínimo del dibujo baja a 112 px siempre**: en una pantalla holgada el
  dibujo ya tiene más sitio, así que el mínimo solo actúa cuando falta sitio
  (y con el texto al 200 %, donde así hay menos scroll).
- **Fallos en el centro de la barra en horizontal bajo**: la barra es ancha
  (≥ 640) y sobra hueco entre «Salir» y las acciones. `MissesLeft` se pinta
  una sola vez, en la barra o en `status`, así que el lector de pantalla no
  lo oye dos veces.
- **El marcador en una fila solo en compacto apretado**: en horizontal (640×320
  y 852×330) cabe con las tarjetas de hoy (medido), así que el expandido no
  cambia.
- **Movimiento**: sin animación nueva. Al girar, el layout se recoloca de golpe,
  como hoy; con reducir movimiento, igual.

## Accesibilidad
- Teclas y botones ≥ 48 px en todos los casos (la regla nunca baja de
  `LetterKey.minSize`). Huecos ≥ 2 px entre teclas: el contorno de 3 px las
  sigue separando.
- Contraste: la tarjeta compacta usa los mismos colores que la de hoy
  (girasol/`onPiece`, `surface`/`ink`), así que mantiene el contraste AA en
  claro y oscuro.
- `Semantics`: el marcador, los fallos y el dibujo se leen igual que hoy. El
  nombre recortado se lee entero.
- Texto al 200 %: la columna compacta sigue en `SingleChildScrollView` como
  red; el expandido sigue con su `SingleChildScrollView` en el tablero.
- Teclado físico y foco: no cambian (el `Focus` sigue en `HangmanRoundView`).

## Tests (test-first)
- `letter_keyboard_test`:
  - 348 px → 7 columnas de 48 y hueco de 2;
  - 363 px → 7 columnas;
  - 369 px (iPhone 16) → 7 columnas, como hoy;
  - 448 px → 9 columnas;
  - con `maxKeySize: 48` las teclas miden 48 aunque sobre sitio;
  - ES y EN → 4 filas a 348 px.
- `app_top_bar_test`: `center` queda entre `leading` y las acciones; con el
  texto grande pasa a otra línea sin desbordar.
- `score_card_test` (nuevo) y casos en `two_player_screen_test`:
  - en compacto, una línea con icono si adivina;
  - el `Semantics` con el nombre completo y «adivina»;
  - un nombre largo se recorta sin desbordar.
- `hangman_round_view_test`:
  - en horizontal bajo (640×320), `MissesLeft` está dentro de `AppTopBar` y
    las teclas miden 48;
  - en vertical, `MissesLeft` está fuera de la barra;
  - el fallo se anuncia una sola vez.
- `game_screen_test`, en `supportedPortrait` + `supportedLandscape` +
  `tablets` (ES y EN):
  - con `expectNoScroll`, `expectControlsInside` y sin excepción;
  - fácil con 12 letras, medio antes y después de la pista, difícil y fin de
    palabra (ganada y perdida);
  - a 393×852 el teclado tiene las mismas teclas y columnas que hoy, y los
    fallos van debajo de la barra;
  - `meetsGuideline` en claro y oscuro a 360×540 y 640×320;
  - texto al 200 % a 360×540 sin excepción;
  - `belowRange` sin excepción.
- `two_player_screen_test`, en la misma matriz:
  - adivinando y en el fin de ronda;
  - a 360×540, el marcador en una fila y el dibujo de 112 px o más;
  - a 393×852, dos tarjetas como hoy;
  - `meetsGuideline` en claro y oscuro a 360×540 y 640×320.
- Los tests actuales del iPhone 16 se mantienen.

## Alternativas descartadas
- **Decidir el layout midiendo el contenido** (dos pasadas o un
  `RenderObject` que elija la variante): más complejo que un umbral, y el
  umbral está respaldado por la medición.
- **Un widget `ScoreStrip` nuevo**: duplicaría datos, semántica y colores de
  `ScoreCard`. Con un parámetro basta.
- **El marcador decide solo su variante leyendo `MediaQuery`**: repetiría la
  regla `tight` del layout. Con el builder, la regla vive en un único sitio.
- **Fallos en la columna del dibujo en horizontal**: el usuario eligió la
  barra.
- **Teclas no cuadradas** (más estrechas que 48): incumpliría el objetivo de
  48 × 48 de Android.
