# Sin scroll en móviles — Plan de desarrollo
Jira: [HANGMAN-16](https://fortizfe.atlassian.net/browse/HANGMAN-16)

## Objetivo
Que el mayor número posible de móviles y tablets muestren cada pantalla
entera, sin scroll ni en vertical ni en horizontal. — fuente: usuario
(2026-12-20)

Medición del 2026-12-20: 8 pantallas en 31 viewports (móviles a pantalla
completa y en el navegador con las barras visibles, en vertical, en
horizontal y tablets), midiendo el `maxScrollExtent` de cada `Scrollable`
con una prueba de widget temporal:
- **Horizontal**: no hay scroll ni desbordamiento en ningún caso.
- **Tablets** (iPad mini, iPad, iPad Pro 13", tablets Android, pantalla
  interior de un plegable): ninguna pantalla hace scroll.
- **Inicio, dificultad y escribir palabra (2J)**: no hacen scroll, salvo el
  inicio en horizontal muy bajo (852×330: +6 px; 800×290: +46 px).
- **La partida en móviles bajos sí hace scroll**:

| Pantalla | 375×553 (iPhone SE, Safari) | 360×560 (Android, Chrome) | 360×680 | 393×659 (iPhone 16, Safari) | 375×812 (mini) | 667×375 (horizontal) |
|---|---|---|---|---|---|---|
| Partida 1J | +151 | +144 | +24 | 0 | 0 | +6 |
| Partida 2J (adivinar) | +230 | +207 | +87 | +37 | +55 | +6 |
| Fin de partida 1J | +25 | +46 | 0 | 0 | 0 | 0 |
| Configuración 2J | +43 | +98 | 0 | 0 | 0 | 0 |

Causas (desglose de la partida 2J a 375×553):
- **Teclado**: a 375 px de ancho caben 6 columnas, así que salen 5 filas de
  teclas de 55 px (321 px de alto). Con 7 columnas de 48 px serían 4 filas
  (≈ 204 px).
- **Dibujo**: su altura mínima es de 190 px en compacto.
- **Marcador 2J**: ocupa 119 px.
- **Fallos restantes**: ocupan otra línea (22 px más el hueco).

Usuarios: niños que juegan en el móvil o la tablet de la familia, casi
siempre en el navegador (la web es el cliente publicado).

Señal de éxito: un test de widget recorre cada pantalla en una matriz de
viewports del rango soportado y exige que no haya scroll ni desbordamiento y
que los controles queden dentro del `SafeArea`. Además, el usuario lo prueba
en un móvil real. — fuente: usuario (2026-12-20)

## Contexto del proyecto
- Flutter 3.50 / Dart 3.14, web publicada en Vercel; `android/` e `ios/`
  existen (`CLAUDE.md`).
- Layout de la partida: `HangmanRoundView`
  (`lib/ui/core/widgets/hangman_round_view.dart`) elige
  `GameCompactLayout` (< 600 px de ancho) o `GameExpandedLayout`. El compacto
  usa `FillColumn`/`RenderFillColumn`: el dibujo se queda con el sitio que
  sobra, con un mínimo de 190 px, y si no cabe la columna hace scroll.
- Teclado: `LetterKeyboard` (`letter_keyboard.dart`) calcula las columnas con
  teclas de 48 a 56 px (`LetterKey.minSize`/`maxSize`), con un hueco de 4 px y
  un máximo de 9 columnas; el margen lateral del compacto es de 12 px. ES
  tiene 27 letras y EN, 26.
- Marcador 2J: `Scoreboard` + `ScoreCard` (`lib/ui/two_players/widgets/`).
  Fallos restantes: `MissesLeft`. Barra: `AppTopBar`.
- «Pantalla baja» en horizontal: `AppSpacing.shortHeight` (500 px).
- Tests: `setPhone`, `iPhonePortrait`/`iPhoneLandscape`
  (`test/helpers/test_app.dart`), `expectNoScroll` y `expectControlsInside`
  (`test/helpers/safe_area_matchers.dart`). Hoy solo se comprueba el iPhone 16.

## HUs
| HU | Título | Prioridad | Clientes | Depende de | Jira |
|----|--------|-----------|----------|------------|------|
| [HU-01](HU-01-partida-sin-scroll.md) | Partida sin scroll en móviles bajos (1 y 2 jugadores) | P1 | web (y android/ios sin build en CI) | — | [HANGMAN-17](https://fortizfe.atlassian.net/browse/HANGMAN-17) |
| [HU-02](HU-02-resto-de-pantallas-sin-scroll.md) | Resto de pantallas sin scroll y rango soportado documentado | P2 | web (y android/ios sin build en CI) | HU-01 | [HANGMAN-18](https://fortizfe.atlassian.net/browse/HANGMAN-18) |

## Orden de ejecución
HU-01 → HU-02, con una rama y una PR por HU. HU-02 reutiliza la matriz de
viewports de los tests que crea HU-01.

## Rango soportado (objetivo del plan)
- **Vertical**: viewports de **360×540 o más**, que cubren casi todos los
  móviles actuales también en el navegador con las barras visibles.
- **Horizontal**: viewports de **640×320 o más** (568×320 no cabe ni sin dibujo, y ese móvil ya queda fuera en vertical).
- **Tablets**: todas (hoy ya cumplen; no deben empeorar).
- Siempre con el **texto al 100 %**. Por debajo del rango o con el texto
  ampliado, el scroll sigue como red de seguridad: nunca se corta una tecla.

## Buenas prácticas del plan
- Tests: Test-First (`test-first`). Tests de widget por pantalla en la matriz
  de viewports (vertical, horizontal y tablets), en claro y oscuro, con
  `meetsGuideline`, `expectNoScroll` y `expectControlsInside`. Unit del
  cálculo de columnas o tamaños si sale lógica pura. Sin goldens.
- Diseño: `flutter-architecture` + `flutter-design`, una clase por fichero,
  SOLID, KISS, YAGNI. Tokens solo en `lib/ui/core/theme/`. Reutilizar
  `FillColumn`, `AppTopBar`, `MissesLeft`, `Scoreboard` antes de crear nada.
- Accesibilidad: WCAG 2.1 AA. Teclas y controles de 48 px o más siempre;
  contraste AA en claro y oscuro (también en el marcador en una fila);
  `Semantics` (los fallos y el marcador se siguen leyendo igual), teclado en
  web, texto al 200 % (con scroll), reducir movimiento.
- Seguridad y privacidad: sin cambios. Público infantil: sin analítica,
  cookies, datos personales ni red.
- Errores y observabilidad: sin cambios.
- Documentación: `CLAUDE.md` (perfil: rango soportado sin scroll).
- Quality gates: `dart format --output=none --set-exit-if-changed .`,
  `flutter analyze`, `flutter test`, en local y en CI.

## Fuera de alcance
- Viewports por debajo de 360×540 en vertical (p. ej. iPhone SE de 1.ª
  generación, 320×568) o por debajo de 640×320 en horizontal (568×320; Chrome
  en Android con barras, ≈ 800×290): siguen con scroll. Entrarían si hubiera
  quejas de usuarios con esos móviles.
- Sin scroll con el texto ampliado: el scroll es la red que exige WCAG 1.4.4.
- Cambios de aspecto en móviles altos, en el layout expandido ancho o en
  tablets: si no hace falta para caber, no se toca.
- Builds nativos de Android e iOS en CI.
- Bloquear la orientación: el manifest sigue en `"orientation": "any"`.

## Decisiones confirmadas
- Objetivo: ninguna pantalla con scroll, ni vertical ni horizontal, en el mayor número posible de móviles y tablets — usuario (2026-12-20)
- Rango sin scroll: vertical ≥ 360×540 (también en el navegador con barras) — usuario (2026-12-20)
- Horizontal: sin scroll desde 640×320; por debajo, scroll — usuario (2026-12-20; el ancho, tras medir en el diseño de HU-01)
- Concesiones solo en pantallas bajas: teclado más denso (teclas de 48 px, 7 columnas en 360-375 px), dibujo más pequeño (mínimo de unos 110-120 px), marcador 2J en una fila, fallos restantes en la barra superior — usuario (2026-12-20)
- Los fallos en la barra solo en horizontal bajo y el marcador en una fila solo en pantallas bajas; en los móviles altos se quedan como están — usuario (2026-12-20)
- Las teclas nunca bajan de 48 px — usuario (2026-12-20), `CLAUDE.md` (objetivos ≥ 48 px)
- Con el texto ampliado se permite el scroll, como red — usuario (2026-12-20)
- Señal de éxito: matriz de viewports en los tests + prueba en un móvil real — usuario (2026-12-20)
- Desglose: 2 HUs (partida; resto de pantallas + documentación) — usuario (2026-12-20)
- Buenas prácticas: las mismas de los planes anteriores — usuario (2026-12-20)
- Epic y Stories en Jira HANGMAN — usuario (2026-12-20)

## Handoff
Siguiente paso: `architect` con `.hu/004-sin-scroll-en-moviles/HU-01-partida-sin-scroll.md`.
