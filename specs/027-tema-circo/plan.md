# 027 · Tema Circo — plan

## Estructura (ficheros)

**Nuevos:**

| Fichero | Qué es |
|---|---|
| `lib/ui/core/theme/circus_drawing_palette.dart` | `CircusDrawingPalette extends ThemeExtension`: línea, piel, oreja, las dos rayas del toldo y bombilla por modo; rojo, amarillo, blanco y cara, constantes. |
| `lib/ui/core/theme/ticket_border.dart` | `TicketBorder extends OutlinedBorder`: rectángulo redondeado con una muesca semicircular a media altura en cada lado; el contorno la sigue. Junto a `stepped_border.dart`. |
| `lib/ui/core/widgets/circus_hangman_painter.dart` | `CircusHangmanPainter extends StagedHangmanPainter`: las 12 fases. |
| `lib/ui/core/widgets/circus_scenery_painter.dart` | `CircusSceneryPainter`: toldo y bombillas, dentro de los márgenes que recibe. |
| `assets/fonts/LilitaOne-Regular.ttf`, `OFL-LilitaOne.txt` | Letra (28 KB, sin recortar) y licencia OFL, de `google/fonts` (`ofl/lilitaone`). |

**Cambian:**
- `app_shape.dart`: constante `circus`; campo `ticket` y método `hitBorder`, la forma de una tecla acertada (la de siempre si no hay `ticket`).
- `letter_key.dart`: la tecla acertada usa `hitBorder`.
- `app_theme.dart`: `circusLight()`, `circusDark()`. `app_palette.dart`: `circusLight`, `circusDark`.
- `piece_arrival.dart`, `hangman_drawing.dart`, `hangman_art.dart`: `PieceArrival.inflate`. `motion_tokens.dart`: `roll` y `rollCurve` pasan a llamarse `arrive` y `arriveCurve`, porque las dos llegadas duran lo mismo.
- `app_theme_style.dart` (`circus`, novena), `screen_scaffold.dart` (pasa los márgenes seguros al fondo).
- ARB: `themeCircus`, `hangmanIllustrationCircus`.
- `pubspec.yaml`, `test/flutter_test_config.dart`, `test/helpers/themes.dart`, `CLAUDE.md`.

## Forma y pulsación
- Contorno 2,5; `pieceDepth` y `buttonDepth` 5; `radiusControl` 12; `radiusButton` la mitad de `AppSpacing.buttonHeight`, como Arrecife: píldora en los botones, y los diálogos no se deforman.
- `pressedScale` 0,9 y `pressedScaleX` 1,05.
- Muesca de 5 px de radio. Solo cambia la forma de la tecla: el canto de `BlockPressable` sigue entero y se ve por la muesca. El anillo de foco no se ve afectado porque una tecla acertada ya no recibe foco.
- La letra más ancha, la «W», mide 32 px al 200 % y entre muescas quedan 33. No cabe: en una tecla acertada, la letra que no entra se encoge (`FittedBox`); las demás crecen hasta el 200 %.

## Letra
Lilita One tiene un solo peso: 400 en todo (`titleWeight` y `uiWeight`). Cubre los ARB y `assets/words/` (comprobado).

## Paleta (roles de `AppPalette`)
Maqueta salvo lo marcado. Contrastes calculados contra fondo, toldo, bombillas, pieza y tecla fallada.

| Rol | Claro | Oscuro | Nota |
|---|---|---|---|
| background | `#FFF1E0` | `#24091A` | maqueta |
| surface | `#FFFFFF` | `#47162F` | maqueta |
| ink | `#3B0D1E` | `#FFF1E0` | maqueta |
| inkSoft | `#6A3346` | `#E5BFC9` | maqueta; ≥ 6,1 |
| accent / onAccent | `#B0102F` / `#FFFFFF` | `#FFC93C` / `#3B0D1E` | maqueta; ≥ 4,6 |
| focusRing | `#1C7C8C` | `#FFC93C` | claro *ajustado*: el acento daba 1,4 con el contorno y parecía un error |
| outline, shadow | `#7A2438` | `#C9788F` | maqueta; ≥ 3,2 |
| hit / onHit | `#FFC93C` / `#3B0D1E` | `#5FE0C8` / `#05302A` | maqueta |
| muted | `#F1D8BF` | `#180511` | maqueta |
| tomato / sunflower / mint / lilac | `#FF8A70` / `#FFC93C` / `#6FD08C` / `#C9B0FF` | igual | *derivado*; texto ≥ 7,2 |
| cobalt | `#1C7C8C` | `#5FE0C8` | *derivado*; confeti |
| shine / onPiece | `#FFFFFF` / `#3B0D1E` | igual | *derivado* |
| error / onError | `#A31515` / `#FFFFFF` | `#FFD6D0` / `#690005` | *derivado*, los de Selva; ≥ 5,1 |

