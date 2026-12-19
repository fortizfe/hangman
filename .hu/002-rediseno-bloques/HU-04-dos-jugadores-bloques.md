# Dos jugadores con el estilo Bloques — HU-04
Plan: [README](README.md) · Jira: [HANGMAN-11](https://fortizfe.atlassian.net/browse/HANGMAN-11) · Epic: [HANGMAN-7](https://fortizfe.atlassian.net/browse/HANGMAN-7)

## Contexto y valor
El modo de dos jugadores (`lib/ui/two_players/`) tiene pantallas propias:
preparar el duelo, escribir la palabra secreta, pasar el dispositivo, fin de
ronda, marcador, fin del duelo con confeti y el diálogo de salir. Tras HU-03 su
tablero ya tiene el estilo Bloques, pero el resto solo tiene los colores
nuevos. Esta HU completa el rediseño para que todo el juego se vea igual.
Éxito: todas las pantallas de dos jugadores caben sin scroll en 393×852 (salvo
con el teclado del sistema abierto o texto al 200 %) y usan el estilo Bloques.

## Historias
- **HU-04.1** Como pareja de jugadores queremos preparar el duelo con campos y fichas grandes para empezar enseguida. — P2, web
- **HU-04.2** Como jugador quiero escribir la palabra secreta y pasar el móvil sin que el otro la vea. — P2, web
- **HU-04.3** Como jugadores queremos ver el marcador y quién gana con el mismo estilo que el resto del juego. — P2, web

## Criterios de aceptación

### HU-04.1 Preparar el duelo
- **Given** la pantalla de preparar **When** se muestra **Then** «Preparad la partida», los dos campos de nombre (opcionales) y la elección «¿A cuántos puntos?» (3/5/7) tienen el estilo Bloques: campos con contorno de 3 px y fichas seleccionables cuyo estado se marca con algo más que el color.
- **Given** 393×852 **When** se muestra **Then** cabe sin scroll con «Empezar» en la zona del pulgar.
- **Given** el teclado del sistema abierto en iPhone **When** se escribe un nombre **Then** el campo activo sigue visible (se permite scroll).

### HU-04.2 Palabra secreta y traspaso
- **Given** escribir la palabra **When** se muestra **Then** el campo oculto, «Mostrar/Ocultar palabra», los errores de validación (en línea, con texto) y «Listo» tienen el estilo Bloques.
- **Given** la pantalla «Pasa el dispositivo a {nombre}» **When** se muestra **Then** ocupa toda la pantalla con el estilo Bloques, «¡Sin mirar la palabra!» y el botón «Estoy listo/a», sin mostrar la palabra.
- **Given** 393×852 y 852×393 **When** se muestran **Then** caben sin scroll (sin teclado del sistema) y respetan las safe areas.

### HU-04.3 Marcador y final
- **Given** una ronda en juego **When** se muestra **Then** el marcador (nombres, puntos, quién adivina y «A N puntos») va en fichas Bloques sobre la partida, y en 393×852 la partida sigue cabiendo sin scroll.
- **Given** fin de ronda **When** se muestra **Then** «¡{nombre} lo ha adivinado!» o «¡{nombre} no lo ha adivinado!», «Punto para {nombre}» y «Siguiente ronda» tienen el estilo Bloques, con el monstruo según el resultado.
- **Given** fin del duelo **When** se muestra **Then** «¡{nombre} gana!» con confeti en los colores de pieza, y «Revancha» y «Menú» como botones-ficha.
- **Given** reducir movimiento **When** termina el duelo **Then** no hay confeti en movimiento.
- **Given** el diálogo «¿Salir de la partida?» **When** se abre **Then** tiene el estilo Bloques, el foco entra en él y vuelve al cerrarlo.
- **Given** expandido y horizontal **When** se muestran estas pantallas **Then** se reparten a lo ancho sin scroll.
- **Given** un lector de pantalla **When** cambia el marcador o la fase **Then** se anuncia con los textos existentes.

## Dependencias
Bloqueada por: HU-03 (tablero compartido) · Bloquea a: —

## Decisiones confirmadas
- Rediseño completo, también dos jugadores — usuario (2026-12-19)
- Reglas del modo 2 jugadores sin cambios — plan 001
- Textos actuales sin cambios — usuario (2026-12-19)

## Buenas prácticas exigidas
- Tests: Test-First. Widget de cada pantalla en 393×852, 852×393 y expandido, en claro y oscuro, con `meetsGuideline`, texto al 200 % y reducir movimiento en el confeti. El `integration_test` de dos jugadores sigue en verde.
- Diseño: reutilizar botones-ficha y fichas de HU-01/HU-03; sin cambios en ViewModels ni dominio; una clase por fichero.
- Accesibilidad: WCAG 2.1 AA, selección no solo por color, foco del diálogo, anuncios.
- Seguridad: la palabra secreta nunca visible en la pantalla de traspaso; nombres solo en memoria.
- Errores y observabilidad: validación en línea existente.
- Documentación: —

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Flujo completo probado en iPhone real o simulador

## Fuera de alcance
- Cambiar reglas, metas o validaciones del modo 2 jugadores.
- Avatares o colores por jugador: si se piden.
- Celebración animada del monstruo: igual que en HU-02.

## Handoff
`architect` decide: el reparto del marcador en compacto para que la partida
quepa sin scroll, el estilo de los campos de texto en el tema, y el
comportamiento con el teclado del sistema abierto en iPhone.
