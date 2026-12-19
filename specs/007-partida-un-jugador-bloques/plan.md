# 007 · Partida de un jugador Bloques — plan

## Estructura

| Fichero | Cambio |
|---|---|
| `lib/ui/core/widgets/block_pressable.dart` | `enabled` (por defecto `true`): deshabilitado no se hunde |
| `lib/ui/core/widgets/letter_key.dart` | ficha con `BlockPressable`; recibe su tamaño; acierto girasol, fallo `muted` con la letra tachada; ✓/✗ y semántica como hoy |
| `lib/ui/core/widgets/letter_keyboard.dart` | rejilla con `LayoutBuilder`: columnas = las que caben con teclas de 48 px (máximo 9), tecla cuadrada de 48 a 56 px, 4 px entre teclas |
| `lib/ui/core/widgets/word_slots.dart` | `reveal` opcional (la palabra entera al acabar): las letras no adivinadas se pintan en un hueco relleno (`muted`, con contorno) en vez de subrayado |
| `lib/ui/core/widgets/misses_left.dart` | `total`: texto + fila de `total` puntos (llenos tomate los que quedan, vacíos con contorno); los puntos excluidos de la semántica |
| `lib/ui/core/widgets/hangman_round_view.dart` | pinta el contador de fallos (`status`) mientras se juega; quita `hint` (va en la barra); al acabar pasa `reveal` |
| `lib/ui/core/widgets/game_compact_layout.dart` | barra, marcador, estado, dibujo con el espacio que sobra (mín. 190 px) y tablero; mide con `FillColumn` y solo hace scroll si no cabe (móvil pequeño, texto grande) |
| `lib/ui/core/widgets/fill_column.dart` + `render_fill_column.dart` (nuevos) | columna que da a una pieza lo que dejan las demás sin desbordar; `Expanded` no sirve dentro de un scroll y `IntrinsicHeight` falla con el `LayoutBuilder` del teclado |
| `lib/ui/core/widgets/game_expanded_layout.dart` | estado sobre el tablero; reparto 1:2 (dibujo:tablero); con altura < 500 márgenes y huecos de 8 |
| `lib/ui/one_player/widgets/game_screen.dart` | `HintChip` en las acciones de la barra; sin `MissesLeft` en la barra |
| `lib/ui/two_players/widgets/two_player_screen.dart` | sin `MissesLeft` en la barra (lo pinta la ronda) |
| `lib/ui/one_player/widgets/difficulty_screen.dart` | ancho con poca altura: las tres fichas en fila y el título en `headlineMedium` |
| `lib/ui/core/widgets/pressable.dart` + test, `MotionTokens.pressedScale` | se borran: ya no los usa nadie |
| `integration_test/one_player_test.dart` | revisar los finders (siguen valiendo: textos y `LetterKey`) |

## Presupuesto de altura (393×852, safe 59/34 → 759)

| Elemento | px |
|---|---|
| Márgenes 8 + huecos 4 × 8 | 40 |
| Barra | 48 |
| Fallos | 24 |
| Palabra (hasta 70) | 70 |
| Teclado: 4 filas × (48 + 6 de sombra) + 3 × 4 | 228 |
| Dibujo (`Expanded`) | ≈ 349 |

Horizontal (852×393, safe 59/59/21 → 734×372), margen 8:
- Dibujo a la izquierda (1/3 ≈ 234 px de ancho).
- Tablero a la derecha (≈ 468 px): 9 columnas de 48,4 px → 3 filas (170 px).
- Fallos 24 + palabra ≈ 40 + teclado 170 + huecos = 250 ≤ 300 disponibles.

## Teclado
- `columns = clamp(floor((w + 4) / (48 + 4)), 1, 9)`; `key = min(56, (w − 4·(columns − 1)) / columns)`. Resultado:
  - 393 px (margen 12): 7 columnas de 49,3 px;
  - 375 px: 6 columnas;
  - escritorio: 9 columnas de 56 px, centradas.
- Cada fila centrada; la última puede tener menos teclas.
- El margen horizontal del compacto pasa de 16 a 12 px, para que quepan 7 columnas en 393 px.

## Tests (test-first)
- `LetterKeyboard`:
  - 7 columnas a 369 px de ancho, 6 a 351 y 9 en escritorio;
  - teclas ≥ 48 y ≤ 56;
  - 27 teclas en español y 26 en inglés.
- `LetterKey`:
  - se hunde (`BlockPressable`), y probada ya no;
  - acierto en girasol con ✓, fallo en `muted` tachado con ✗;
  - semántica.
- `WordSlots`: con `reveal`, las letras no adivinadas tienen otro hueco (clave por hueco) y se leen.
- `MissesLeft`: texto + `total` puntos, `remaining` llenos; los puntos no se leen.
- Partida (`game_screen_test`):
  - 393×852 y 852×393 sin scroll y con 12 letras sin desbordar;
  - orden vertical barra → fallos → dibujo → palabra → teclado;
  - pista en la barra (difícil sin pista);
  - safe areas;
  - guías en claro y oscuro;
  - 200 % con scroll;
  - fin sin scroll con los botones abajo;
  - los tests de flujo y anuncios que ya existen.
- Dificultad: 393×852 y 852×393 sin scroll, con las fichas en fila en horizontal.
- Se borra `pressable_test`.

## Alternativas descartadas
- Columnas fijas (7) con teclas encogidas: incumple los 48 px (decisión del usuario).
- Fin de palabra como vista propia: duplicaría foco y anuncios, que ya resuelve el panel.
- Contador de fallos en la barra (como hoy): la HU lo quiere en su propia fila, con los puntos.
