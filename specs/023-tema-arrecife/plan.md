# 023 · Tema Arrecife — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/reef_drawing_palette.dart` | `ReefDrawingPalette extends ThemeExtension`: coral, arena, traje y escenario por modo (`light`, `dark`); latón, cristal y cara, iguales en los dos, son constantes. |
| `lib/ui/core/widgets/reef_hangman_painter.dart` | `ReefHangmanPainter extends StagedHangmanPainter`: las 12 fases. |
| `lib/ui/core/widgets/reef_scenery_painter.dart` | `ReefSceneryPainter`: agua, rayos, algas, peces, burbujas y puntos de luz. |
| `assets/fonts/Quicksand-Variable.ttf`, `OFL-Quicksand.txt` | Letra (125 KB) y licencia, de `google/fonts` (`ofl/quicksand`). |

**Cambian:**
- `app_shape.dart`: constante `reef` y `maxKeyTextScale`; `letter_key.dart` lo aplica.
- `app_theme.dart`: `reefLight()`, `reefDark()`, radio máximo de los campos.
- `motion_tokens.dart`, `piece_arrival.dart`, `hangman_drawing.dart`, `hangman_art.dart`: `PieceArrival.floatUp`.
- `app_palette.dart`, `app_theme_style.dart` (`reef`, octava), `screen_scaffold.dart`.
- ARB: `themeReef`, `hangmanIllustrationReef`.
- `pubspec.yaml`, `test/flutter_test_config.dart`, `test/helpers/themes.dart`, `CLAUDE.md`.

## Forma y pulsación
- Contorno 1,5; `pieceDepth` y `buttonDepth` 0; `pressedScale` 0,92 en 120 ms.
- `radiusControl` 28: la mitad de la tecla más grande (56), así que toda tecla es un círculo, y chips y opciones de 48 px, píldoras. `radiusButton` 32, como Cristal.
- Con texto grande, la letra de la tecla crece hasta el 170 % (`AppShape.maxKeyTextScale`): al 200 %, el rabo de la «Q» de Quicksand salía del círculo de 48 px. Los demás temas y el resto de textos siguen hasta el 200 %.
- En los campos de texto el radio se limita a 20: con 28 la etiqueta flotante caía sobre la curva.
- Objetivo táctil: la tecla sigue ocupando un cuadrado de 48 px o más. El botón de Material lleva al centro los toques de las esquinas; se comprueba con un test.

## Letra
Quicksand 700 en todo (`titleWeight` y `uiWeight`). No falta ningún carácter de los ARB ni de `assets/words/`.

Medido en una copia del proyecto con esta letra y esta forma: ninguna pantalla de la matriz pide scroll.

## Paleta (roles de `AppPalette`)
Maqueta salvo lo marcado. Contrastes calculados contra agua (arriba y abajo), alga, pieza y tecla fallada.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#C3F0EA` | `#04232D` | maqueta |
| surface | `#F2FFFD` | `#0D4152` | maqueta |
| ink | `#07363F` | `#E9FFFC` | maqueta; ≥ 7,6 |
| inkSoft | `#1A4C55` | `#A5D8D8` | claro *ajustado*; ≥ 5,5 |
| accent, focusRing / onAccent | `#0B6670` / `#FFFFFF` | `#6FF0D0` / `#00332B` | maqueta; ≥ 3,9 con el fondo |
| outline | `#246E75` | `#4F9FA8` | claro *ajustado*: con las algas daba 2,1; ahora ≥ 3,4 |
| shadow | transparente | transparente | sin canto |
| hit / onHit | `#FFD36B` / `#3F2A00` | igual | maqueta |
| muted | `#A5E2DC` | `#062C38` | maqueta |
| tomato | `#F58A7A` | `#FF8A75` | claro *ajustado*: el texto encima daba 3,5 |
| sunflower / mint / lilac | `#FFD36B` / `#7FDDB8` / `#B9B6FF` | igual | *derivado*; texto ≥ 6,9 |
| cobalt | `#17758A` | `#6FC3D6` | azules del traje |
| shine / onPiece | `#FFFFFF` / `#07363F` | igual | *derivado* |
| error / onError | `#8E1616` / `#FFFFFF` | `#FFD6D0` / `#690005` | *derivado*; ≥ 5,4 |

`ReefDrawingPalette`, escenario (colores opacos, para que dos algas cruzadas no sumen):
- `depth` (agua del fondo): `#8EDDD8` / `#07394A`. `ray`: blanco 22 % / `#6FF0D0` 3,5 %.
- `weed`: `#7DD6CC` / `#0B4652`. *Ajustado* en claro.
- `fish`, `fishAlt`: `#FFC27A`, `#FFB3A6` / `#744E0F`, `#7A342E`. *Ajustado*: el texto sobre los peces vivos de la maqueta bajaba a 1,3.
- `bubble`: blanco / `#1A5F60`. `glimmer` (puntos de luz): transparente / `#1A5F60`. *Ajustado* en oscuro por lo mismo.

Dibujo: los colores de la maqueta, con el borde de la arena en `#8A5F28` y el del latón en `#8A5C08` en claro (daban 2,5) y la arena oscura en `#7F949B` (daba 2,96).

## Dibujo y escenario
Geometría de `disenos/arrecife/dibujo-*.svg` y `fondo-*.svg`.
- Cada pieza lleva alrededor 1,5 unidades de su color de borde, como en Plastilina. En claro ese contorno da el 3:1; en oscuro lo da el relleno.
- `floatUp`: la pieza empieza 34 unidades por debajo y sube en 700 ms con la curva de la maqueta (`Cubic(.22, 1, .36, 1)`), mientras pasa de transparente a opaca con el mismo avance. Usa `newPieceDrop` negativo y `newPieceOpacity`, que ya existen.
- Rayos y algas se estiran al ancho y alto de la pantalla; peces, burbujas y puntos tienen tamaño fijo y se reparten en proporción.

## Decisiones
- **Con movimiento reducido, de golpe** — usuario (2026-12-23), como en Pizarra, Píxel y Plastilina.
- **Sin media luna de luz en las teclas** — usuario (2026-12-23).
- **El borde de la tecla acertada y del botón principal es el contorno común**: la maqueta les da otro color. Igual que en los demás temas.
- **La paleta de dibujo cambia de golpe** al pasar de un tema a otro, como en Píxel y Plastilina.

## Rechazado
- Un `BoxShape.circle` propio para las teclas: el radio 28 ya da el círculo.
- Dos animaciones (opacidad 400 ms y subida 700 ms): con la curva de la maqueta la pieza ya se ve casi entera a los 200 ms.
- Una clase común para los pintores de Plastilina y Arrecife: comparten el contorno, no la forma de sombrear.

## Pruebas (Test-First)
- `app_shape`: valores de `reef`; `letter_key`: con la forma `reef`, un toque en la esquina del cuadrado cuenta.
- `reef_theme`: letra, peso 700, paleta, forma y dibujo.
- Contraste: paleta sobre agua y alga; texto sobre rayos, algas, peces y burbujas; dibujo ≥ 3:1.
- `reef_hangman_painter`: 12 fases dentro del lienzo, dormido.
- `hangman_drawing`: sube desde abajo mientras aparece; con movimiento reducido, de golpe; descripción ES/EN.
- `reef_scenery_painter`, `screen_scaffold`: escenario solo con su tema y dentro de la pantalla.
- `app_test`, `allThemes`, `layoutThemes` y `withoutScenery`.
