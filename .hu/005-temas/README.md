# Temas — Plan de desarrollo
Jira: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Objetivo
Que el niño pueda elegir el aspecto del juego desde la portada: el tema
(hoy solo Bloques; Papel llega en HU-02, y habrá más) y el modo claro, oscuro
o automático. — fuente: usuario (2026-12-21)

Usuarios: niños que juegan en el móvil o la tablet de la familia, casi siempre
en el navegador. — fuente: `CLAUDE.md`

Señal de éxito: tests de widget con el panel abierto en la matriz de
dispositivos, en claro y oscuro, y el usuario lo prueba en un móvil real. —
fuente: usuario (2026-12-21, «las mismas buenas prácticas» del plan 004)

## Contexto del proyecto
- Flutter 3.50 / Dart 3.14, web publicada en Vercel (`CLAUDE.md`).
- Hoy hay un solo tema: `AppTheme.light()` / `AppTheme.dark()`
  (`lib/ui/core/theme/app_theme.dart`) con `AppPalette` como `ThemeExtension`;
  `MaterialApp.router` en `lib/app/app.dart` pasa `theme` y `darkTheme` y no
  fija `themeMode` (sigue al sistema).
- Selector parecido: `LanguageSelector` (`BlockChoice` + `LocaleViewModel`,
  estado en memoria, sin persistir), puesto en la `AppTopBar` de la portada
  (`home_compact_layout.dart`, `home_expanded_layout.dart`); el botón de
  sonido va siempre a la derecha de la barra (`AppTopBar`).
- Piezas reutilizables: `BlockChoice`, `BlockPanel`, `BlockPressable`,
  `LetterKey`. Los diálogos dibujan su propio `BlockPanel`
  (`dialogTheme` transparente).
- Alternativas de tema ya documentadas: `docs/temas-futuros.md` (A · Cristal,
  B · Papel, C · Constelación).
- Tests: matriz `supportedDevices` / `belowRange` (`test/helpers/devices.dart`),
  `expectNoScroll` y `expectControlsInside`.

