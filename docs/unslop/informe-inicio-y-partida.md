# Informe unslop: pantalla de inicio y pantalla de juego

Fecha: 19 de diciembre de 2026 · Alcance: portada (`lib/ui/home/`) y partida de un jugador (`lib/ui/one_player/widgets/game_screen.dart` y los widgets compartidos de `lib/ui/core/`). Revisado sobre la build web de `main` (`396d5b9`) en escritorio (1280 × 800) y móvil (390 × 844).

Recoge los hallazgos y los cambios propuestos con valores exactos. Se aplicaron en la HU-05 ([HANGMAN-6](https://fortizfe.atlassian.net/browse/HANGMAN-6)).

## Diagnóstico

Hay **poco slop**. La app ya tiene un diseño propio y coherente: paleta kawaii en tokens, Fredoka incluida en el bundle, un solo set de iconos (Material rounded), sin degradados, brillos, emojis ni animaciones en bucle, y con accesibilidad cuidada (foco visible, marcas ✓/✗ que no dependen solo del color, movimiento reducido).

Recomendación: **modo pulido**. Se mantienen la paleta, la tipografía, los layouts y el dibujo, y se corrige solo lo que aparece abajo.

## Capturas actuales

| Inicio (escritorio) | Inicio (móvil) |
|---|---|
| ![Inicio escritorio](before-wide-home.png) | ![Inicio móvil](before-phone-home.png) |

| Partida (escritorio) | Partida (móvil) | Final de partida (escritorio) |
|---|---|---|
| ![Partida escritorio](before-wide-game.png) | ![Partida móvil](before-phone-game.png) | ![Final escritorio](before-wide-end.png) |

## Después del pulido (HU-05, HANGMAN-6)

| Inicio (escritorio) | Inicio (móvil) |
|---|---|
| ![Inicio escritorio, después](after-wide-home.png) | ![Inicio móvil, después](after-phone-home.png) |

| Partida (escritorio) | Partida (móvil) | Final de partida (escritorio) |
|---|---|---|
| ![Partida escritorio, después](after-wide-game.png) | ![Partida móvil, después](after-phone-game.png) | ![Final escritorio, después](after-wide-end.png) |

Diferencias con la propuesta: en móvil la partida mantiene margen 16 (con 24 solo cabrían 5 teclas por fila); la portada sigue en 24.

## Hallazgos

### 1. Color repartido por los controles (impacto alto)

El color pastel está tanto en el dibujo como en los botones y las etiquetas, así que el muñeco, que es el momento de la pantalla, compite con los controles.

| Dónde | Qué pasa |
|---|---|
| `lib/ui/home/widgets/mode_buttons.dart` | «1 jugador» en rosa y «2 jugadores» en menta: dos tonos en botones del mismo rango |
| `lib/ui/one_player/widgets/game_over_panel.dart` | «Otra palabra» en menta y «Menú» en lavanda: ninguno se lee como la acción principal |
| `lib/ui/one_player/widgets/hint_chip.dart` | La pista es una pastilla amarilla (`butter`) en mitad del tablero |
| `lib/ui/core/theme/app_theme.dart` (`segmentedButtonTheme`) | El idioma seleccionado va en lavanda y el borde del selector es tinta completa de 1,5 px |
| `lib/ui/core/widgets/letter_key.dart` | Las 27 teclas llevan un borde de tinta completo de 1,5 px y la rejilla pesa más que el dibujo |
| `lib/ui/core/widgets/misses_left.dart` | El corazón tiene color propio (rosa); es aceptable si el rosa es el acento (ver dirección) |

### 2. Espaciado fuera de la rejilla de 4 (impacto medio)

| Dónde | Valor actual |
|---|---|
| `lib/ui/core/widgets/letter_keyboard.dart` | `spacing` y `runSpacing` = `AppSpacing.s - 2` = 6 px |
| `lib/ui/core/widgets/word_slots.dart` | `_gap = 6` |
| Margen de página en móvil | 24 en inicio (`home_compact_layout.dart`) frente a 16 en partida (`game_compact_layout.dart`) |
| Margen de página en escritorio | 32 en inicio (`home_expanded_layout.dart`) frente a 24 en partida (`game_expanded_layout.dart`) |

### 3. Jerarquía y layout (impacto medio)

- **La palabra es lo más pequeño del tablero.** Lo que se juega es la palabra, pero en escritorio sus huecos tienen como mucho 44 px (`_maxSlotWidth`) y el texto 24 px (`headlineSmall`), muy por debajo del teclado de teclas de 52 px.
- **La palabra sale dos veces al terminar:** en los huecos y en «La palabra era CAMA». Se puede valorar dejar solo una (cuidando lo que oye el lector de pantalla, que hoy usa `endAnnouncement`).
- **Título de portada corto en escritorio:** «Ahorcado» a 40 px (`displaySmall`) se queda pequeño frente al dibujo de hasta 420 px.

### 4. Textos (impacto bajo)

- Frase de portada con exclamaciones: «¡Adivina la palabra letra a letra!» / «Guess the word letter by letter!» (`tagline` en `app_es.arb` y `app_en.arb`).
- «¡Muy bien!» / «¡Casi!» (`youWon`, `youLost`) también llevan exclamaciones. **Propuesta: dejarlos como excepción deliberada**, porque son el momento de celebración y la voz con la que se habla a los niños.

### 5. Detalles (impacto bajo)

- «Te quedan 8 fallos» no usa cifras tabulares, así que el texto se mueve un poco al cambiar el número.

### Lo que está bien y no se toca

- Paleta y tokens centralizados en `lib/ui/core/theme/`, con un test de contraste (`app_palette_contrast_test.dart`).
- Dibujo kawaii por etapas con fundido y respeto por el movimiento reducido.
- Teclas con marca ✓/✗ además del color, anillo de foco de 3 px y objetivos de al menos 48 px.
- Movimiento: una sola curva, pulsación con escala 0,97, sin bucles ni rebotes.

## Dirección propuesta

- **Producto**: ahorcado para niños, para uno o dos jugadores, en español e inglés.
- **Carácter**: juguetón, tierno, tranquilo.
- **Mundo**: un cuaderno de clase y rotuladores de colores.
- **Momentos**: el muñeco (lavanda, rosa y amarillo) y la palabra en letras grandes. Todo lo demás es tinta y papel.
- **Firma**: el trazo de rotulador redondeado del dibujo, repetido en las rayitas de la palabra (mismo grosor, puntas redondas).

Reglas de color que salen de aquí:

- En los controles, **el rosa es el único acento**: acción principal, selección y corazón de fallos.
- **El menta solo significa «acierto»** en las teclas; el gris `muted`, «fallo».
- Lavanda y amarillo se quedan dentro del dibujo.

## Cambios propuestos

Ordenados por impacto. Ninguno está aplicado.

1. **Color de los controles**
   - Botones de modo, en rosa (`palette.pink`). Recomendación: los dos con el mismo estilo, porque son opciones igual de válidas. Alternativa: «2 jugadores» como secundario neutro.
   - «Otra palabra», en rosa como acción principal.
   - «Menú» como secundario: fondo `palette.surface` y borde `palette.ink` al 10 %.
   - Pista: fondo `palette.surface` en lugar de `butter`, con el mismo borde suave.
   - Selector de idioma: el seleccionado pasa de `lavender` a `pink`, y el borde de tinta completa de 1,5 px a tinta al 16 % de 1 px (el foco sigue con 3 px).
2. **Teclas más ligeras** (`letter_key.dart`): borde de `ink` a 1,5 px a `ink` al 16 % con 1 px. Se mantienen el anillo de foco de 3 px y las marcas ✓/✗.
3. **Rejilla de 4**
   - Hueco del teclado: de 6 a 8 (`AppSpacing.s`). Con 52 + 8 siguen cabiendo 8 teclas por fila en 480 px.
   - `_gap` de `WordSlots`: de 6 a 8.
   - Margen de página: 24 en móvil y 32 en escritorio, igual en inicio y partida.
4. **La palabra manda** (`word_slots.dart`)
   - `_maxSlotWidth`: de 44 a 56.
   - Texto de los huecos: de 24 (`headlineSmall`) a 32.
   - Rayitas de 4 px con puntas redondas, como el trazo del muñeco (la firma).
5. **Textos**
   - `tagline`: «Adivina la palabra letra a letra» / «Guess the word letter by letter».
   - `youWon` y `youLost` se quedan igual (excepción deliberada).
6. **Detalles**
   - `FontFeature.tabularFigures()` en el texto de `MissesLeft`.
   - En escritorio, título de portada de 40 a 56 px.

## Impacto en tests

Ningún test fija colores de los controles ni el texto de la frase de portada (búsqueda en `test/`). El único test de color es el de contraste de la paleta, que no cambia porque no se añaden colores. Aun así, al aplicar los cambios hay que pasar los gates del proyecto: `dart format --output=none --set-exit-if-changed .`, `flutter analyze` y `flutter test`.

## Fuera de alcance

- Pantallas de dificultad y de dos jugadores (preparación, traspaso del dispositivo, marcador, fin de partida). Seguramente compartan los mismos hallazgos de color, porque usan `KawaiiButton` y los mismos widgets.
- Tema oscuro: no se ha revisado en capturas.

---

Auditoría hecha con [unslop](https://x.com/heydamir) de Damir Sokolovsky (CC BY 4.0).
