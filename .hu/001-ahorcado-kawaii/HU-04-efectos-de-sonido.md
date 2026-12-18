# Efectos de sonido con botón de silencio — HU-04
Plan: [README](README.md) · Jira: [HANGMAN-5](https://fortizfe.atlassian.net/browse/HANGMAN-5) · Epic: [HANGMAN-1](https://fortizfe.atlassian.net/browse/HANGMAN-1)

## Contexto y valor
Los sonidos cortos y alegres refuerzan el feedback para los niños (sobre todo
para los que aún leen poco). El botón de silencio evita molestar en clase o en
casa. Éxito: cada acción clave suena, y un solo botón lo silencia todo.

## Historias
- **HU-04.1** Como niño quiero oír un sonido al acertar, fallar, ganar y perder para saber qué ha pasado. — P2, web
- **HU-04.2** Como niño o familia quiero silenciar el juego con un botón para jugar sin sonido. — P2, web

## Criterios de aceptación

### HU-04.1 Sonidos
- **Given** una partida (1 o 2 jugadores) con sonido activado **When** se acierta una letra **Then** suena el efecto de acierto; **When** se falla **Then** suena el de fallo.
- **Given** una palabra que termina **When** se adivina **Then** suena el efecto de victoria; **When** se agotan los fallos **Then** suena el de derrota (amable, no asusta).
- **Given** dos jugadores **When** alguien llega a la meta **Then** suena el efecto de celebración.
- **Given** el navegador bloquea el audio hasta la primera interacción **When** se pulsa la primera tecla **Then** el sonido funciona desde ese momento, sin errores visibles.
- **Given** un audio no se puede cargar o reproducir **When** debería sonar **Then** el juego sigue sin sonido y sin mensajes de error para el niño.
- **Given** se pulsan letras muy rápido **When** suenan los efectos **Then** no se acumulan ni se cortan de forma molesta (cada efecto dura menos de 1 s).

### HU-04.2 Silencio
- **Given** cualquier pantalla **When** se muestra **Then** hay un botón de sonido/silencio siempre visible, de al menos 48×48 px.
- **Given** sonido activado **When** se pulsa el botón **Then** se silencian todos los efectos y el icono cambia a silenciado; al volver a pulsarlo se reactivan.
- **Given** un lector de pantalla **When** se enfoca el botón **Then** anuncia «Sonido activado» o «Sonido desactivado» y su acción.
- **Given** un usuario de teclado **When** llega al botón con Tab **Then** lo activa con Enter/Espacio.
- **Given** se recarga la página **When** vuelve a cargar **Then** el sonido está activado (no hay persistencia).
- **Given** ventana compacta o expandida **When** se muestra el botón **Then** está en la barra superior, sin tapar el tablero ni el marcador.

## Dependencias
Bloqueada por: HU-02 (eventos de acierto/fallo/fin) · Bloquea a: —
Si HU-03 ya está hecha, el efecto de celebración del ganador entra aquí; si no, HU-03 lo añade al llegar.

## Decisiones confirmadas
- Efectos de sonido con botón de silencio — usuario (2026-12-18)
- Sin persistencia (el sonido arranca activado) — usuario (2026-12-18)
- Sonido activado por defecto, botón siempre visible en la barra superior — usuario (2026-12-18, propuesta confirmada)

## Buenas prácticas exigidas
- Tests: Test-First; unit del servicio de sonido con un doble (qué evento suena y que el silencio lo bloquea); widget test del botón de silencio.
- Diseño: un servicio de audio detrás de una interfaz; la lógica del juego no conoce el audio.
- Accesibilidad: WCAG 2.1 AA; el sonido nunca es la única señal (todo tiene su equivalente visual y su anuncio).
- Seguridad: audios con licencia libre compatible con un repo público (CC0 o similar), con la licencia anotada en el repo.
- Errores y observabilidad: un fallo de audio se ignora en silencio (solo log de depuración).
- Documentación: README con el origen y la licencia de los sonidos.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados (la reproducción real se verifica a mano en Chrome y Safari)
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y en CI
- [ ] Licencias de los audios documentadas
- [ ] Desplegado en producción

## Fuera de alcance
- Música de fondo — si se pide.
- Control de volumen — el del dispositivo basta.
- Recordar el silencio entre visitas — si se añade persistencia.

## Handoff
`architect` decide: paquete de audio (compatible con web, Android e iOS), origen
y formato de los efectos, y dónde vive el estado de silencio.
