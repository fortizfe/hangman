# Crear el tema «Circo» bajo la carpa — HU-04
Plan: [README](README.md) · Jira: [HANGMAN-37](https://fortizfe.atlassian.net/browse/HANGMAN-37) · Epic: [HANGMAN-33](https://fortizfe.atlassian.net/browse/HANGMAN-33)

## Contexto y valor
La lista de temas ofrece los de hoy, Cómic, Selva y Polo Norte. Esta HU añade «Circo»: la carpa del circo: toldo de rayas arriba y bombillas fijas abajo; crema en claro y granate en oscuro.
Éxito: Circo se puede elegir en la lista y toda la app cambia en claro y
oscuro, sin scroll en la matriz de dispositivos.

## Historias
- **HU-04.1** Como niño o niña que juega quiero elegir el tema «Circo» para cambiar el aspecto del juego. — P3, web (y android/ios sin build en CI)

## Diseño
- Lienzo: [Hangman: 4 temas nuevos](https://claude.ai/artifact/Qht1G5d68h1ngfRDUR9xAZ) (privado de su autor)
- [Pantallas](disenos/circo/pantallas.png): partida de 1 jugador en claro y oscuro
- [Valores](disenos/circo/valores.md): paleta por rol, letra, forma y movimiento
- Dibujo por fases: [claro](disenos/circo/dibujo-claro.svg) · [oscuro](disenos/circo/dibujo-oscuro.svg) (grupos `fase-NN-…`, lienzo 200×240, solo la cara despierta)
- [Maqueta](disenos/circo/maqueta.html) (la letra se carga de Google Fonts solo en la maqueta)

## Criterios de aceptación
- **Given** el panel «Tema» de la portada **When** elijo Circo en la lista (nombre «Circo» / «Circus» y tecla de muestra) **Then** toda la app cambia al instante, en claro y oscuro: la carpa del circo: toldo de rayas arriba y bombillas fijas abajo; crema en claro y granate en oscuro, con botones píldora, teclas de 12 px de radio con canto, y la tecla acertada picada como una entrada, y tipografía Lilita One incluida en la app.
- **Given** el tema Circo **When** pulso una tecla o un botón **Then** responde al tocar, no al soltar: la pieza se achata como un tambor; con reducir movimiento activado no se mueve (se atenúa, como en los otros temas).
- **Given** el tema Circo en una partida **When** acierto o fallo una letra **Then** su tecla muestra el estado con color y con ✓ o ✗, y la fallada además tachada.
- **Given** una partida con el tema Circo **When** fallo **Then** la siguiente de las 12 fases (base, poste, viga, tirante, cuerda, cabeza, cara, cuerpo, dos brazos y dos piernas) se infla como un globo; la figura es un elefante que cuelga de un poste de carpa a rayas con banderín. Con reducir movimiento, la pieza aparece de golpe.
- **Given** una partida perdida con el tema Circo **When** se ve el final **Then** el personaje se duerme y nunca se asusta.
- **Given** la portada con el tema Circo **When** un lector de pantalla llega al dibujo **Then** lee «Un elefante sonriente colgado de un poste de carpa» / «A smiling elephant hanging from a circus tent pole».
- **Given** el tema Circo en claro u oscuro **When** se muestra cualquier pantalla (portada, 1 jugador, 2 jugadores, finales y diálogos) en los dispositivos soportados, en vertical, horizontal y tablet **Then** no hay scroll, los objetivos táctiles miden ≥ 48 px, el texto tiene contraste ≥ 4,5:1 (también sobre el fondo) y los contornos de las piezas y del dibujo ≥ 3:1.
- **Given** el texto al 200 % **When** uso cualquier pantalla con el tema Circo **Then** nada se corta ni se desborda.
- **Given** un teclado en la web **When** recorro los controles con el tema Circo **Then** el foco se ve siempre.
- **Given** los demás temas **When** se usan **Then** se ven y se mueven igual que hoy.

Vacío, red y permisos: no aplican, un tema no carga datos ni pide nada.

## Dependencias
Bloqueada por: HU-03 (tocan los mismos ficheros) · Bloquea a: —

## Decisiones confirmadas
- Se desarrolla a partir de la maqueta «Circo» con la figura colgada de la horca como los demás temas — usuario (2026-12-23)
- Lo que la maqueta no muestra (portada, 2 jugadores, finales, horizontal, tablet) se deriva al diseñar; fondo fijo — usuario (2026-12-23)
- El personaje se duerme al perder; teclas con ✓/✗; con reducir movimiento la pieza aparece de golpe; los colores sin contraste se ajustan — usuario (2026-12-23)
- Textos ES/EN, pulsación y llegada tal cual — usuario (2026-12-23)
- Orden y prioridad (P3); una HU, una rama y una PR — usuario (2026-12-23)
- Buenas prácticas: las de los planes 005 y 006 — usuario (2026-12-23)

## Buenas prácticas exigidas
Test-First (`test-first`), matriz de dispositivos, WCAG 2.1 AA, tokens solo en `lib/ui/core/theme/`, una clase por fichero, SOLID/KISS/YAGNI, `flutter-architecture` y `flutter-design`, fuente y su licencia incluidas en la app, sin red ni nada guardado entre visitas. Documentación: `CLAUDE.md`.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze, test y `tool/test_web_audio.sh` en verde en local y CI
- [ ] Documentación actualizada
- [ ] Probado por el usuario en un móvil real, en claro y oscuro

## Fuera de alcance
- Fondo animado: si se quiere más vida.
- Sonidos propios del tema: si se piden.
- Recordar el tema entre visitas: solo si cambia la norma de privacidad de no guardar nada.
- Colores de la barra del navegador e iconos con este tema: si desentonan.

## Handoff
`architect` debe decidir:
- Las muescas de la tecla acertada no pueden recortar el canto ni el foco.
- Toldo y bombillas no deben tapar controles ni quedar fuera de `SafeArea`.
- Lilita One tiene un solo peso.
- La llegada nueva en `PieceArrival` y cómo `HangmanArt` reconoce el tema.
- La cara dormida y los colores de `AppPalette` que la maqueta no define.
