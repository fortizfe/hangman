# Cuatro temas nuevos — Plan de desarrollo
Jira: [HANGMAN-27](https://fortizfe.atlassian.net/browse/HANGMAN-27)

## Objetivo
Que el niño tenga más aspectos entre los que elegir: Pizarra, Píxel, Plastilina
y Arrecife, además de Bloques, Papel, Cristal y Constelación. — fuente: usuario (2026-12-22)

Usuarios: niños que juegan en el móvil o la tablet de la familia, casi siempre
en el navegador. — fuente: `CLAUDE.md`

Señal de éxito: los cuatro temas pasan la matriz de dispositivos y las guías de
contraste en claro y oscuro, y el usuario los prueba en un móvil real. —
fuente: usuario (2026-12-22, «las mismas» del plan 005)

## Contexto del proyecto
- Añadir un tema es declarar una constante en `AppThemeStyle` y ponerla en
  `all` (`lib/ui/core/theme/app_theme_style.dart`): paleta (`AppPalette`),
  forma (`AppShape`), letra y, para el dibujo, su propia paleta y su pintor.
- `HangmanArt` (`lib/ui/core/widgets/hangman_art.dart`) elige descripción,
  pintor y cómo llega la pieza. Hoy solo hay dos llegadas: caer o encenderse.
- La lista desplegable de temas (HANGMAN-25) está preparada para hasta 12.
- Tests: `layoutThemes` y `allThemes` (`test/helpers/themes.dart`), matriz de
  `test/helpers/devices.dart`.

## Diseños
Lienzo jugable: [Hangman: 4 temas nuevos](https://claude.ai/artifact/5St53KMWCv43PpokXMLgkR) (privado de su autor). Copia
para desarrollar, sin depender del lienzo, en [`disenos/`](disenos/): una
carpeta por tema con pantallas, valores, dibujo por fases, escenario y maqueta.
Son maquetas web de 390×844: faltan 2 jugadores, horizontal, tablet y finales
en oscuro, que se resuelven en el diseño de cada HU. El motor de cada
`maqueta/support.js` es una imitación mínima del visor del lienzo; no es código
de la app.

## HUs
| HU | Título | Prioridad | Clientes | Depende de | Jira |
|----|--------|-----------|----------|------------|------|
| [HU-01](HU-01-tema-pizarra.md) | Crear el tema «Pizarra» de cuaderno y tiza | P2 | web (y android/ios sin build en CI) | — | [HANGMAN-28](https://fortizfe.atlassian.net/browse/HANGMAN-28) |
| [HU-02](HU-02-tema-pixel.md) | Crear el tema «Píxel» de videojuego de bloques | P2 | web (y android/ios sin build en CI) | HU-01 | [HANGMAN-29](https://fortizfe.atlassian.net/browse/HANGMAN-29) |
| [HU-03](HU-03-tema-plastilina.md) | Crear el tema «Plastilina» de churros de colores | P3 | web (y android/ios sin build en CI) | HU-02 | [HANGMAN-30](https://fortizfe.atlassian.net/browse/HANGMAN-30) |
| [HU-04](HU-04-tema-arrecife.md) | Crear el tema «Arrecife» de fondo marino | P3 | web (y android/ios sin build en CI) | HU-03 | [HANGMAN-31](https://fortizfe.atlassian.net/browse/HANGMAN-31) |

## Orden de ejecución
HU-01 → HU-02 → HU-03 → HU-04, con una rama y una PR por HU. Son temas
independientes para el jugador, pero tocan los mismos ficheros, así que van en
secuencia. Pizarra y Píxel primero por ser los más distintos de los actuales.

## Buenas prácticas del plan
Las de [005-temas](../005-temas/README.md#buenas-prácticas-del-plan), sin cambios.
Quality gates: `dart format --output=none --set-exit-if-changed .`,
`flutter analyze`, `flutter test` y `tool/test_web_audio.sh`, en local y en CI.

## Fuera de alcance
- Escenarios animados: si se quiere más vida en el fondo.
- Sonidos distintos por tema: si se piden.
- Recordar el tema entre visitas: nunca, mientras el perfil prohíba persistir datos.
- Colores de `web/` según el tema: si la barra del navegador desentona.

## Decisiones confirmadas
- Los cuatro temas del lienzo pasan a HUs y se sincronizan con Jira con sus diseños adjuntos — usuario (2026-12-22)
- Plan y Epic nuevos; HANGMAN-21 sigue cerrado — usuario (2026-12-22)
- Orden Pizarra, Píxel, Plastilina, Arrecife; P2, P2, P3, P3; cada una bloquea a la siguiente — usuario (2026-12-22)
- Cada tema con su pulsación y su llegada de piezas, como en la maqueta — usuario (2026-12-22)
- Mismas buenas prácticas que el plan 005 — usuario (2026-12-22)

## Handoff
Siguiente paso: `architect` con `.hu/006-temas-nuevos/HU-01-tema-pizarra.md`.
Rama y título de cada PR llevan la clave de su HU.
