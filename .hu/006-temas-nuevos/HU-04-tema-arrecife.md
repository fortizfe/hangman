# Crear el tema «Arrecife» de fondo marino — HU-04
Plan: [README](README.md) · Jira: [HANGMAN-31](https://fortizfe.atlassian.net/browse/HANGMAN-31) · Epic: [HANGMAN-27](https://fortizfe.atlassian.net/browse/HANGMAN-27)

## Contexto y valor
La lista de temas ofrece Bloques, Papel, Cristal y Constelación. Esta HU añade
«Arrecife»: el fondo del mar: laguna turquesa en claro y abismo con luces en oscuro.
Éxito: Arrecife se puede elegir en la lista y toda la app cambia en claro y
oscuro, sin scroll en la matriz de dispositivos.

## Historias
- **HU-04.1** Como niño o niña que juega quiero elegir el tema «Arrecife» para jugar bajo el mar. — P3, web (y android/ios sin build en CI)

## Diseño
- Lienzo jugable: [Hangman: 4 temas nuevos](https://claude.ai/artifact/5St53KMWCv43PpokXMLgkR) (privado de su autor)
- [Pantallas](disenos/arrecife/pantallas.png): portada, partida en claro y oscuro, y final con el personaje dormido
- [Valores exactos](disenos/arrecife/valores.md): paleta por rol, letra, forma y movimiento
- Dibujo por fases: [claro](disenos/arrecife/dibujo-claro.svg) · [oscuro](disenos/arrecife/dibujo-oscuro.svg) (un grupo `fase-NN-…` por fase, lienzo 200×240, caras despierta y dormida)
- Escenario: [claro](disenos/arrecife/fondo-claro.svg) · [oscuro](disenos/arrecife/fondo-oscuro.svg)
- Maqueta jugable sin conexión a claude.ai: `disenos/arrecife/maqueta/portada.html`

## Criterios de aceptación
- **Given** el panel «Tema» de la portada **When** elijo Arrecife en la lista (nombre «Arrecife» / «Reef» y tecla de muestra) **Then** toda la app cambia al instante, en claro y oscuro: laguna turquesa con rayos de luz en claro y abismo con puntos de luz en oscuro, con peces, algas y burbujas fijos; teclas redondas como burbujas y botones píldora, y tipografía Quicksand incluida en la app.
- **Given** el tema Arrecife **When** pulso una tecla o un botón **Then** responde al tocar, no al soltar, y se encoge como una burbuja; con reducir movimiento activado no se mueve (se atenúa, como en los otros temas).
- **Given** el tema Arrecife en una partida **When** acierto o fallo una letra **Then** su tecla muestra el estado con color y con ✓ o ✗, y la fallada además tachada.
- **Given** una partida con el tema Arrecife **When** fallo **Then** la siguiente de las mismas 12 fases del dibujo sube flotando hasta su sitio; el personaje es un buzo que cuelga de su manguera de aire, que al perder se duerme y nunca se asusta. Con reducir movimiento, la pieza aparece sin animarse.
- **Given** la portada con el tema Arrecife **When** un lector de pantalla llega al dibujo **Then** lee «Un buzo sonriente colgado de su manguera de aire, junto a una horca de coral» / «A smiling diver hanging from their air hose, next to a coral gallows».
- **Given** el tema Arrecife en claro u oscuro **When** se muestra cualquier pantalla (portada, 1 jugador, 2 jugadores, finales y diálogos) en los dispositivos soportados, en vertical, horizontal y tablet **Then** no hay scroll, los objetivos táctiles miden ≥ 48 px, el texto tiene contraste ≥ 4,5:1 (también sobre el escenario) y los contornos de las piezas y del dibujo ≥ 3:1.
- **Given** el texto al 200 % **When** uso cualquier pantalla con el tema Arrecife **Then** nada se corta ni se desborda.
- **Given** un teclado en la web **When** recorro los controles con el tema Arrecife **Then** el foco se ve siempre.
- **Given** los demás temas **When** se usan **Then** se ven y se mueven igual que hoy.

Vacío, red y permisos: no aplican, un tema no carga datos ni pide nada.

## Dependencias
Bloqueada por: HU-03 (tocan los mismos ficheros) · Bloquea a: —

## Decisiones confirmadas
- Se desarrolla a partir de la maqueta «Arrecife» del lienzo — usuario (2026-12-22)
- Pulsación y llegada de las piezas propias del tema, como en la maqueta — usuario (2026-12-22)
- Orden y prioridad (P3) — usuario (2026-12-22)
- Una HU, una rama y una PR — usuario (2026-12-22)
- Buenas prácticas: las mismas del plan 005 — usuario (2026-12-22)
- Los colores de la maqueta que no cumplan contraste se ajustan — usuario (2026-12-22)
- Textos ES/EN del nombre y del dibujo, tal cual — usuario (2026-12-23)
- Con reducir movimiento, la pieza aparece de golpe — usuario (2026-12-23)
- Teclas sin la media luna de luz de la maqueta — usuario (2026-12-23)

## Buenas prácticas exigidas
Test-First, matriz de dispositivos, WCAG 2.1 AA, tokens solo en `lib/ui/core/theme/`, una clase por fichero, SOLID/KISS/YAGNI, fuente y su licencia OFL incluidas en la app, sin red ni nada guardado entre visitas. Documentación: `CLAUDE.md`.
Detalle en el [README](README.md).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze, test y `tool/test_web_audio.sh` en verde en local y CI
- [ ] Documentación actualizada
- [ ] Probado por el usuario en un móvil real, en claro y oscuro

## Fuera de alcance
- Peces, algas o burbujas animados: si se quiere más vida.
- Recordar el tema entre visitas: solo si cambia la norma de privacidad de no guardar nada.
- Colores de la barra del navegador e iconos con este tema: si desentonan.

## Handoff
`architect` debe decidir:
- Teclas totalmente redondas con objetivo táctil de 48 px o más.
- Texto y teclas sobre las algas del fondo: comprobar el contraste en el peor caso.
- Colores que la maqueta no define (`sunflower`, `mint`, `lilac`, `cobalt`, `shine`, `onPiece`, `error`, `onError`): derivarlos de su paleta.
