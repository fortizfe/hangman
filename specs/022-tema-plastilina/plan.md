# 022 · Tema Plastilina — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/clay_drawing_palette.dart` | `ClayDrawingPalette extends ThemeExtension`: escenario por modo (`light`, `dark`); los colores del dibujo, iguales en los dos, son constantes. |
| `lib/ui/core/widgets/clay_hangman_painter.dart` | `ClayHangmanPainter extends StagedHangmanPainter`: las 12 fases. |
| `lib/ui/core/widgets/clay_scenery_painter.dart` | `ClaySceneryPainter`: ondas y bolitas. |
| `assets/fonts/Sniglet-Regular.ttf`, `Sniglet-ExtraBold.ttf`, `OFL-Sniglet.txt` | Letra (75 + 74 KB) y licencia, de `google/fonts` (`ofl/sniglet`). |

**Cambian:**
- `app_shape.dart`: `pressedScaleX` (igual a `pressedScale` si no se da) y constante `clay`.
- `block_pressable.dart`: escala a lo ancho con `pressedScaleX`.
- `app_theme.dart`: `clayLight()`, `clayDark()`. En `_build`, `uiWeight` sustituye a `singleWeight` (peso de todo menos los títulos) y `gloss` añade el brillo.
- `piece_arrival.dart`, `hangman_drawing.dart`, `hangman_art.dart`: `PieceArrival.plop`.
- `app_palette.dart`, `app_theme_style.dart` (`clay`, séptima), `screen_scaffold.dart`.
- ARB: `themeClay`, `hangmanIllustrationClay`.
- `pubspec.yaml`, `test/flutter_test_config.dart`, `test/helpers/themes.dart`, `CLAUDE.md`.

## Forma y pulsación
- Contorno 1,5, `pieceDepth` 4, `buttonDepth` 6.
- Radios 18/15/19/16 (control) y 28/24/30/25 (botón), en orden superior izquierda, superior derecha, inferior derecha, inferior izquierda.
- Pulsada: 1,05 de ancho y 0,88 de alto, bajando su canto, en 120 ms.

## Brillo
Un degradado vertical en `filledButtonTheme.backgroundBuilder`: blanco arriba (25 % en claro, 20 % en oscuro; al 50 %, el texto a dos líneas al 200 % bajaba a 3,86:1) que se apaga al 18 % del alto, y negro al 12 % abajo desde el 78 %. El botón lo pinta bajo su texto y el degradado toma la forma del botón (`FilledButton` no recorta), así que llega a teclas, botones y opciones desde un solo sitio. Paneles, chips y desplegable quedan planos: no son teclas ni botones.

## Letra
Sniglet 800 en los títulos grandes (`displaySmall`, `displayMedium`) y 400 en el resto, también en teclas y palabra. No falta ningún carácter de los ARB ni de `assets/words/`.

Medido en una copia del proyecto con esta letra y estos cantos: ninguna pantalla de la matriz pide scroll.

## Paleta (roles de `AppPalette`)
Maqueta salvo lo marcado. Contrastes calculados contra fondo, onda, pieza y tecla fallada.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#FFDCE3` | `#36231F` | maqueta |
| surface | `#FFF6F7` | `#5A3E36` | maqueta |
| ink / inkSoft | `#43202B` / `#6E3F4D` | `#FFF1EA` / `#E3C3B6` | maqueta; ≥ 5,4 |
| accent, focusRing / onAccent | `#B8325A` / `#FFFFFF` | `#FFB44A` / `#3A2000` | maqueta |
| outline, shadow | `#A0586C` | `#B99080` | claro 3,3; oscuro *ajustado* a 3,4 (la maqueta daba 2,94) |
| hit / onHit | `#8FD9A8` / `#143D24` | igual | maqueta |
| muted | `#F3C3CD` | `#412B26` | maqueta |
| tomato | `#F0788F` | `#FF8C7A` | claro *ajustado*: el texto encima daba 3,75 |
| sunflower / mint / lilac | `#FFCB5C` / `#8FD9A8` / `#C9A2EE` | igual | *derivado*; texto ≥ 6,6 |
| cobalt | `#2A60A6` | `#6FA8F0` | azules del dibujo |
| shine / onPiece | `#FFFFFF` / `#43202B` | igual | *derivado* |
| error / onError | `#8E1616` / `#FFFFFF` | `#FFD6D0` / `#690005` | *derivado*; ≥ 5,9 |

