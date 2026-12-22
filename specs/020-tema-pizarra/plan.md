# 020 · Tema Pizarra — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/chalk_drawing_palette.dart` | `ChalkDrawingPalette extends ThemeExtension`: colores del dibujo y del escenario; `light` y `dark`. |
| `lib/ui/core/widgets/chalk_hangman_painter.dart` | `ChalkHangmanPainter extends StagedHangmanPainter`: las 12 fases; la última, dibujada hasta `newPieceDrawn`. |
| `lib/ui/core/widgets/chalkboard_painter.dart` | `ChalkboardPainter`: cuadrícula o borrones de tiza, y los cuatro garabatos. |
| `lib/ui/core/widgets/piece_arrival.dart` | `enum PieceArrival { drop, lightUp, draw }`: cómo llega la pieza nueva. |
| `assets/fonts/PlaypenSans-Variable.ttf`, `assets/fonts/OFL-PlaypenSans.txt` | Letra reducida (135 KB) y su licencia. |

**Cambian:**
- `app_shape.dart`: `radiusControl` y `radiusButton` pasan de `double` a `BorderRadius`; nuevo `pressedTilt` (radianes, 0 por defecto); constante `chalk`.
- Quien lee esos radios deja de envolverlos en `BorderRadius.circular`: `block_button`, `block_choice`, `block_panel` (su `radius` pasa a `BorderRadius?`), `letter_key`, `word_slots`, `theme_panel`, `theme_style_dropdown`, `hint_chip`, `hint_button`, `exit_match_dialog`, `hand_off_view` y `app_theme`.
- `block_pressable.dart`: gira `pressedTilt` al pulsar, junto al encogido.
- `hangman_art.dart`: `arrival` sustituye a `lightsUp`; `painter` recibe además `drawn`.
- `hangman_drawing.dart`: una rama por `PieceArrival`.
- `motion_tokens.dart`: `draw` (500 ms) y `drawCurve` (`Curves.fastOutSlowIn`, la curva de la maqueta).
- `screen_scaffold.dart`, `app_palette.dart` (`chalkLight`, `chalkDark`), `app_theme.dart` (`chalkLight()`, `chalkDark()`; títulos en 800, texto en 600), `app_theme_style.dart` (`chalk`, quinta).
- ARB: `themeChalk`, `hangmanIllustrationChalk`.
- `pubspec.yaml`, `test/flutter_test_config.dart`, `test/helpers/themes.dart`, `CLAUDE.md`.

## Forma
- Contorno 2; profundidades 0; `pressedScale` 0,95; `pressedTilt` −2°.
- `radiusControl` (x/y, desde arriba a la izquierda, en sentido horario): 14/6, 5/13, 12/5, 6/14.
- `radiusButton`: 26/10, 9/24, 22/9, 10/26.

## Paleta (roles de `AppPalette`)
Maqueta salvo lo marcado. Contrastes calculados.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background, surface | `#FFFFFF` | `#234A3E` | maqueta |
| ink | `#26304A` | `#FAFBF4` | maqueta |
| inkSoft | `#45506E` | `#DDEAE2` | *ajustado* por el escenario |
| accent, focusRing / onAccent | `#2450C8` / `#FFFFFF` | `#FFE98A` / `#2B2A10` | maqueta |
| outline | `#5B6788` | `#A9C4B6` | maqueta; 5,6 y 5,3 |
| shadow | transparente | transparente | sin sombra |
| hit / onHit | `#FFE45C` / `#26304A` | `#FAFBF4` / `#1C3D33` | maqueta |
| muted | `#E6EBF4` | `#1C3D33` | maqueta |
| tomato | `#FF8A80` | `#FFA9B8` | claro *ajustado*: el rojo de la maqueta daba 3,4 con texto encima |
| sunflower | `#FFE45C` | `#FFE98A` | *derivado* |
| mint | `#9ADBC0` | igual | *derivado* |
| lilac | `#C9B8F5` | igual | *derivado* |
| cobalt | `#2450C8` | `#A8D8FF` | *derivado* |
| shine / onPiece | `#FFFFFF` / `#26304A` | `#FFFFFF` / `#1C3D33` | *derivado* |
| error / onError | `#A31C15` / `#FFFFFF` | `#FFD6D0` / `#690005` | *ajustado* por el escenario |

