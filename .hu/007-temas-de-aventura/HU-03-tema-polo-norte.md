# Crear el tema «Polo Norte» de hielo y nieve — HU-03
Plan: [README](README.md) · Jira: [HANGMAN-36](https://fortizfe.atlassian.net/browse/HANGMAN-36) · Epic: [HANGMAN-33](https://fortizfe.atlassian.net/browse/HANGMAN-33)

## Contexto y valor
La lista de temas ofrece los de hoy, Cómic y Selva. Esta HU añade «Polo Norte»: nieve y hielo con copos fijos, y aurora en oscuro.
Éxito: Polo Norte se puede elegir en la lista y toda la app cambia en claro y
oscuro, sin scroll en la matriz de dispositivos.

## Historias
- **HU-03.1** Como niño o niña que juega quiero elegir el tema «Polo Norte» para cambiar el aspecto del juego. — P3, web (y android/ios sin build en CI)

## Diseño
- Lienzo: [Hangman: 4 temas nuevos](https://claude.ai/artifact/Qht1G5d68h1ngfRDUR9xAZ) (privado de su autor)
- [Pantallas](disenos/polo-norte/pantallas.png): partida de 1 jugador en claro y oscuro
- [Valores](disenos/polo-norte/valores.md): paleta por rol, letra, forma y movimiento
- Dibujo por fases: [claro](disenos/polo-norte/dibujo-claro.svg) · [oscuro](disenos/polo-norte/dibujo-oscuro.svg) (grupos `fase-NN-…`, lienzo 200×240, solo la cara despierta)
- [Maqueta](disenos/polo-norte/maqueta.html) (la letra se carga de Google Fonts solo en la maqueta)

## Criterios de aceptación
- **Given** el panel «Tema» de la portada **When** elijo Polo Norte en la lista (nombre «Polo Norte» / «North Pole» y tecla de muestra) **Then** toda la app cambia al instante, en claro y oscuro: nieve y hielo con copos fijos, y aurora en oscuro, con piezas redondeadas con nieve en el borde superior y un canto corto, y tipografía Baloo 2 incluida en la app.
- **Given** el tema Polo Norte **When** pulso una tecla o un botón **Then** responde al tocar, no al soltar: la pieza baja de golpe, sin transición; con reducir movimiento activado no se mueve (se atenúa, como en los otros temas).
- **Given** el tema Polo Norte en una partida **When** acierto o fallo una letra **Then** su tecla muestra el estado con color y con ✓ o ✗, y la fallada además tachada.
- **Given** una partida con el tema Polo Norte **When** fallo **Then** la siguiente de las 12 fases (base, poste, viga, tirante, cuerda, cabeza, cara, cuerpo, dos brazos y dos piernas) llega rodando; la figura es un pingüino con bufanda que cuelga de una horca de bloques de hielo. Con reducir movimiento, la pieza aparece de golpe.
- **Given** una partida perdida con el tema Polo Norte **When** se ve el final **Then** el personaje se duerme y nunca se asusta.
- **Given** la portada con el tema Polo Norte **When** un lector de pantalla llega al dibujo **Then** lee «Un pingüino sonriente con bufanda, colgado de una horca de hielo» / «A smiling penguin in a scarf, hanging from an ice gallows».
- **Given** el tema Polo Norte en claro u oscuro **When** se muestra cualquier pantalla (portada, 1 jugador, 2 jugadores, finales y diálogos) en los dispositivos soportados, en vertical, horizontal y tablet **Then** no hay scroll, los objetivos táctiles miden ≥ 48 px, el texto tiene contraste ≥ 4,5:1 (también sobre el fondo) y los contornos de las piezas y del dibujo ≥ 3:1.
- **Given** el texto al 200 % **When** uso cualquier pantalla con el tema Polo Norte **Then** nada se corta ni se desborda.
- **Given** un teclado en la web **When** recorro los controles con el tema Polo Norte **Then** el foco se ve siempre.
- **Given** los demás temas **When** se usan **Then** se ven y se mueven igual que hoy.

Vacío, red y permisos: no aplican, un tema no carga datos ni pide nada.

## Dependencias
Bloqueada por: HU-02 (tocan los mismos ficheros) · Bloquea a: HU-04

## Decisiones confirmadas
- Se desarrolla a partir de la maqueta «Polo Norte» con la figura colgada de la horca como los demás temas — usuario (2026-12-23)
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
- La nieve del borde superior es blanca sobre superficie blanca en claro: el contorno debe seguir ≥ 3:1.
- Figura y horca claras sobre panel claro: contraste de los contornos.
- La llegada nueva en `PieceArrival` y cómo `HangmanArt` reconoce el tema.
- La cara dormida y los colores de `AppPalette` que la maqueta no define.
