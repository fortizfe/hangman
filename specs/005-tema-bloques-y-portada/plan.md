# Plan 005 — Tema Bloques y portada lista para iPhone

## Estructura

```
lib/ui/core/theme/app_palette.dart        (cambia) roles Bloques; se van pink/lavender/butter/face/onPastel/hairline
lib/ui/core/theme/app_theme.dart          (cambia) escala tipográfica Bloques, botones, selector y campos con contorno de 3 px
lib/ui/core/theme/app_spacing.dart        (cambia) radios Bloques, alto de botón 64, profundidad de ficha 6, contorno 3, corte de altura baja 500
lib/ui/core/theme/motion_tokens.dart      (cambia) se va pressedScale (la ficha se hunde, no encoge)
lib/ui/core/widgets/block_pressable.dart  (nuevo)  sombra sólida + hundirse al pulsar + anillo de foco de teclado
lib/ui/core/widgets/block_button.dart     (renombra kawaii_button.dart) botón-ficha principal/secundario sobre BlockPressable
lib/ui/core/widgets/pressable.dart        (se queda) solo lo usa LetterKey; se borra en HU-03
lib/ui/home/widgets/home_compact_layout.dart   (cambia) sin scroll si cabe (SliverFillRemaining); dibujo flexible
lib/ui/home/widgets/home_expanded_layout.dart  (cambia) también en poca altura (horizontal del iPhone)
lib/ui/home/widgets/home_title.dart       (cambia) título 56/44 w700
lib/ui/home/widgets/mode_buttons.dart     (cambia) BlockButton en acento
lib/ui/**                                 (cambia, solo colores) los ~11 widgets que usan pink/mint/lavender/butter/face/onPastel
lib/ui/two_players/widgets/two_player_setup_screen.dart (cambia) SafeArea (era el único Scaffold sin ella)
web/index.html, web/manifest.json         (cambian) viewport-fit=cover, theme-color claro/oscuro, fondo, touch-action, icono 180
web/icons/*.png, web/favicon.png          (regenerados) + web/icons/Icon-180.png (nuevo, apple-touch-icon)
tool/generate_icons.dart                  (nuevo) genera los PNG con `flutter test tool/generate_icons.dart`
tool/monster_icon_painter.dart            (nuevo) pinta la cabeza del monstruito sobre cobalto
CLAUDE.md                                 (cambia) Design: estilo Bloques
```

## Tokens (`AppPalette`)

Se conserva la clase `AppPalette` (ThemeExtension) y se cambian sus roles: así nadie
importa un fichero nuevo y el diff queda en los valores.

| Rol | Claro | Oscuro | Uso |
|---|---|---|---|
| `background` | `#F2F4FA` | `#14142A` | fondo de pantalla, web y PWA |
| `surface` | `#FFFFFF` | `#24244A` | botón secundario, teclas, campos, fichas |
| `ink` / `inkSoft` | `#1B1B3A` / `#4A4A6A` | `#F4F4FF` / `#B8B8D6` | texto principal / secundario |
| `accent` / `onAccent` | `#2F5BEA` / `#FFFFFF` | `#FFC83D` / `#1B1B3A` | botón principal, opción elegida |
| `outline` | `#1B1B3A` | `#8C8CB8` | contorno de 3 px de fichas y campos |
| `shadow` | `#1B1B3A` | `#05050F` | sombra sólida bajo las fichas |
| `tomato`, `sunflower`, `mint` | `#FF5A4E`, `#FFC83D`, `#34C79A` | iguales | piezas y fichas de color |
| `lilac` | `#8E6CF5` | `#A58BFF` | monstruo e icono; nunca con texto |
| `onPiece` | `#1B1B3A` | `#1B1B3A` | texto sobre tomate/girasol/menta |
| `muted` | `#E1E4EE` | `#1A1A33` | tecla ya probada (texto en `ink`) |
| `focusRing` | `#2F5BEA` | `#FFC83D` | anillo de foco de teclado |
| `error` / `onError` | `#B3261E` / `#FFFFFF` | `#FFB4AB` / `#690005` | errores de validación |

Contrastes calculados: ink/fondo 15,1 y 16,5; inkSoft/fondo 7,7 y 9,3; onAccent/accent
5,5 y 10,7; onPiece sobre tomate 5,4, girasol 10,7 y menta 7,7; contorno/fondo 15,1 y
5,6; focusRing/fondo 5,0 y 11,7. El test de contraste los fija.