`ChalkDrawingPalette` (claro / oscuro):
- `line` (horca y niño): `#26304A` / `#FAFBF4`.
- `yellow` (cuerda, pelo, sol): `#C27A00` (3,5; la maqueta daba 2,8) / `#FFE98A`.
- `red` (camiseta, mejillas, corazón): `#D93A32` / `#FFA9B8`.
- `blue` (pantalón): `#2450C8` / `#A8D8FF`.
- `doodle` (nube y estrella): `#2450C8` / `#FAFBF4`.
- `grain` (motas que rompen la tiza): transparente / `#234A3E`.
- `grid`: `#D3E3F6` / transparente. `smudge`: transparente / blanco 2,8 %.
- `doodleOpacity`: 0,18 / 0,15. *Ajustado*: con el 42 % de la maqueta, un texto sobre un garabato bajaba hasta 1,8.

## Dibujo y escenario
Geometría y grosores de `disenos/pizarra/dibujo-*.svg` y `fondo-*.svg` (lienzos 200×240 y 390×844).
- Cada trazo lleva una segunda pasada al 55 % de grosor, desplazada (1,8, −1,6) y al 70 %.
- El grano es un trazo discontinuo de `grain`, solo en oscuro.
- `newPieceDrawn` reparte la longitud total de la fase entre sus trazos, en orden, con `Path.computeMetrics`. Ojos: aparecen cuando su turno llega.
- Cuadrícula cada 26 px desde la esquina. Los garabatos conservan su tamaño y su centro se reparte en proporción a la pantalla.

## Letra
Playpen Sans variable (100-800), de `google/fonts` (`ofl/playpensans`), sin nombre reservado en su licencia. Reducida con:

    pyftsubset PlaypenSans[wght].ttf --unicodes=U+0020-007E,U+00A0-00FF,U+2013,U+2014,U+2018-201D,U+2022,U+2026,U+2212,U+2190,U+2192 --layout-features=kern,mark,mkmk,ccmp,locl

Comprobado: no falta ningún carácter de los ARB ni de `assets/words/`.
`ponytail:` solo ES y EN; otro idioma obliga a repetir el comando con sus caracteres.

Medido en una copia del proyecto con esta letra en lugar de Lexend: ninguna pantalla de la matriz pide scroll ni corta controles.

## Decisiones
- **`BorderRadius` en `AppShape`** en vez de añadir campos: un solo dato por radio y los temas de radio igual usan `BorderRadius.all`.
- **Texto en 600**, no en 700 como la maqueta: `titleMedium` y `labelLarge` ya son 500 y 600 en todos los temas.
- **Un solo contorno de 2 px y del color `outline`**: la maqueta usa 2,5 px en botones y un borde más oscuro en acento y acierto; el relleno ya los distingue.
- **Letras no acertadas al final**: siguen en su hueco relleno (`WordSlots`), no en gris como la maqueta.

## Rechazado
- Reutilizar la opacidad de la pieza como avance del trazo: ahorra un parámetro, pero dice una cosa y hace otra.
- `drawn` en `StagedHangmanPainter`: solo lo usa Pizarra.
- Un tamaño de letra propio del tema: la medida dice que no hace falta.

## Pruebas (Test-First)
- `app_shape`: radios desiguales, `lerp` y `copyWith` de `pressedTilt`; los otros temas conservan sus medidas.
- `block_pressable`: ladea y encoge al tocar; con movimiento reducido no transforma.
- `chalk_drawing_palette` y contraste: paleta sobre fondo, cuadrícula y garabatos (≥ 4,5:1); trazos ≥ 3:1.
- `chalk_hangman_painter`: 12 fases dentro del lienzo, dormido, y a medio dibujar pinta menos que terminado.
- `hangman_drawing`: un fallo avanza el trazo sin desplazar ni fundir; con movimiento reducido, completo al instante; los otros temas, igual que antes.
- `chalkboard_painter`, `screen_scaffold`: fondo solo con su tema.
- `app_test`: elegir Pizarra cambia letra y fondo. `allThemes` y `layoutThemes` la incluyen.
