# 026 · Tema Polo Norte — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/polar_drawing_palette.dart` | `PolarDrawingPalette extends ThemeExtension`: línea, hielo, traje, bufanda, pico, loma, copo y las dos auroras por modo; nieve y cara, constantes. |
| `lib/ui/core/theme/snow_cap_painter.dart` | `SnowCapPainter`: la nieve del borde superior, recortada a la forma de la pieza. En `theme/`, como `stepped_border.dart`, porque lo usa `AppTheme`. |
| `lib/ui/core/widgets/polar_hangman_painter.dart` | `PolarHangmanPainter extends StagedHangmanPainter`: las 12 fases. |
| `lib/ui/core/widgets/polar_scenery_painter.dart` | `PolarSceneryPainter`: loma, copos y aurora. |
| `assets/fonts/Baloo2-Bold.ttf`, `OFL-Baloo2.txt` | Letra y licencia OFL, de `google/fonts` (`ofl/baloo2`). |

**Cambian:**
- `app_shape.dart`: constante `polar`, sin campos nuevos.
- `app_theme.dart`: `polarLight()`, `polarDark()`. El parámetro `gloss` (color) de `_build` pasa a ser la capa ya hecha (`ButtonLayerBuilder?`): brillo en Plastilina, nieve aquí. Buscar la forma del botón se comparte.
- `app_palette.dart`: `polarLight`, `polarDark`.
- `piece_arrival.dart`, `hangman_drawing.dart`, `hangman_art.dart`: `PieceArrival.roll`. `motion_tokens.dart`: `roll`, `rollCurve`.
- `app_theme_style.dart` (`polar`, octava), `screen_scaffold.dart`.
- ARB: `themePolar`, `hangmanIllustrationPolar`.
- `pubspec.yaml`, `test/flutter_test_config.dart`, `test/helpers/themes.dart`, `CLAUDE.md`.

## Forma, pulsación y nieve
- Contorno 2; `pieceDepth` y `buttonDepth` 4; `radiusControl` 16; `radiusButton` 24; `pressDuration` cero.
- La nieve ocupa los 6 px de arriba de cada `FilledButton` (4 a la vista, bajo el contorno) con un filo de 1,5 px azul hielo debajo. El contorno se pinta encima y conserva su contraste.
- En oscuro la tinta es casi blanca: ninguna letra puede tocar la nieve. Con el texto por encima de 1,15 veces, la tilde de la «Ñ» llegaba a ella, así que teclas y botones quedan sin nieve y las letras crecen hasta el 200 % (usuario, 2026-12-23).

## Letra
Baloo 2 pesa 683 KB por el devanagari y sus cinco pesos. Se incluye solo el peso 700 con los caracteres del español y el inglés, como se hizo con Playpen Sans. La licencia no reserva el nombre. Se comprueba que cubre los ARB y `assets/words/`.

## Paleta (roles de `AppPalette`)
Maqueta salvo lo marcado. Contrastes calculados contra fondo, loma, copo, auroras, pieza y tecla fallada.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#DCEEFB` | `#0B1B33` | maqueta |
| surface | `#FFFFFF` | `#1B3356` | maqueta |
| ink | `#0E2A47` | `#EFF7FF` | maqueta |
| inkSoft | `#35526F` | `#B4CBE6` | maqueta; ≥ 5,7 |
| accent / onAccent | `#1259A7` / `#FFFFFF` | `#7FE7C4` / `#06291F` | maqueta; ≥ 5,8 sobre el fondo |
| focusRing | `#0E2A47` | `#7FE7C4` | claro *ajustado*: el acento daba 1,4 con el contorno |
| outline, shadow | `#44729B` | `#7A9CC6` | maqueta; ≥ 3,3 |
| hit / onHit | `#FFB347` / `#3A2100` | `#FFCE6B` / `#3A2600` | maqueta |
| muted | `#C3DCEF` | `#081428` | maqueta |
| tomato / sunflower / mint / lilac | `#FF8A70` / `#FFC53D` / `#6FD08C` / `#C9B0FF` | igual | *derivado*, los de Selva; texto ≥ 6,3 |
| cobalt | `#1259A7` | `#6FA8FF` | *derivado*; confeti |
| shine / onPiece | `#FFFFFF` / `#0E2A47` | igual | *derivado* |
| error / onError | `#A31515` / `#FFFFFF` | `#FFD6D0` / `#690005` | *derivado*, los de Selva; ≥ 6,6 |