`ClayDrawingPalette`:
- `wave`: `#FBC9D3` / `#452E28`. `waveLine`: blanco 55 % / `#6B4A40` 55 %.
- `balls` (amarilla, verde, azul, roja): `#FFE09A`, `#A6E3BC`, `#A9CEFB`, `#FFAEA3` / `#5E3E00`, `#1B4C31`, `#1F4679`, `#7A2620`. *Ajustado*: sobre las bolitas vivas de la maqueta el texto bajaba hasta 2,1.
- `ballShade`: negro 10 % / 20 %. `ballShine`: blanco 70 % / 6 % (al 15 % el texto bajaba a 3,4).
- Dibujo: los colores de la maqueta, con el borde del poste en `#9A6200` (3,5; daba 2,46) y la cuerda en `#9A6AD4` (3,2 en oscuro; daba 2,6).

## Dibujo y escenario
Geometría de `disenos/plastilina/dibujo-*.svg` y `fondo-*.svg`.
- Cada churro y cada bola lleva alrededor 1,5 unidades de su color de borde. En claro ese contorno da el 3:1 (≥ 3,3); en oscuro lo da el relleno (≥ 3,2).
- `plop`: cae 26 unidades con el muelle de Bloques (`blockSnap`). El pintor deduce el estirón de lo que falta por caer: 0,9 × 1,12 arriba y 1 × 1 en su sitio, desde la base de la pieza. Al rebasar su sitio se aplasta.
- Ondas estiradas al ancho y alto de la pantalla; bolitas de tamaño fijo, repartidas en proporción.

## Decisiones
- **Contorno fino en teclas y botones** — usuario (2026-12-22): la maqueta no lo tiene y la tecla no se distinguía del fondo.
- **Un solo color de canto**: la maqueta oscurece el del botón principal y el de la tecla acertada.
- **La tecla ya usada no se hunde**: igual en todos los temas.
- **La paleta de dibujo cambia de golpe** al pasar de un tema a otro, como en Píxel.

## Rechazado
- Sombras interiores difuminadas como el CSS: piden un pintor propio y el degradado da el mismo efecto.
- Cambiar `pressedScale` a un tamaño de dos ejes: obliga a tocar tres temas y sus tests.
- Un muelle propio de 450 ms: el de Bloques ya rebota.

## Pruebas (Test-First)
- `app_shape`: `pressedScaleX` sigue a `pressedScale`; `copyWith` y `lerp`; valores de `clay`.
- `block_pressable`: la pieza pulsada es más ancha y más baja; quieta con movimiento reducido.
- `clay_theme`: pesos 800 y 400, letra, y brillo solo en este tema; Píxel sigue a 400.
- Contraste: paleta sobre fondo y onda; texto sobre onda, línea, bolitas, sombra y brillo; dibujo ≥ 3:1.
- `clay_hangman_painter`: 12 fases dentro del lienzo, dormido, estirón a mitad de caída y ninguno en reposo.
- `hangman_drawing`: cae y rebota; con movimiento reducido, de golpe; descripción ES/EN.
- `clay_scenery_painter`, `screen_scaffold`: escenario solo con su tema y dentro de la pantalla.
- `app_test`, `allThemes`, `layoutThemes` y `withoutScenery` (la guía de contraste confunde el escenario con el texto, y en Linux más que en macOS).
