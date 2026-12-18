# Partida de un jugador — HU-02
Plan: [README](README.md) · Jira: [HANGMAN-3](https://fortizfe.atlassian.net/browse/HANGMAN-3) · Epic: [HANGMAN-1](https://fortizfe.atlassian.net/browse/HANGMAN-1)

## Contexto y valor
El modo principal: el niño juega solo contra palabras aleatorias de su idioma,
con una dificultad a su medida. Éxito: un niño puede elegir dificultad,
terminar una partida (ganando o perdiendo) y empezar otra sin ayuda.

## Historias
- **HU-02.1** Como niño quiero elegir fácil, medio o difícil para que el reto sea a mi medida. — P1, web
- **HU-02.2** Como niño quiero adivinar una palabra aleatoria letra a letra, viendo cómo se dibuja el ahorcado con mis fallos, para divertirme aprendiendo palabras. — P1, web
- **HU-02.3** Como niño quiero saber si he ganado o perdido y jugar otra palabra para seguir jugando. — P1, web

## Reglas
| Dificultad | Longitud | Fallos permitidos | Pista (categoría) |
|------------|----------|-------------------|-------------------|
| Fácil | 3-5 letras | 12 | sí |
| Medio | 6-8 letras | 10 | sí |
| Difícil | 9+ letras | 8 | no |

- Las palabras salen de listas propias aptas para niños (assets JSON), por idioma y categoría (p.ej. animales, frutas, colores…).
- Las tildes no cuentan: pulsar A revela a, á, à, ä. La Ñ es una letra distinta con su propia tecla en español; en inglés no hay tecla Ñ.
- Cada letra solo se puede probar una vez por palabra.
- El dibujo del ahorcado tiene 12 fases. En fácil avanza una fase por fallo; en medio y difícil cada fallo avanza las fases necesarias para que el último fallo permitido complete el dibujo.

## Criterios de aceptación

### HU-02.1 Dificultad
- **Given** la portada **When** se pulsa «1 jugador» **Then** aparece la elección de dificultad con «Fácil», «Medio» y «Difícil», cada una con una descripción corta (letras y fallos).
- **Given** la elección de dificultad **When** se elige una **Then** empieza una partida con una palabra aleatoria del idioma actual que cumple la longitud de esa dificultad.
- **Given** la elección de dificultad **When** se pulsa «Volver» **Then** se regresa a la portada.

### HU-02.2 Partida
- **Given** una partida nueva **When** se muestra **Then** se ve un hueco por letra, el teclado del idioma, el ahorcado sin dibujar, los fallos restantes y, en fácil y medio, la categoría como pista.
- **Given** una partida **When** se pulsa una letra que está en la palabra **Then** se revelan todas sus apariciones (con o sin tilde) y la tecla queda marcada como acierto y desactivada.
- **Given** una partida **When** se pulsa una letra que no está **Then** avanza el dibujo del ahorcado, bajan los fallos restantes y la tecla queda marcada como fallo y desactivada.
- **Given** una partida en web **When** se pulsa una letra en el teclado físico **Then** tiene el mismo efecto que la tecla en pantalla; las letras ya usadas o no válidas se ignoran.
- **Given** idioma español **When** se muestra el teclado **Then** incluye la Ñ; **Given** idioma inglés **Then** no la incluye.
- **Given** una partida empezada **When** se cambia el idioma **Then** la interfaz cambia, pero la palabra en curso se mantiene hasta que termine.
- **Given** dos partidas seguidas **When** se pide otra palabra **Then** no se repite una palabra ya salida en esta sesión hasta agotar las de esa dificultad e idioma.
- **Given** las listas de palabras no se pueden cargar **When** se intenta empezar **Then** se muestra un mensaje amable con un botón «Reintentar» accesible por teclado.
- **Given** un lector de pantalla **When** se prueba una letra **Then** anuncia el resultado («Bien, la A está 2 veces» / «La Z no está, quedan 5 fallos»); la palabra se anuncia como huecos y letras reveladas; cada tecla anuncia su letra y estado.
- **Given** «reducir movimiento» activo **When** se dibuja una fase o se revela una letra **Then** el cambio aparece sin animación.
- **Given** una ventana compacta **When** se juega **Then** dibujo, palabra y teclado caben sin scroll horizontal y cada tecla mide al menos 48×48 px (las filas del teclado se reparten si hace falta).
- **Given** una ventana expandida **When** se juega **Then** dibujo y zona de juego se reparten en dos columnas.

### HU-02.3 Fin de partida
- **Given** se revelan todas las letras **When** termina la partida **Then** aparece la pantalla de victoria (ahorcado kawaii feliz) con la palabra y los botones «Otra palabra» y «Menú».
- **Given** se agotan los fallos **When** termina la partida **Then** aparece la pantalla de derrota (amable, sin imágenes que asusten) que muestra la palabra completa y los botones «Otra palabra» y «Menú».
- **Given** el fin de partida **When** se pulsa «Otra palabra» **Then** empieza otra partida con la misma dificultad; **When** se pulsa «Menú» **Then** se vuelve a la portada.
- **Given** un lector de pantalla **When** termina la partida **Then** anuncia el resultado y la palabra, y el foco va al botón «Otra palabra».
- **Given** una partida en curso **When** se pulsa «Salir» **Then** se vuelve a la elección de dificultad sin confirmación (no hay nada que perder).

## Dependencias
Bloqueada por: HU-01 (portada, tema, idioma, despliegue) · Bloquea a: HU-03 (reutiliza tablero y motor), HU-04 (eventos para sonar)

## Decisiones confirmadas
- Listas propias aptas para niños, JSON en assets, por categoría, ES y EN — usuario (2026-12-18)
- Tabla de dificultad (longitud, fallos, pista) — usuario (2026-12-18); fallos cambiados a 12/10/8 y dibujo de 12 fases — usuario (2026-12-18, revisión del plan)
- Ahorcado clásico kawaii — usuario (2026-12-18)
- Tildes libres, Ñ propia en español — usuario (2026-12-18)
- Sin persistencia — usuario (2026-12-18)
- Sin repetir palabras dentro de la sesión, mantener la palabra en curso al cambiar de idioma, «Salir» sin confirmación — usuario (2026-12-18, propuesta confirmada)

## Buenas prácticas exigidas
- Tests: Test-First; unit del motor (aciertos, fallos, tildes, Ñ, victoria/derrota, letras repetidas), del selector de palabras (longitud por dificultad, no repetir) y de la validación de las listas (todas las palabras cumplen su dificultad y contienen solo letras); widget tests de tablero, teclado y fin de partida; un `integration_test` del camino feliz.
- Diseño: `flutter-architecture`, `flutter-design`; el motor del juego no depende de Flutter (Dart puro) para reutilizarlo en HU-03.
- Accesibilidad: WCAG 2.1 AA (criterios arriba).
- Seguridad: las listas se revisan para que sean aptas para niños; sin datos personales.
- Errores y observabilidad: error de carga de palabras → mensaje con reintento; nada se envía fuera.
- Documentación: README con cómo añadir o editar palabras.

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y en CI
- [ ] Listas ES y EN con suficientes palabras por dificultad para no repetir en una sesión normal (mínimo en `specs/`)
- [ ] Desplegado en producción y probado en móvil y escritorio

## Fuera de alcance
- Elegir la categoría — si los niños lo piden.
- Récords y rachas — si hay persistencia.
- Sonido — HU-04.
- Adivinar la palabra completa de una vez — si se pide.

## Handoff
`architect` decide: modelo del motor (estado de la partida, normalización de
tildes), formato de los JSON de palabras y su tamaño, CustomPainter del
ahorcado por fases según los fallos, distribución del teclado por idioma, y el
manejo de teclado físico en web.