**Migración de los widgets actuales (solo colores, sin tocar su distribución)**:
`pink` → `accent`/`onAccent`; `butter` → `sunflower`/`onPiece`; `mint` → `mint`/`onPiece`;
`lavender` → `lilac` donde no hay texto y `sunflower` donde lo hay; `onPastel` →
`onPiece`; `hairline` → `outline`. En el pintor actual, `face` → `sunflower` (los ojos en
`onPiece` siguen viéndose en los dos temas) hasta que HU-02 lo sustituya.

## Tipografía y medidas
- Fredoka (ya en el bundle). `displayMedium` 56/1.05 w700, tracking −0.5 (título en
  compacto y ancho); `displaySmall` 44/1.1 w700 (título en altura baja); botones
  `titleLarge` 22 w600. El resto de la escala no cambia.
- `AppSpacing`: `buttonHeight 64` (sustituye a `modeButtonHeight 72`), `radiusButton 20`,
  `radiusControl 14`, `blockDepth 6`, `outlineWidth 3`, `shortHeight 500`.

## `BlockPressable` (nuevo) y `BlockButton` (renombrado)
- **BlockPressable**(`child`, `borderRadius`): pinta detrás del hijo una forma igual
  en `shadow`, desplazada `blockDepth`; un `Listener` marca *pulsado* en pointer-down
  y el hijo se traslada `blockDepth` hacia abajo (`AnimatedSlide`/`Transform`, 120 ms
  ease-out) tapando la sombra; vuelve en up/cancel. Con
  `MediaQuery.disableAnimationsOf` → opacidad 0,7 y sin traslación. Un `Focus` que no
  toma foco (`canRequestFocus: false`, `skipTraversal: true`) escucha si el foco entra
  en el hijo y, con `FocusHighlightMode.traditional`, pinta el anillo de 3 px con 3 px
  de separación. Reserva `blockDepth` de alto bajo el hijo para que la sombra no tape
  lo de debajo. Cursor de clic.
- **BlockButton**: el `KawaiiButton` actual renombrado (mismo API: `color` →
  principal en `accent`, `.secondary` → `surface` + `ink`), que envuelve un
  `FilledButton.icon` (semántica, foco, Enter/Espacio) con contorno `outline` de 3 px,
  radio 20 y alto mínimo 64 en `BlockPressable`. Todos sus usuarios actuales (8
  ficheros) pasan a `BlockButton`. ponytail: `Pressable` sigue solo para `LetterKey`.
  Techo: HU-03 pasa las teclas a `BlockPressable` y borra `Pressable`.

## Portada
- **Compacto** (< 600 px): `CustomScrollView` + `SliverFillRemaining(hasScrollBody:
  false)` con una columna: barra (idioma + sonido), título y frase, el dibujo en
  `Expanded` (mínimo 120 px) y los dos botones abajo. Si cabe, no hay scroll; con texto
  al 200 % el dibujo se encoge hasta el mínimo y después aparece el scroll. Margen 24 a
  los lados, 16 arriba y abajo dentro de la `SafeArea`.
- **Ancho** (≥ 600 px): barra arriba; debajo, una fila: el dibujo (`Expanded`, escala
  con la altura disponible) y la columna de título + botones (máx. 360 px). Con altura
  < `shortHeight` (iPhone en horizontal: 852×393 menos safe areas) el margen baja a 16,
  el título usa `displaySmall` y el espacio entre bloques se reduce, de modo que cabe
  sin scroll; la columna derecha conserva su scroll de reserva para el texto al 200 %.
- El dibujo sigue siendo el actual con los colores nuevos (lo sustituye HU-02).
- Orden de foco: idioma → sonido → 1 jugador → 2 jugadores (orden del árbol; se
  comprueba en test).

## Safe areas
Con `viewport-fit=cover`, Flutter web recibe los márgenes de la isla y del indicador
como `MediaQuery.padding`. Todas las pantallas tienen ya `SafeArea` (portada,
dificultad, `CenteredPhase`, `HangmanRoundView`) salvo la preparación de 2 jugadores,
que la gana. El fondo (`scaffoldBackgroundColor`) sigue llegando a los bordes.

## Web (`web/`)
- `index.html`: meta viewport `width=device-width, initial-scale=1.0, viewport-fit=cover`;
  `theme-color` doble (`#F2F4FA` y `#14142A` con `media="(prefers-color-scheme: dark)"`);
  `<style>` con el fondo de `body` en los dos temas y `touch-action: manipulation`;
  `apple-mobile-web-app-status-bar-style` `black-translucent`; `apple-touch-icon` →
  `icons/Icon-180.png`; descripción sin «kawaii».
