# Crear el tema «Píxel» de videojuego de bloques — HU-02
Plan: [README](README.md) · Jira: [HANGMAN-29](https://fortizfe.atlassian.net/browse/HANGMAN-29) · Epic: [HANGMAN-27](https://fortizfe.atlassian.net/browse/HANGMAN-27)

## Contexto y valor
La lista de temas ofrece Bloques, Papel, Cristal y Constelación. Esta HU añade
«Píxel»: un videojuego de píxeles: día amarillo en claro y noche ciruela en oscuro.
Éxito: Píxel se puede elegir en la lista y toda la app cambia en claro y
oscuro, sin scroll en la matriz de dispositivos.

## Historias
- **HU-02.1** Como niño o niña que juega quiero elegir el tema «Píxel» para jugar dentro de un videojuego antiguo. — P2, web (y android/ios sin build en CI)

## Diseño
- Lienzo jugable: [Hangman: 4 temas nuevos](https://claude.ai/artifact/5St53KMWCv43PpokXMLgkR) (privado de su autor)
- [Pantallas](disenos/pixel/pantallas.png): portada, partida en claro y oscuro, y final con el personaje dormido
- [Valores exactos](disenos/pixel/valores.md): paleta por rol, letra, forma y movimiento
- Dibujo por fases: [claro](disenos/pixel/dibujo-claro.svg) · [oscuro](disenos/pixel/dibujo-oscuro.svg) (un grupo `fase-NN-…` por fase, lienzo 200×240, caras despierta y dormida)
- Escenario: [claro](disenos/pixel/fondo-claro.svg) · [oscuro](disenos/pixel/fondo-oscuro.svg)
- Maqueta jugable sin conexión a claude.ai: `disenos/pixel/maqueta/portada.html`

## Criterios de aceptación
- **Given** el panel «Tema» de la portada **When** elijo Píxel en la lista (nombre «Píxel» / «Pixel» y tecla de muestra) **Then** toda la app cambia al instante, en claro y oscuro: escenario de píxeles con colinas, nubes y sol en claro y luna y estrellas en oscuro, fijo; teclas y botones de esquinas escalonadas con canto inferior, y tipografía Jersey 10 incluida en la app.
- **Given** el tema Píxel **When** pulso una tecla o un botón **Then** responde al tocar, no al soltar, y baja en seco sobre su canto, sin transición; con reducir movimiento activado no se mueve (se atenúa, como en los otros temas).
- **Given** el tema Píxel en una partida **When** acierto o fallo una letra **Then** su tecla muestra el estado con color y con ✓ o ✗, y la fallada además tachada.
- **Given** una partida con el tema Píxel **When** fallo **Then** la siguiente de las mismas 12 fases del dibujo aparece a saltos, bajando en pocos pasos; el personaje es un robot, que al perder se duerme y nunca se asusta. Con reducir movimiento, la pieza aparece sin animarse.
- **Given** la portada con el tema Píxel **When** un lector de pantalla llega al dibujo **Then** lee «Un robot sonriente hecho de píxeles, junto a una horca de bloques» / «A smiling pixel robot, next to a gallows made of blocks».
- **Given** el tema Píxel en claro u oscuro **When** se muestra cualquier pantalla (portada, 1 jugador, 2 jugadores, finales y diálogos) en los dispositivos soportados, en vertical, horizontal y tablet **Then** no hay scroll, los objetivos táctiles miden ≥ 48 px, el texto tiene contraste ≥ 4,5:1 (también sobre el escenario) y los contornos de las piezas y del dibujo ≥ 3:1.
- **Given** el texto al 200 % **When** uso cualquier pantalla con el tema Píxel **Then** nada se corta ni se desborda.
- **Given** un teclado en la web **When** recorro los controles con el tema Píxel **Then** el foco se ve siempre.
- **Given** los demás temas **When** se usan **Then** se ven y se mueven igual que hoy.

Vacío, red y permisos: no aplican, un tema no carga datos ni pide nada.

## Dependencias
Bloqueada por: HU-01 (tocan los mismos ficheros) · Bloquea a: HU-03

## Decisiones confirmadas
- Se desarrolla a partir de la maqueta «Píxel» del lienzo — usuario (2026-12-22)
- Pulsación y llegada de las piezas propias del tema, como en la maqueta — usuario (2026-12-22)
- Orden y prioridad (P2) — usuario (2026-12-22)
- Una HU, una rama y una PR — usuario (2026-12-22)
- Buenas prácticas: las mismas del plan 005 — usuario (2026-12-22)
- Los colores de la maqueta que no cumplan contraste se ajustan — usuario (2026-12-22)
- Nombre en inglés «Pixel» y las dos descripciones del dibujo — usuario (2026-12-22)
- Con reducir movimiento, la pieza aparece de golpe, sin fundido — usuario (2026-12-22)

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
- Escenario animado: si se quiere más vida.
- Sonidos de 8 bits: si el tema gusta y se piden sonidos por tema.
- Recordar el tema entre visitas: solo si cambia la norma de privacidad de no guardar nada.
- Colores de la barra del navegador e iconos con este tema: si desentonan.

## Handoff
`architect` debe decidir:
- Jersey 10 es estrecha: la maqueta sube los tamaños un 32 % para que se lea igual. Decidir dónde vive ese ajuste.
- Descartada Pixelify Sans: confunde C con O y B con 8. Cualquier cambio de letra debe distinguirlas.
- Las esquinas escalonadas no son un radio: `AppShape` no las cubre hoy.
- Piezas del dibujo que no llegan a 3:1 con el fondo en la maqueta y hay que ajustar: claro, refuerzo: 1.6:1 en su mejor color; claro, cuerda: 2.5:1 en su mejor color.
- Colores que la maqueta no define (`sunflower`, `mint`, `lilac`, `cobalt`, `shine`, `onPiece`, `error`, `onError`): derivarlos de su paleta.
