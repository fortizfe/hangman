# Crear el tema «Pizarra» de cuaderno y tiza — HU-01
Plan: [README](README.md) · Jira: [HANGMAN-28](https://fortizfe.atlassian.net/browse/HANGMAN-28) · Epic: [HANGMAN-27](https://fortizfe.atlassian.net/browse/HANGMAN-27)

## Contexto y valor
La lista de temas ofrece Bloques, Papel, Cristal y Constelación. Esta HU añade
«Pizarra»: un cuaderno de cuadros con rotuladores en claro y una pizarra verde con tiza en oscuro.
Éxito: Pizarra se puede elegir en la lista y toda la app cambia en claro y
oscuro, sin scroll en la matriz de dispositivos.

## Historias
- **HU-01.1** Como niño o niña que juega quiero elegir el tema «Pizarra» para jugar al ahorcado como se dibuja en clase, a mano. — P2, web (y android/ios sin build en CI)

## Diseño
- Lienzo jugable: [Hangman: 4 temas nuevos](https://claude.ai/artifact/5St53KMWCv43PpokXMLgkR) (privado de su autor)
- [Pantallas](disenos/pizarra/pantallas.png): portada, partida en claro y oscuro, y final con el personaje dormido
- [Valores exactos](disenos/pizarra/valores.md): paleta por rol, letra, forma y movimiento
- Dibujo por fases: [claro](disenos/pizarra/dibujo-claro.svg) · [oscuro](disenos/pizarra/dibujo-oscuro.svg) (un grupo `fase-NN-…` por fase, lienzo 200×240, caras despierta y dormida)
- Escenario: [claro](disenos/pizarra/fondo-claro.svg) · [oscuro](disenos/pizarra/fondo-oscuro.svg)
- Maqueta jugable sin conexión a claude.ai: `disenos/pizarra/maqueta/portada.html`

## Criterios de aceptación
- **Given** el panel «Tema» de la portada **When** elijo Pizarra en la lista (nombre «Pizarra» / «Chalkboard» y tecla de muestra) **Then** toda la app cambia al instante, en claro y oscuro: cuaderno de cuadros con trazos de rotulador en claro y pizarra verde con trazos de tiza en oscuro, garabatos fijos y tenues de fondo (sol, nube, estrella, corazón), teclas y botones de borde irregular como hecho a mano, y tipografía Playpen Sans incluida en la app.
- **Given** el tema Pizarra **When** pulso una tecla o un botón **Then** responde al tocar, no al soltar, y se ladea y se encoge ligeramente; con reducir movimiento activado no se mueve (se atenúa, como en los otros temas).
- **Given** el tema Pizarra en una partida **When** acierto o fallo una letra **Then** su tecla muestra el estado con color y con ✓ o ✗, y la fallada además tachada.
- **Given** una partida con el tema Pizarra **When** fallo **Then** la siguiente de las mismas 12 fases del dibujo se dibuja sola, trazo a trazo, en su sitio; el personaje es un niño de pelo de punta dibujado a mano, que al perder se duerme y nunca se asusta. Con reducir movimiento, la pieza aparece sin animarse.
- **Given** la portada con el tema Pizarra **When** un lector de pantalla llega al dibujo **Then** lee «Un niño sonriente dibujado a mano, junto a una horca a trazos» / «A smiling hand-drawn child, next to a sketched gallows».
- **Given** el tema Pizarra en claro u oscuro **When** se muestra cualquier pantalla (portada, 1 jugador, 2 jugadores, finales y diálogos) en los dispositivos soportados, en vertical, horizontal y tablet **Then** no hay scroll, los objetivos táctiles miden ≥ 48 px, el texto tiene contraste ≥ 4,5:1 (también sobre el escenario) y los contornos de las piezas y del dibujo ≥ 3:1.
- **Given** el texto al 200 % **When** uso cualquier pantalla con el tema Pizarra **Then** nada se corta ni se desborda.
- **Given** un teclado en la web **When** recorro los controles con el tema Pizarra **Then** el foco se ve siempre.
- **Given** los demás temas **When** se usan **Then** se ven y se mueven igual que hoy.

Vacío, red y permisos: no aplican, un tema no carga datos ni pide nada.

## Dependencias
Bloqueada por: — · Bloquea a: HU-02

## Decisiones confirmadas
- Se desarrolla a partir de la maqueta «Pizarra» del lienzo — usuario (2026-12-22)
- Pulsación y llegada de las piezas propias del tema, como en la maqueta — usuario (2026-12-22)
- Orden y prioridad (P2) — usuario (2026-12-22)
- Una HU, una rama y una PR — usuario (2026-12-22)
- Buenas prácticas: las mismas del plan 005 — usuario (2026-12-22)
- Los colores de la maqueta que no cumplan contraste se ajustan — usuario (2026-12-22)
- Nombre en inglés «Chalkboard» y las dos descripciones del dibujo — usuario (2026-12-22)
- Playpen Sans reducida a los caracteres de ES y EN — usuario (2026-12-22)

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
- Garabatos de fondo animados: si se quiere más vida.
- Textura real de tiza o papel: si los trazos planos no convencen.
- Recordar el tema entre visitas: solo si cambia la norma de privacidad de no guardar nada.
- Colores de la barra del navegador e iconos con este tema: si desentonan.

## Handoff
`architect` debe decidir:
- Playpen Sans pesa 1,5 MB (las otras letras de la app, como mucho unos 200 KB): decidir cómo reducirla, por ejemplo dejando solo los caracteres de ES y EN, antes de incluirla.
- Cómo dibujar un trazo progresivamente y las esquinas irregulares: hoy `AppShape` solo tiene radios iguales y `HangmanArt` solo sabe soltar o encender la pieza.
- Piezas del dibujo que no llegan a 3:1 con el fondo en la maqueta y hay que ajustar: claro, cuerda: 2.8:1 en su mejor color.
- Colores que la maqueta no define (`sunflower`, `mint`, `lilac`, `cobalt`, `shine`, `onPiece`, `error`, `onError`): derivarlos de su paleta.