`CircusDrawingPalette`:

| Color | Claro | Oscuro | Nota |
|---|---|---|---|
| line | `#3B0D1E` | `#24091A` | *ajustado*: el contorno de la maqueta daba 1,7 con el rojo y 1,1 con el elefante. En oscuro es el fondo |
| red (constante) | `#D02846` | igual | *ajustado*, un punto más claro: 3,2 y 3,6 con la línea |
| yellow, white, face (constantes) | `#FFC93C`, `#FFFFFF`, `#17142B` | igual | maqueta |
| skin / ear | `#9AA7C7` / `#C9D2EA` | `#8D9AC0` / `#C3CCE8` | maqueta |
| awning / awningAlt | `#F8C9BE` / `#FFFFFF` | `#5A3A14` / `#47162F` | *ajustado*: el texto de arriba cae encima |
| bulb | `#FFC93C` | `#5A3A14` | oscuro *ajustado*, igual motivo |

## Dibujo y fondo
- Geometría de `disenos/circo/dibujo-*.svg`. La cuerda lleva también línea: amarilla sobre crema daba 1,4.
- El banderín va con la viga (fase 3), el gorro y las orejas con la cabeza (fase 6), la trompa con la cara (fase 7) y el cuello de payaso con el cuerpo (fase 8).
- Cara dormida: dos párpados cerrados y la misma trompa. Nunca asustada.
- `inflate`: la pieza nueva empieza al 40 % de ancho y al 20 % de alto sobre su centro, transparente, y crece hasta su sitio (los valores de la maqueta). Usa `pivoted` y `newPieceOpacity`; viaja por los argumentos `drawn` y `opacity`. 450 ms, `easeOut`, sin rebote.
- Toldo: rayas de unos 39 px que se reparten en el ancho, 34 px de alto por debajo del margen seguro de arriba, que rellenan. Bombillas de 5 px de radio cada 30 px, a 12 px del margen seguro de abajo. Los controles se pintan encima.

## Decisiones
- **Línea granate oscura y colores vivos en el dibujo** — usuario (2026-12-23).
- **Toldo suave, del tamaño de la maqueta** — usuario (2026-12-23).
- **Foco turquesa en claro** — usuario (2026-12-23).
- **La muesca deja ver el canto, que no se recorta** — HU.
- **Pulsación y llegada, las de la maqueta; de golpe con movimiento reducido** — HU.

## Rechazado
- Quitar el canto a la tecla acertada, como en la maqueta: la HU pide no recortarlo.
- Recortar la muesca también en el canto: van a distinta altura y no coincidirían.
- Radio de 999 px: los diálogos usan el mismo y quedarían como un óvalo.

## Pruebas (Test-First)
- `app_shape`, `circus_theme`: forma, letra, peso, paleta y dibujo.
- `ticket_border`: muescas, contorno que las sigue y escala. `letter_key`: solo la tecla acertada de Circo va picada, conserva el canto y ninguna letra toca las muescas al 200 %.
- Contraste: paleta sobre toldo y bombillas; línea ≥ 3:1 con todo lo que separa; colores del dibujo ≥ 3:1 con el fondo en oscuro.
- `circus_hangman_painter`: 12 fases dentro del lienzo, dormido, pieza a medio inflar.
- `hangman_drawing`: se infla, aparece y se asienta; con movimiento reducido, de golpe; descripción ES/EN.
- `circus_scenery_painter`, `screen_scaffold`: solo con su tema, y toldo y bombillas dentro de la zona segura.
- `app_test`, `allThemes`, `layoutThemes` y `withoutScenery`.
