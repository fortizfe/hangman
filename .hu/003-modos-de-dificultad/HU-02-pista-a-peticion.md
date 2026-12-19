# Pista a petición en el modo medio — HU-02
Plan: [README](README.md) · Jira: [HANGMAN-14](https://fortizfe.atlassian.net/browse/HANGMAN-14) · Epic: [HANGMAN-12](https://fortizfe.atlassian.net/browse/HANGMAN-12)

## Contexto y valor
Tras HU-01, fácil enseña la categoría, difícil no enseña nada y medio todavía
la enseña siempre. Con esta HU, en medio la pista es una decisión del niño:
puede pedirla, pero le cuesta un fallo. Así, medio queda entre fácil y difícil
y el niño aprende a valorar la ayuda.
Éxito: en medio, la categoría solo se ve si se pide, pedirla gasta un fallo, y
pedirla nunca hace perder la partida.

## Historias
- **HU-02.1** Como niño que juega en medio quiero pedir una pista cuando me atasco, a cambio de un fallo, para decidir yo si la necesito. — P1, web

## Criterios de aceptación
- **Given** una palabra nueva en medio **When** empieza **Then** no se ve la categoría y hay un botón-ficha «Pista (−1 fallo)» / «Hint (−1 miss)».
- **Given** el botón activo **When** se pulsa (toque, clic, Enter o Espacio) **Then** aparece la categoría («Pista: {categoría}» con `HintChip`), el contador de fallos baja en 1, el dibujo avanza como en un fallo, suena el sonido de fallo y el botón desaparece.
- **Given** la pista ya pedida **When** sigue la palabra **Then** la categoría se sigue viendo y no se puede volver a pedir.
- **Given** solo queda 1 fallo **When** se muestra el botón **Then** está desactivado y se ve el motivo «Te queda solo 1 fallo» / «Only 1 miss left», que también lee el lector de pantalla.
- **Given** la palabra terminada (ganada o perdida) **When** se muestra el final **Then** el botón no está.
- **Given** la siguiente palabra **When** empieza **Then** la pista vuelve a estar oculta y el botón disponible.
- **Given** se cambia el idioma a mitad de palabra **When** sigue la partida **Then** la pista y su estado no cambian (la palabra mantiene su idioma, como hoy).
- **Given** fácil **Then** la categoría se ve desde el principio y no hay botón. **Given** difícil **Then** no hay ni categoría ni botón.
- **Given** un lector de pantalla **When** se pide la pista **Then** se anuncia la categoría y los fallos que quedan.
- **Given** reducir movimiento **When** aparece la pista **Then** aparece sin animación de movimiento.
- **Given** 393×852 y 852×393, en claro y oscuro **When** se juega en medio **Then** la partida sigue cabiendo sin scroll con el botón (objetivo de 48 px o más) y pasa `meetsGuideline`; en expandido se reparte a lo ancho.
- **Given** texto al 200 % **When** se muestra **Then** el botón y la pista no se cortan.

## Dependencias
Bloqueada por: HU-01 (fallos de medio y pista por modo) · Bloquea a: —

## Decisiones confirmadas
- Pista a petición solo en medio; gasta 1 fallo — usuario (2026-12-19)
- Se desactiva si solo queda 1 fallo; una vez por palabra — usuario (2026-12-19)
- Cuenta como un fallo: el contador baja, el dibujo avanza y suena el fallo — usuario (2026-12-19)
- La pista es la categoría, mostrada con `HintChip` — `lib/ui/one_player/widgets/hint_chip.dart`
- Botón con el estilo Bloques (`BlockButton`) — `CLAUDE.md`

## Buenas prácticas exigidas
- Tests: Test-First. Unit del dominio (pedir la pista suma un fallo, no se puede con 1 restante, ni dos veces, ni con la partida terminada) y del ViewModel; widget de la partida en medio (antes y después de pedirla, desactivado), fácil y difícil, en 393×852, 852×393 y expandido, en claro y oscuro, con `meetsGuideline`; test de layout sin scroll a 393×852; teclado.
- Diseño: `flutter-architecture` + `flutter-design`, una clase por fichero, reutilizar `BlockButton` y `HintChip`.
- Accesibilidad: WCAG 2.1 AA; el estado desactivado se explica con texto, no solo con color.
- Seguridad: —
- Errores y observabilidad: —
- Documentación: `CLAUDE.md` si cambia la descripción de los modos.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Probado en iPhone (Safari) en vertical y en horizontal

## Fuera de alcance
- Otras pistas (destapar una letra, la primera letra): si la categoría se queda corta.
- Pista a petición en dos jugadores.
- Un sonido propio para la pista: si se pide tras probarlo.

## Handoff
`architect` decide: si «pedir pista» vive en `HangmanGame` o en el ViewModel,
cómo lo cuenta `misses` sin ser una letra, dónde va el botón en compacto y en
horizontal para que quepa sin scroll, y cómo se anuncia el cambio.
