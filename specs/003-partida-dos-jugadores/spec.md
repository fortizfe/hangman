# Spec 003 — Partida de dos jugadores

HU: [HU-03](../../.hu/001-ahorcado-kawaii/HU-03-partida-dos-jugadores.md) · Jira: [HANGMAN-4](https://fortizfe.atlassian.net/browse/HANGMAN-4)

## Historias
- **HU-03.1 Preparación**: nombres opcionales (máx. 12, recortados; vacíos → «Jugador 1/2») y meta 3/5/7 (5 preseleccionada); «Empezar» y «Volver».
- **HU-03.2 Escribir y pasar**: quien escribe teclea la palabra en un campo oculto con botón ver/ocultar; «Listo» o Enter valida; pantalla «Pasa el dispositivo a <rival>» con «Estoy listo/a».
- **HU-03.3 Marcador y turnos**: tablero de HU-02 (10 fallos, sin pista) con marcador; punto a quien adivina si acierta y a quien escribió si no; roles cambian tras cada palabra; pantalla de ganador con «Revancha» y «Menú»; «Salir» pide confirmación.

Los criterios Given/When/Then son los de la HU; este diseño no los cambia.

## Decisiones de diseño (por defecto, sin cambiar el alcance)
- **Idioma de la palabra**: el de la interfaz cuando se escribe. La validación y el teclado de quien adivina usan ese mismo alfabeto, así que una Ñ solo se admite al escribir en español. Si se cambia el idioma a mitad de ronda, la palabra en curso conserva su teclado y la siguiente usa el idioma nuevo.
- **Recarga**: la partida vive solo en memoria. Si se recarga en `/two-players/play` no hay datos de partida, así que se redirige a la portada (criterio de la HU). Si se recarga en la preparación, se vuelve a la preparación vacía.
- **Errores de la palabra**, por orden de comprobación: vacía · caracteres no válidos (espacios, números, símbolos o letras que no están en el teclado del idioma) · menos de 3 letras · más de 12. Se muestra un solo mensaje concreto, en el `errorText` del campo, y también se anuncia.
- **Resultado de ronda**: «¡Leo lo ha adivinado! Punto para Leo» o «¡Leo no lo ha adivinado! Punto para Ana», con la palabra y el marcador. El anuncio para el lector de pantalla junta el resultado y el marcador: «Punto para Leo. Ana 1, Leo 2».
- **Ganador**: «¡Ana gana!» con el marcador final, el muñeco sonriente y confeti pastel que cae una sola vez (1,5 s). Con movimiento reducido, el confeti aparece quieto.
- **Salir**: un diálogo adaptativo «¿Salir de la partida? Se perderá el marcador» con «Seguir jugando» (con el foco) y «Salir». Está disponible en todas las fases de la partida. Desde la preparación, «Volver» no pide confirmación porque no hay nada que perder.
- La pantalla «Próximamente» desaparece, porque ya no queda ningún modo pendiente.

## Fuera de alcance
- Lo que ya excluye la HU (pista, más jugadores, filtro de palabrotas, elegir dificultad).
- Botón «Atrás» del navegador durante la partida con confirmación: para eso haría falta `PopScope` en web; se añadiría si los niños pierden partidas por error.
- Persistir el marcador: el usuario decidió que no se guarda nada.
