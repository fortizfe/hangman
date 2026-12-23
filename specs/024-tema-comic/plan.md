# 024 · Tema Cómic — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/comic_drawing_palette.dart` | `ComicDrawingPalette extends ThemeExtension`: tinta, traje, capa, amarillo y punto por modo (`light`, `dark`); piel, antifaz y ojos, constantes. |
| `lib/ui/core/widgets/comic_hangman_painter.dart` | `ComicHangmanPainter extends StagedHangmanPainter`: las 12 fases. |
| `lib/ui/core/widgets/halftone_painter.dart` | `HalftonePainter`: la trama de puntos. |
| `assets/fonts/ComicNeue-Bold.ttf`, `OFL-ComicNeue.txt` | Letra (56 KB) y licencia, de `google/fonts` (`ofl/comicneue`). |

**Cambian:**
- `app_shape.dart`: constante `comic` y campo `slant`; lo aplican `block_pressable.dart` y `block_panel.dart`.
- `app_theme.dart`: `comicLight()`, `comicDark()`. `app_palette.dart`: `comicLight`, `comicDark`.
- `piece_arrival.dart`, `hangman_drawing.dart`, `hangman_art.dart`: `PieceArrival.burst`.
- `app_theme_style.dart` (`comic`, sexta), `screen_scaffold.dart`.
- ARB: `themeComic`, `hangmanIllustrationComic`.
- `pubspec.yaml`, `test/flutter_test_config.dart`, `test/helpers/themes.dart`, `CLAUDE.md`.

## Forma y pulsación
- Contorno 3,5; `radiusControl` 4; `radiusButton` 6; `pieceDepth` 4; `buttonDepth` 6.
- `AppShape.slant` (0 en los demás temas, 0,5 en Cómic): cuánto se va la sombra a la derecha por cada píxel que baja. Teclas, opciones y paneles, 2 → y 4 ↓; botones, 3 → y 6 ↓.
- La pieza se hunde ese mismo vector. El anillo de foco abarca también la sombra lateral.
- La pieza no reserva ancho para la sombra: se pinta en los 2 px entre teclas y en el margen de la pantalla. Las zonas con scroll, que recortan cuando no cabe todo, dejan a la derecha `AppShape.shadowRoom` (3 px en Cómic, 0 en los demás).

## Letra
Comic Neue 700 en todo (`titleWeight` y `uiWeight`): un solo fichero. La matriz sin scroll y un test de caracteres (ARB y `assets/words/`) lo confirman.

## Paleta (roles de `AppPalette`)
Maqueta salvo lo marcado. Contrastes calculados contra fondo, punto, pieza y tecla fallada.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#FFF4D6` | `#1A1633` | maqueta |
| surface | `#FFFFFF` | `#2D2752` | maqueta |
| ink | `#17142B` | `#FFF8E7` | maqueta; ≥ 13 |
| inkSoft | `#46405F` | `#C9C2E8` | maqueta; ≥ 7,1 |
| accent / onAccent | `#C8102E` / `#FFFFFF` | `#FFD400` / `#17142B` | maqueta; ≥ 4,4 con el fondo |
| focusRing | `#1F63E0` | `#FFD400` | claro *ajustado*: el rojo del acento parecía un error |
| outline, shadow | `#17142B` | `#9C94D6` | maqueta; ≥ 5 |
| hit / onHit | `#FFD400` / `#17142B` | `#4FE0F0` / `#06282E` | maqueta |
| muted | `#EBDDB4` | `#120F26` | maqueta |
| tomato / sunflower / mint / lilac | `#FF7A85` / `#FFD400` / `#5BD6A0` / `#C3A6FF` | igual | *derivado*; texto ≥ 7,1 |
| cobalt | `#1F63E0` | `#5C9BFF` | claro *ajustado*: el azul de la maqueta daba 2,9 sobre los puntos |
| shine / onPiece | `#FFFFFF` / `#17142B` | igual | *derivado* |
| error / onError | `#A31515` / `#FFFFFF` | `#FFD6D0` / `#690005` | *derivado*; ≥ 5,8 |

`ComicDrawingPalette.dot`: `#F0DFB0` / `#2A2450`, opaco. La maqueta usa la tinta al 10 %.

## Dibujo y fondo
- Geometría de `disenos/comic/dibujo-*.svg`. Paneles de la horca con sombra dura de 4 unidades en diagonal. El contorno de tinta da el 3:1 en los dos modos.
- La capa y el emblema van con el cuerpo (fase 8); guantes y botas, con cada brazo y pierna.
- Cara dormida: párpados cerrados blancos sobre el antifaz y la misma sonrisa.
- `burst`: la pieza nueva crece del 30 % al 100 % desde su propio centro con el muelle `MotionTokens.blockSnap`, que ya existe y se pasa un poco. Viaja por el argumento `drawn` del pintor, que ya es el avance de la pieza.
- Trama: puntos de radio 1,6 cada 14 px, desde la esquina, iguales en toda pantalla.

## Decisiones
- **Sombra diagonal corta, 2/4 y 3/6** — usuario (2026-12-23).
- **Con movimiento reducido, de golpe** — usuario (2026-12-23), como en los demás temas.
- **La paleta de dibujo cambia de golpe** al pasar de un tema a otro, como en Arrecife.

## Rechazado
- Dos campos de profundidad lateral (pieza y botón): una proporción basta.
- Reservar a la derecha el ancho de la sombra: descentra las piezas y a 360 px no cabe.
- Un argumento nuevo en `HangmanArt.painter` para la escala: `drawn` ya sirve.

## Pruebas (Test-First)
- `app_shape`: valores de `comic`; `slant` 0 en los demás y en `lerp`/`copyWith`.
- `block_pressable`, `block_panel`: sombra y hundimiento en diagonal; sin `slant`, como hoy; el anillo rodea la sombra.
- `comic_theme`: letra, peso, paleta, forma y dibujo. Contraste: paleta sobre punto y dibujo ≥ 3:1.
- `comic_hangman_painter`: 12 fases dentro del lienzo, dormido, pieza a medio crecer.
- `hangman_drawing`: estalla en su sitio; con movimiento reducido, de golpe; descripción ES/EN.
- `halftone_painter`, `screen_scaffold`: la trama solo con su tema.
- `app_test`, `allThemes`, `layoutThemes` y `withoutScenery`.
