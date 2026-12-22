# Crear el tema «Plastilina» de churros de colores — HU-03
Plan: [README](README.md) · Jira: [HANGMAN-30](https://fortizfe.atlassian.net/browse/HANGMAN-30) · Epic: [HANGMAN-27](https://fortizfe.atlassian.net/browse/HANGMAN-27)

## Contexto y valor
La lista de temas ofrece Bloques, Papel, Cristal y Constelación. Esta HU añade
«Plastilina»: piezas blandas de plastilina, sobre rosa en claro y cacao en oscuro.
Éxito: Plastilina se puede elegir en la lista y toda la app cambia en claro y
oscuro, sin scroll en la matriz de dispositivos.

## Historias
- **HU-03.1** Como niño o niña que juega quiero elegir el tema «Plastilina» para jugar con piezas blandas que parecen de plastilina. — P3, web (y android/ios sin build en CI)

## Diseño
- Lienzo jugable: [Hangman: 4 temas nuevos](https://claude.ai/artifact/5St53KMWCv43PpokXMLgkR) (privado de su autor)
- [Pantallas](disenos/plastilina/pantallas.png): portada, partida en claro y oscuro, y final con el personaje dormido
- [Valores exactos](disenos/plastilina/valores.md): paleta por rol, letra, forma y movimiento
- Dibujo por fases: [claro](disenos/plastilina/dibujo-claro.svg) · [oscuro](disenos/plastilina/dibujo-oscuro.svg) (un grupo `fase-NN-…` por fase, lienzo 200×240, caras despierta y dormida)
- Escenario: [claro](disenos/plastilina/fondo-claro.svg) · [oscuro](disenos/plastilina/fondo-oscuro.svg)
- Maqueta jugable sin conexión a claude.ai: `disenos/plastilina/maqueta/portada.html`

## Criterios de aceptación
- **Given** el panel «Tema» de la portada **When** elijo Plastilina en la lista (nombre «Plastilina» / «Clay» y tecla de muestra) **Then** toda la app cambia al instante, en claro y oscuro: fondo rosa en claro y cacao en oscuro con ondas y bolitas de plastilina fijas; teclas y botones blandos, con brillo arriba y canto oscuro abajo, y tipografía Sniglet incluida en la app.
- **Given** el tema Plastilina **When** pulso una tecla o un botón **Then** responde al tocar, no al soltar, y se aplasta y se ensancha un poco antes de volver a su forma; con reducir movimiento activado no se mueve (se atenúa, como en los otros temas).
- **Given** el tema Plastilina en una partida **When** acierto o fallo una letra **Then** su tecla muestra el estado con color y con ✓ o ✗, y la fallada además tachada.
- **Given** una partida con el tema Plastilina **When** fallo **Then** la siguiente de las mismas 12 fases del dibujo cae estirada y se asienta con un pequeño rebote; el personaje es un osito naranja, que al perder se duerme y nunca se asusta. Con reducir movimiento, la pieza aparece sin animarse.
- **Given** la portada con el tema Plastilina **When** un lector de pantalla llega al dibujo **Then** lee «Un osito sonriente de plastilina naranja, junto a una horca de churros de colores» / «A smiling orange clay bear, next to a gallows made of colourful clay rolls».
- **Given** el tema Plastilina en claro u oscuro **When** se muestra cualquier pantalla (portada, 1 jugador, 2 jugadores, finales y diálogos) en los dispositivos soportados, en vertical, horizontal y tablet **Then** no hay scroll, los objetivos táctiles miden ≥ 48 px, el texto tiene contraste ≥ 4,5:1 (también sobre el escenario) y los contornos de las piezas y del dibujo ≥ 3:1.
- **Given** el texto al 200 % **When** uso cualquier pantalla con el tema Plastilina **Then** nada se corta ni se desborda.
- **Given** un teclado en la web **When** recorro los controles con el tema Plastilina **Then** el foco se ve siempre.
- **Given** los demás temas **When** se usan **Then** se ven y se mueven igual que hoy.

Vacío, red y permisos: no aplican, un tema no carga datos ni pide nada.

## Dependencias
Bloqueada por: HU-02 (tocan los mismos ficheros) · Bloquea a: HU-04

## Decisiones confirmadas
- Se desarrolla a partir de la maqueta «Plastilina» del lienzo — usuario (2026-12-22)
- Pulsación y llegada de las piezas propias del tema, como en la maqueta — usuario (2026-12-22)
- Orden y prioridad (P3) — usuario (2026-12-22)
- Una HU, una rama y una PR — usuario (2026-12-22)
- Buenas prácticas: las mismas del plan 005 — usuario (2026-12-22)
- Los colores de la maqueta que no cumplan contraste se ajustan — usuario (2026-12-22)
- Nombre en inglés «Clay» y las dos descripciones del dibujo — usuario (2026-12-22)
- Con reducir movimiento, la pieza aparece de golpe, sin fundido — usuario (2026-12-22)
- Teclas y botones llevan un contorno fino de 1,5 px que la maqueta no tiene — usuario (2026-12-22)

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
- Huellas o deformación al arrastrar el dedo: si los niños lo intentan.
- Bolitas de fondo animadas: si se quiere más vida.
- Recordar el tema entre visitas: solo si cambia la norma de privacidad de no guardar nada.
- Colores de la barra del navegador e iconos con este tema: si desentonan.

## Handoff
`architect` debe decidir:
- Sniglet en negrita (800) solo para títulos: en teclas y en la palabra se emborrona y va en 400.
- El brillo y la sombra interior de las piezas no existen hoy en `AppShape`.
- Piezas del dibujo que no llegan a 3:1 con el fondo en la maqueta y hay que ajustar: claro, poste: 2.8:1 en su mejor color.
- Colores que la maqueta no define (`sunflower`, `mint`, `lilac`, `cobalt`, `shine`, `onPiece`, `error`, `onError`): derivarlos de su paleta.
