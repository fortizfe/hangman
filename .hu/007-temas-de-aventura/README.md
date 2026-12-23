# Temas de aventura — Plan de desarrollo
Jira: [HANGMAN-33](https://fortizfe.atlassian.net/browse/HANGMAN-33)

## Objetivo
Que el niño tenga más aspectos entre los que elegir: Cómic, Selva, Polo Norte y
Circo, además de Bloques, Pizarra, Píxel, Plastilina y Arrecife. — fuente: usuario (2026-12-23)

Usuarios: niños que juegan en el móvil o la tablet de la familia, casi siempre
en el navegador. — fuente: `CLAUDE.md`

Señal de éxito: los cuatro temas pasan la matriz de dispositivos y las guías de
contraste en claro y oscuro, y el usuario los prueba en un móvil real. —
fuente: usuario (2026-12-23, «las mismas» de los planes 005 y 006)

## Contexto del proyecto
- Un tema es una constante en `AppThemeStyle.all` (`lib/ui/core/theme/app_theme_style.dart`):
  `AppPalette`, `AppShape`, letra y paleta de dibujo.
- El dibujo extiende `StagedHangmanPainter` (12 piezas en 200×240);
  `HangmanArt` elige descripción, pintor y `PieceArrival`.
- La lista de temas está preparada para hasta 12; quedarán 9.
- Tests: `layoutThemes` y `allThemes` (`test/helpers/themes.dart`), matriz de
  `test/helpers/devices.dart`.

## HUs
| HU | Título | Prioridad | Clientes | Depende de | Jira |
|----|--------|-----------|----------|------------|------|
| [HU-01](HU-01-tema-comic.md) | Crear el tema «Cómic» de viñetas de tebeo | P2 | web (y android/ios sin build en CI) | — | [HANGMAN-34](https://fortizfe.atlassian.net/browse/HANGMAN-34) |
| [HU-02](HU-02-tema-selva.md) | Crear el tema «Selva» de la jungla | P2 | web (y android/ios sin build en CI) | HU-01 | [HANGMAN-35](https://fortizfe.atlassian.net/browse/HANGMAN-35) |
| [HU-03](HU-03-tema-polo-norte.md) | Crear el tema «Polo Norte» de hielo y nieve | P3 | web (y android/ios sin build en CI) | HU-02 | [HANGMAN-36](https://fortizfe.atlassian.net/browse/HANGMAN-36) |
| [HU-04](HU-04-tema-circo.md) | Crear el tema «Circo» bajo la carpa | P3 | web (y android/ios sin build en CI) | HU-03 | [HANGMAN-37](https://fortizfe.atlassian.net/browse/HANGMAN-37) |

## Orden de ejecución
HU-01 → HU-02 → HU-03 → HU-04, con una rama y una PR por HU: tocan los mismos ficheros.

## Buenas prácticas del plan
Las de [005-temas](../005-temas/README.md#buenas-prácticas-del-plan), sin cambios.
Quality gates: `dart format --output=none --set-exit-if-changed .`,
`flutter analyze`, `flutter test` y `tool/test_web_audio.sh`, en local y en CI.

## Fuera de alcance
- Fondos animados: si se quiere más vida.
- Sonidos distintos por tema: si se piden.
- Recordar el tema entre visitas: nunca, mientras el perfil prohíba persistir datos.
- Colores de `web/` según el tema: si la barra del navegador desentona.

## Decisiones confirmadas
- Los cuatro temas del [lienzo](https://claude.ai/artifact/Qht1G5d68h1ngfRDUR9xAZ) pasan a HUs, todos con la figura colgada de la horca — usuario (2026-12-23)
- Orden Cómic, Selva, Polo Norte, Circo; P2, P2, P3, P3; cada una bloquea a la siguiente — usuario (2026-12-23)
- La maqueta es la referencia; lo que no muestra se deriva al diseñar, como en el plan 006 — usuario (2026-12-23)
- Textos ES/EN, pulsación y llegada de cada tema, tal cual el desglose aprobado — usuario (2026-12-23)
- Mismas buenas prácticas que los planes 005 y 006 — usuario (2026-12-23)

## Handoff
Siguiente paso: `architect` con `.hu/007-temas-de-aventura/HU-01-tema-comic.md`.
Rama y título de cada PR llevan la clave de su HU.
