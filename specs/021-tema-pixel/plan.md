# 021 · Tema Píxel — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/stepped_border.dart` | `SteppedBorder extends OutlinedBorder`: rectángulo con una muesca cuadrada en cada esquina, del ancho del contorno (3 px si no lleva). |
| `lib/ui/core/theme/pixel_drawing_palette.dart` | `PixelDrawingPalette extends ThemeExtension`: colores del dibujo y del escenario; `light` y `dark`. |
| `lib/ui/core/widgets/pixel_hangman_painter.dart` | `PixelHangmanPainter extends StagedHangmanPainter`: las 12 fases. |
| `lib/ui/core/widgets/pixel_landscape_painter.dart` | `PixelLandscapePainter`: colinas, y nubes y sol o luna y estrellas. |
| `assets/fonts/Jersey10-Regular.ttf`, `assets/fonts/OFL-Jersey10.txt` | Letra completa (76 KB) y su licencia, de `google/fonts` (`ofl/jersey10`). |

**Cambian:**
- `app_shape.dart`: `stepped` (falso por defecto), `pressDuration` (`MotionTokens.press` por defecto), constante `pixel` y dos métodos que eligen cómo se pinta una pieza:
  - `border(radius)`: `RoundedRectangleBorder` o `SteppedBorder`.
  - `decoration(...)`: el `BoxDecoration` de hoy, o un `ShapeDecoration` escalonado. Sin radio, un punto redondo.
- Quien pinta piezas usa esos métodos: `block_pressable` (sombra y anillo), `block_panel`, `block_choice`, `letter_key` (tecla e insignia), `misses_left`, `word_slots` (hueco relleno), `theme_style_dropdown`, `hint_chip`, `hint_button` y `app_theme`.
- `block_pressable.dart`: usa `pressDuration`.
- `piece_arrival.dart`, `hangman_drawing.dart`, `hangman_art.dart`: `PieceArrival.hop`.
- `motion_tokens.dart`: `hop` (240 ms) y `hopSteps` (4).
- `app_theme.dart`: `pixelLight()`, `pixelDark()`; `_build` acepta `fontScale` y `singleWeight`.
- `app_palette.dart`, `app_theme_style.dart` (`pixel`, sexta), `screen_scaffold.dart`.
- ARB: `themePixel`, `hangmanIllustrationPixel`.
- `pubspec.yaml`, `test/flutter_test_config.dart`, `test/helpers/themes.dart`, `CLAUDE.md`.

## Forma
Contorno 3, `pieceDepth` 3, `buttonDepth` 5, radios 0, `stepped`, `pressDuration` cero.

## Letra
- Tamaños ×1,32 y altura de línea ÷1,32: la letra se lee igual de grande y cada línea ocupa lo mismo que en los demás temas.
- Todo en peso 400, el único que tiene: pedir más haría que Flutter la engrosara y emborronara los píxeles.
- Comprobado: no falta ningún carácter de los ARB ni de `assets/words/`, y «Ñ» y «g» caben en la línea de 1,2.

Medido en una copia del proyecto con esta letra, estos cantos y radio 12: ninguna pantalla de la matriz pide scroll. Sin dividir la altura de línea, 26 comprobaciones pedían hasta 41 px.

## Paleta (roles de `AppPalette`)
Maqueta salvo lo marcado. Contrastes calculados contra fondo, colina, pieza y tecla fallada.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#FFE37A` | `#2C1040` | maqueta |
| surface | `#FFFFFF` | `#4A2768` | maqueta |
| ink / inkSoft | `#2E1440` / `#583A6B` | `#FFF3FF` / `#DABFE8` | maqueta; ≥ 5,6 |
| accent, focusRing / onAccent | `#A3216E` / `#FFFFFF` | `#FFD23F` / `#2C1040` | maqueta |
| outline, shadow | `#2E1440` | `#B184CF` | maqueta; 9,8 y 3,97 |
| hit / onHit | `#5FD66B` / `#12331A` | igual | maqueta |
| muted | `#F1C34A` | `#231033` | maqueta |
| tomato | `#FF7B6B` | igual | *ajustado*: con el rojo de la maqueta el texto encima daba 3,8 |
| sunflower / mint / lilac | `#FFD23F` / `#7FE08A` / `#C9A2EE` | igual | *derivado*; texto ≥ 7,6 |
| cobalt | `#7A3FB0` | `#C99BF5` | morados del dibujo |
| shine / onPiece | `#FFFFFF` / `#2E1440` | igual | *derivado* |
| error / onError | `#9C1D1D` / `#FFFFFF` | `#FFD6D0` / `#690005` | *derivado*; ≥ 4,8 |