- `manifest.json`: `background_color`/`theme_color` `#F2F4FA`, descripción nueva; los
  mismos iconos (los PNG se regeneran).
- Los hex de `web/` no pueden vivir en `lib/ui/core/theme/`: un test compara esos
  valores con `AppPalette.light/dark.background` para que no se desincronicen.

## Iconos
`tool/generate_icons.dart` es un test de Flutter que se lanza a mano
(`flutter test tool/generate_icons.dart`, como `tool/generate_sounds.dart`): pinta
`MonsterIconPainter` en un `PictureRecorder`, lo pasa a PNG con
`Image.toByteData(format: png)` y escribe Icon-192/512, Icon-maskable-192/512 (cabeza
dentro del 80 % central, fondo a sangre), Icon-180 (sin transparencia) y favicon 32×32.
Colores desde `AppPalette.light` (cobalto `accent`, `lilac`, `outline`, `sunflower`).
Sin dependencias nuevas. ponytail: la cabeza se dibuja en `tool/`; techo: HU-02 dibuja
el monstruo en `lib/` y entonces el icono reutiliza su geometría.

## Tests (test-first)
| Capa | Fichero | Prueba |
|---|---|---|
| unit | `test/ui/core/theme/app_palette_contrast_test.dart` (reescrito) | ink e inkSoft sobre fondo/superficie/muted ≥ 4,5; onAccent/accent ≥ 4,5; onPiece sobre tomate/girasol/menta ≥ 4,5; contorno y focusRing sobre fondo y superficie ≥ 3; error sobre fondo/superficie ≥ 4,5 y onError/error ≥ 4,5; en claro y oscuro |
| unit | `test/ui/core/theme/app_theme_test.dart` (cambia) | Fredoka, escala 56/44 w700, botones/selector/campos con contorno de 3 px y foco |
| widget | `test/ui/core/widgets/block_pressable_test.dart` (nuevo) | pointer-down baja `blockDepth` sin esperar; up/cancel vuelve; reducir movimiento → opacidad sin traslación; anillo solo con foco de teclado |
| widget | `test/ui/core/widgets/block_button_test.dart` (renombra kawaii_button_test) | principal en accent/onAccent, secundario en surface/ink, contorno 3, radio 20, ≥ 64 de alto, Enter/Espacio |
| widget | `test/ui/home/home_screen_test.dart` (cambia) | 393×852 con padding 59/34 y 852×393 con padding 59 a los lados y 21 abajo: sin scroll (extent 0) y todos los controles fuera del padding; 1280×800; 200 % sin overflow; `meetsGuideline` ×4 en claro y oscuro; orden de foco |
| widget | `test/ui/two_players/two_player_setup_screen_test.dart` (cambia) | los controles quedan fuera del padding simulado |
| unit | `test/web/web_config_test.dart` (nuevo) | index.html: viewport-fit=cover, theme-color claro/oscuro = `AppPalette.*.background`, touch-action, apple-touch-icon 180; manifest con los mismos colores |
| unit | `test/assets/icons_test.dart` (nuevo) | cada PNG existe y su cabecera IHDR tiene el tamaño esperado |
| helper | `test/helpers/safe_area_matchers.dart` (nuevo) | `expectControlsInside(tester, padding)`: todo `Semantics` con acción queda dentro del rectángulo seguro |

Los tests actuales de pantallas siguen en verde (cambian finders de `KawaiiButton` y colores
esperados). Comprobación real: Safari del simulador iOS (`xcrun simctl`) con iPhone 16,
vertical y horizontal, en Safari y añadida a la pantalla de inicio; y en un iPhone real
por el usuario.

## Alternativas descartadas
- **Clase de paleta nueva (`BlocksPalette`) junto a la vieja**: dos paletas vivas durante el
  rediseño y todos los widgets con imports cambiados; los roles nuevos en la misma clase
  bastan.
- **Contorno casi negro en oscuro**: no se distinguen los controles (1,1:1). Decidido por el usuario.
- **`maximum-scale=1` / `user-scalable=no`** para evitar el zoom: bloquea el zoom de accesibilidad.
- **Paquete `flutter_launcher_icons` o `image`**: dependencia nueva para algo que el
  SDK hace con `PictureRecorder` y `toByteData(png)`.
- **Iconos dibujados a mano en SVG y convertidos**: no hay `rsvg`/`magick` en la máquina ni en
  CI, y el icono no usaría los tokens.
- **Añadir un modo `sink` a `Pressable`** (un booleano): `BlockPressable` es otro
  comportamiento (sombra + hundirse + anillo), así que es otra clase.