## HUs
| HU | Título | Prioridad | Clientes | Depende de | Jira |
|----|--------|-----------|----------|------------|------|
| [HU-01](HU-01-selector-de-tema-y-modo.md) | Elegir tema y modo claro/oscuro desde la portada | P1 | web (y android/ios sin build en CI) | — | [HANGMAN-20](https://fortizfe.atlassian.net/browse/HANGMAN-20) |
| [HU-02](HU-02-tema-papel.md) | Crear el tema «Papel» de cartulina recortada | P2 | web (y android/ios sin build en CI) | HU-01 | [HANGMAN-19](https://fortizfe.atlassian.net/browse/HANGMAN-19) |
| [HU-03](HU-03-bloques-oscuro-con-relieve.md) | Resaltar los bloques en el tema Bloques oscuro | P2 | web (y android/ios sin build en CI) | — | [HANGMAN-22](https://fortizfe.atlassian.net/browse/HANGMAN-22) |
| [HU-04](HU-04-tema-cristal.md) | Crear el tema «Cristal» de superficies translúcidas | P2 | web (y android/ios sin build en CI) | HU-02 | [HANGMAN-23](https://fortizfe.atlassian.net/browse/HANGMAN-23) |
| [HU-05](HU-05-tema-constelacion.md) | Crear el tema «Constelación» de cielo estrellado | P2 | web (y android/ios sin build en CI) | HU-04 | [HANGMAN-24](https://fortizfe.atlassian.net/browse/HANGMAN-24) |
| [HU-06](HU-06-temas-por-paginas.md) | Elegir tema en una cuadrícula por páginas | P2 | web (y android/ios sin build en CI) | HU-05 | [HANGMAN-25](https://fortizfe.atlassian.net/browse/HANGMAN-25) |

## Orden de ejecución
HU-01 → HU-02, con una rama y una PR por HU. HU-01 deja el control y el
modo funcionando con un solo tema; HU-02 añade Papel como segunda opción del
mismo control. HU-03 (añadida el 2026-12-22) da relieve a Bloques oscuro
con una sombra del color del contorno. HU-04 (añadida el
2026-12-22) suma Cristal como tercera opción, y HU-05, Constelación como cuarta.
HU-06 (añadida el 2026-12-22) reparte los temas en páginas de cuatro.

## Buenas prácticas del plan
- Tests: Test-First (`test-first`). Tests de widget con la matriz de
  dispositivos (vertical, horizontal y tablets), en claro y oscuro, con
  `meetsGuideline`, `expectNoScroll` y `expectControlsInside`. Unit del view
  model. Sin goldens.
- Diseño: `flutter-architecture` + `flutter-design`, una clase por fichero,
  SOLID, KISS, YAGNI. Tokens solo en `lib/ui/core/theme/`. Reutilizar
  `BlockChoice`, `BlockPanel`, `AppTopBar` y el patrón de `LocaleViewModel`
  antes de crear nada.
- Accesibilidad: WCAG 2.1 AA. Objetivos ≥ 48 px; contraste AA en claro y
  oscuro; `Semantics` (grupos, opción marcada); teclado en web; texto al 200 %
  (con scroll como red); reducir movimiento.
- Seguridad y privacidad: sin analítica, cookies, datos personales ni red;
  nada se guarda entre visitas.
- Errores y observabilidad: sin cambios.
- Documentación: `CLAUDE.md` (perfil: temas y modo) y `docs/temas-futuros.md`
  cuando un tema pase a estar implementado.
- Quality gates: `dart format --output=none --set-exit-if-changed .`,
  `flutter analyze`, `flutter test`, en local y en CI.

## Fuera de alcance
- Recordar tema y modo entre visitas: nunca, mientras el perfil prohíba persistir datos.
- Cambiar el tema desde la partida u otras pantallas: si los niños piden cambiarlo sin volver a la portada.
- Colores de `web/` (theme-color de la barra del navegador) según el tema: si la barra en Bloques desentona con Papel.
- Desbloquear temas por logros o nivel: no está pedido.

## Decisiones confirmadas
- El selector va en la portada, en el botón «Tema» / «Theme» de la barra superior, y abre un panel — usuario (2026-12-21)
- El panel elige el estilo y el modo (Auto / Claro / Oscuro); Auto sigue al sistema y es el valor al entrar — usuario (2026-12-21)
- Se aplica al instante y el panel se cierra con «Listo», tocando fuera o con Esc — usuario (2026-12-21)
- Cada estilo se muestra con su nombre traducido y una tecla de muestra — usuario (2026-12-21)
- Ahora solo se puede elegir Bloques; habrá más de dos temas en el futuro, así que el control admite añadir temas sin rehacerse — usuario (2026-12-21)
- Papel se desarrolla después del selector y se añade como opción — usuario (2026-12-21)
- El rol es el niño o la niña que juega — usuario (2026-12-21)
- Nada se persiste entre visitas — `CLAUDE.md` (Privacy)
- Buenas prácticas: las mismas del plan 004 — usuario (2026-12-21)
- Epic en Jira HANGMAN con las dos historias — usuario (2026-12-21)
- HU-03 (HANGMAN-22) se añade al plan y al Epic — usuario (2026-12-22)
- Tema Papel basado en la propuesta B de `docs/temas-futuros.md` — usuario (2026-12-21, HANGMAN-19)

## Jira
Epic HANGMAN-21, con HANGMAN-20 (HU-01) y HANGMAN-19 (HU-02) como historias hijas. HANGMAN-20 bloquea a HANGMAN-19. Descripciones de ambas actualizadas el 2026-12-21. HANGMAN-22 (HU-03) cuelga del Epic desde el 2026-12-22. HANGMAN-23 (HU-04), HANGMAN-24 (HU-05) y HANGMAN-25 (HU-06), también.

## Handoff
Siguiente paso: implementar `specs/019-temas-por-paginas/` (HU-06).
