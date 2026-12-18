# Partida de dos jugadores — HU-03
Plan: [README](README.md) · Jira: [HANGMAN-4](https://fortizfe.atlassian.net/browse/HANGMAN-4) · Epic: [HANGMAN-1](https://fortizfe.atlassian.net/browse/HANGMAN-1)

## Contexto y valor
Dos niños (o un niño y un adulto) juegan en el mismo dispositivo: uno escribe
una palabra en secreto y el otro la adivina, por turnos, con marcador. Éxito:
dos jugadores completan una partida hasta la meta y se ve claramente quién
gana.

## Historias
- **HU-03.1** Como jugadores queremos poner nuestros nombres y elegir a cuántos puntos jugamos para personalizar la partida. — P1, web
- **HU-03.2** Como jugador que propone, quiero escribir una palabra en secreto y pasar el dispositivo para que mi rival la adivine. — P1, web
- **HU-03.3** Como jugadores queremos ver el marcador y turnarnos tras cada palabra hasta que alguien llegue a la meta. — P1, web

## Reglas
- Nombres opcionales; si se dejan vacíos, «Jugador 1» y «Jugador 2» (traducidos). Máximo 12 caracteres, sin espacios al inicio ni al final.
- Meta: 3, 5 o 7 puntos. Gana el primero que llegue.
- Empieza escribiendo el Jugador 1 y adivinando el Jugador 2.
- Si quien adivina acierta, gana 1 punto. Si se queda sin fallos, el punto es para quien escribió.
- Los roles se cambian tras cada palabra, se acierte o no.
- La palabra: solo letras (incluidas ñ y vocales con tilde del idioma), sin espacios, números ni símbolos, de 3 a 12 letras. Se guarda en mayúsculas.
- Fallos permitidos por palabra: 10 (como en medio). Sin pista.
- Tildes y Ñ: mismas reglas que en HU-02.

## Criterios de aceptación

### HU-03.1 Preparación
- **Given** la portada **When** se pulsa «2 jugadores» **Then** aparece la preparación con dos campos de nombre y la meta (3, 5, 7; preseleccionada 5) y el botón «Empezar».
- **Given** los nombres vacíos **When** se pulsa «Empezar» **Then** los jugadores se llaman «Jugador 1» y «Jugador 2».
- **Given** un nombre de más de 12 caracteres **When** se escribe **Then** no se admiten más caracteres y se indica el límite.
- **Given** la preparación **When** se pulsa «Volver» **Then** se regresa a la portada.

### HU-03.2 Escribir y pasar
- **Given** el turno de escribir de un jugador **When** se muestra **Then** se ve «<nombre>, escribe una palabra secreta», un campo oculto (como contraseña) con botón para mostrar u ocultar, y el botón «Listo».
- **Given** una palabra válida **When** se pulsa «Listo» o Enter **Then** aparece la pantalla «Pasa el dispositivo a <rival>» con el botón «Estoy listo/a», y la palabra no se ve en ningún momento.
- **Given** una palabra con espacios, números o símbolos, con menos de 3 o más de 12 letras, o vacía **When** se pulsa «Listo» **Then** no avanza y se muestra un mensaje de error concreto, anunciado por el lector de pantalla y asociado al campo.
- **Given** la pantalla «Pasa el dispositivo» **When** el rival pulsa «Estoy listo/a» **Then** empieza la partida con el tablero de HU-02 (huecos, teclado del idioma, ahorcado de 12 fases completado en 10 fallos), sin pista.

### HU-03.3 Marcador y turnos
- **Given** una partida de dos jugadores **When** se juega **Then** el marcador muestra siempre los dos nombres, sus puntos, la meta y quién adivina ahora.
- **Given** quien adivina completa la palabra **When** termina la palabra **Then** gana 1 punto, se ve el resultado con la palabra y el marcador actualizado, y el botón «Siguiente ronda».
- **Given** quien adivina agota los fallos **When** termina la palabra **Then** el punto es para quien escribió, se muestra la palabra y el marcador actualizado, y el botón «Siguiente ronda».
- **Given** «Siguiente ronda» **When** se pulsa **Then** los roles se cambian: quien adivinaba pasa a escribir.
- **Given** un jugador llega a la meta **When** termina la palabra **Then** aparece la pantalla de ganador (celebración kawaii) con el marcador final y los botones «Revancha» (mismos nombres y meta, marcador a cero) y «Menú».
- **Given** una partida en curso **When** se pulsa «Salir» **Then** se pide confirmación («Se perderá el marcador»); al confirmar se vuelve a la portada; al cancelar se sigue jugando.
- **Given** una partida en curso **When** se cambia el idioma **Then** la interfaz y el teclado de las palabras siguientes cambian; la palabra en curso se mantiene.
- **Given** una recarga de la página **When** vuelve a cargar **Then** la partida se ha perdido (no hay persistencia) y se ve la portada.
- **Given** un lector de pantalla **When** cambia el marcador o el turno **Then** se anuncia («Punto para Ana. Ana 2, Leo 1»); la pantalla de ganador anuncia quién ha ganado.
- **Given** un usuario de teclado **When** recorre preparación, escritura, «pasa el dispositivo» y fin de ronda **Then** todo se puede hacer con Tab/Enter, con el foco en el control principal de cada pantalla.
- **Given** una ventana compacta **When** se juega **Then** el marcador es una barra compacta encima del tablero; **Given** expandida **Then** el marcador se muestra junto al tablero.
- **Given** «reducir movimiento» activo **When** se celebra el ganador **Then** no hay confeti animado.

## Dependencias
Bloqueada por: HU-02 (motor, tablero, teclado, dibujo) · Bloquea a: —

## Decisiones confirmadas
- Nombres opcionales y meta 3/5/7, gana el primero que llega — usuario (2026-12-18)
- Roles cambian tras cada palabra; acierto → punto a quien adivina; fallo → punto a quien escribió — usuario (2026-12-18)
- Campo oculto, sin pista, 3-12 letras, solo letras; pantalla «pasa el dispositivo» — usuario (2026-12-18)
- Sin persistencia — usuario (2026-12-18)
- fallos por palabra como en medio (ahora 10), meta 5 preseleccionada, nombres de hasta 12 caracteres, empieza escribiendo el Jugador 1, confirmación al salir, «Revancha». — usuario (2026-12-18, propuestas confirmadas)

## Buenas prácticas exigidas
- Tests: Test-First; unit de la validación de la palabra y de la lógica de rondas y marcador (puntos, cambio de roles, meta); widget tests de preparación, escritura, «pasa el dispositivo», marcador y ganador; un `integration_test` de una partida a 3 puntos.
- Diseño: reutilizar motor y tablero de HU-02 sin duplicar; `flutter-architecture`.
- Accesibilidad: WCAG 2.1 AA (criterios arriba); el campo oculto lleva su etiqueta y el botón de ver la suya.
- Seguridad y privacidad: los nombres solo en memoria; validación de la entrada.
- Errores y observabilidad: errores de validación en la UI; nada se envía fuera.
- Documentación: README actualizado con el modo.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y en CI
- [ ] Desplegado en producción y probado en móvil y escritorio

## Fuera de alcance
- Pista en el modo 2 jugadores — descartada por el usuario.
- Más de dos jugadores o equipos — si se pide.
- Filtro de palabrotas en la palabra escrita — entre jugadores presentes; si se pide.
- Elegir la dificultad o los fallos en 2 jugadores — si se pide.

## Handoff
`architect` decide: modelo de la partida a puntos (estado de rondas), cómo se
reutiliza el tablero de HU-02 y el flujo de navegación entre escribir, pasar,
adivinar y resultado.