`PixelDrawingPalette` (claro / oscuro):
- Horca `wood`, `woodLight`, `woodDark`: `#7A3FB0`, `#AE78DC`, `#51217D` / `#9C5BD6`, `#C99BF5`, `#6A2FA3`.
- `brace`: `#A85A00` (3,5; la maqueta daba 1,6) / `#F2A32B`.
- `chain`: `#6B7090` (3,3; la maqueta daba 2,5) / `#C9CCE0`.
- Robot `metal`, `metalLight`, `metalDark`: `#1A7093`, `#4CC3E8`, `#0F4C66` / `#4CC3E8`, `#B5F0FF`, `#1F83AB`. Claro *ajustado*: el celeste de la maqueta daba 1,4 en brazos y piernas.
- Cuerpo `chest`: `#D02F2F` (3,5) / `#E23B3B` (3,35).
- `hill`: `#FFD04F` / `#3C1A55`.
- `cloud` (nubes y sol): blanco 78 % / transparente.
- `moon`: transparente / `#573871`. `star`: transparente / `#FFF3FF` al 20 %. *Ajustado*: sobre la luna amarilla y las estrellas al 55 % de la maqueta, el texto no llegaba a 4,5.
- Iguales en los dos modos: césped, tierra, pantalla y luz de la cara, brillo y sombra del pecho.

## Dibujo y escenario
Geometría de `disenos/pixel/dibujo-*.svg` y `fondo-*.svg`.
- Rectángulos sin suavizado de bordes: sin él no se ven costuras entre bloques al escalar.
- La pieza nueva cae 20 unidades en 4 saltos de 5, el tamaño de un píxel del dibujo.
- Colinas en columnas de 10 px sobre el 66 % del alto; el perfil de la maqueta se repite en espejo a lo ancho.
- Nubes, sol, luna y estrellas conservan su tamaño y se reparten en proporción a la pantalla.

## Decisiones
- **`BoxDecoration` se mantiene para los temas redondeados**: se pintan exactamente igual que hoy.
- **La paleta de dibujo cambia de golpe, no se mezcla**, al pasar de un tema a otro: encaja con el tema y ahorra 17 interpolaciones.
- **Campos de texto con esquinas rectas**: `OutlineInputBorder` no admite muescas.
- **Un solo contorno de 3 px**: la maqueta usa 4 en los botones.
- **La tecla fallada conserva su canto**: la maqueta se lo quita; es igual en todos los temas.

## Rechazado
- Imitar la muesca con radios pequeños: se ve redonda.
- Un widget de pieza propio de Píxel: duplicaría pulsación, foco y semántica.
- Reducir Jersey 10: ya pesa menos que las demás.

## Pruebas (Test-First)
- `stepped_border`: muescas en las cuatro esquinas, con y sin contorno; `copyWith` y `scale`.
- `app_shape`: `border` y `decoration` redondeadas igual que hoy, escalonadas con Píxel; `lerp`.
- `block_pressable`: con duración cero está abajo en el primer fotograma.
- `app_theme`: letra ×1,32, misma altura de línea que Bloques y un solo peso.
- Contraste: paleta sobre fondo, colina, nube, luna y estrella; dibujo ≥ 3:1 sobre fondo y colina.
- `pixel_hangman_painter`: 12 fases dentro del lienzo, dormido, sin suavizado.
- `hangman_drawing`: los 4 saltos; con movimiento reducido, de golpe; los demás temas, igual.
- `pixel_landscape_painter`, `screen_scaffold`: escenario solo con su tema y a cualquier tamaño.
- `app_test`, `allThemes` y `layoutThemes`.