`PolarDrawingPalette`:

| Color | Claro | Oscuro | Nota |
|---|---|---|---|
| line | `#44729B` | `#7596C0` | maqueta; oscuro un punto más bajo para dar 3 con la nieve |
| ice | `#BFE3F7` | `#1F456C` | oscuro *ajustado*: daba 2,1 con la línea |
| suit | `#1A2336` | `#2B3A55` | claro *ajustado*: daba 2,2 con la línea |
| scarf (y cuerda) | `#D7263D` | `#FF5D73` | maqueta; ≥ 4,1 con el fondo |
| beak (y pies) | `#FF8A3D` | `#FF9A52` | maqueta |
| hill | `#EFF7FD` | `#142846` | maqueta, opaca |
| flake | `#FFFFFF` | `#304765` | oscuro *ajustado*: el de la maqueta dejaba el texto en 1,2 |
| aurora, auroraAlt | — | `#1B3A48`, `#28325C` | maqueta, opacas |
| snow, face | `#FFFFFF`, `#17142B` | igual | maqueta |

## Dibujo y fondo
- Geometría de `disenos/polo-norte/dibujo-*.svg`. La nieve de la viga baja a quedar dentro: en la maqueta tapaba el contorno.
- Los carámbanos van con la viga (fase 3), la bufanda con el cuerpo (fase 8) y cada pie con su pierna.
- Pico igual dormido y despierto; dormido, dos párpados cerrados. Nunca asustado.
- `roll`: la pieza nueva empieza 30 unidades a la izquierda, girada −20° sobre su centro y transparente, y rueda a su sitio (los valores de la maqueta). Usa `pivoted` y `newPieceOpacity`, que ya existen; viaja por los argumentos `drawn` y `opacity`.
- `MotionTokens.roll`: 450 ms, `easeOut`, sin rebote.
- Fondo: la loma y las auroras se estiran con la pantalla; los 34 copos conservan su tamaño y se reparten.

## Decisiones
- **Se ajustan los rellenos del dibujo, no la línea** — usuario (2026-12-23).
- **Nieve por dentro del contorno, con filo azul hielo** — usuario (2026-12-23).
- **Foco azul marino en claro** — usuario (2026-12-23).
- **Llegada y pulsación, las de la maqueta; de golpe con movimiento reducido** — HU.

## Rechazado
- Nieve como campo de `AppShape`: obligaría a cambiar cada pieza que se pinta. La capa de los botones ya existe.
- Copos solo en los bordes: con el color ajustado el texto se lee encima.
- Fuente completa: 683 KB para dos idiomas.

## Pruebas (Test-First)
- `app_shape`, `polar_theme`: forma, letra, paleta, dibujo y capa de nieve; el brillo de Plastilina no cambia.
- `snow_cap_painter`: alto, filo y recorte. Letras fuera de la nieve al 100 % y a 1,15 veces; sin nieve por encima.
- Contraste: paleta sobre loma, copo y auroras; línea ≥ 3:1 con fondo, loma, hielo, traje y nieve.
- `polar_hangman_painter`: 12 fases dentro del lienzo, dormido, pieza a medio rodar.
- `hangman_drawing`: rueda, aparece y se asienta; con movimiento reducido, de golpe; descripción ES/EN.
- `polar_scenery_painter`, `screen_scaffold`: fondo solo con su tema, aurora solo en oscuro.
- `app_test`, `allThemes`, `layoutThemes` y `withoutScenery`.
