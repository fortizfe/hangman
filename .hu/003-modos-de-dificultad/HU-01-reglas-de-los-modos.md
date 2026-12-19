# Modos con reglas que sí cambian la dificultad — HU-01
Plan: [README](README.md) · Jira: [HANGMAN-13](https://fortizfe.atlassian.net/browse/HANGMAN-13) · Epic: [HANGMAN-12](https://fortizfe.atlassian.net/browse/HANGMAN-12)

## Contexto y valor
Hoy cada modo elige las palabras por su longitud, y el modo difícil reparte
justo las más fáciles de adivinar (ver el análisis en el README). Esta HU hace
que los modos se distingan por lo que de verdad cuesta: **qué letras tiene la
palabra**, **cuántos fallos se permiten** y **si hay pista**. Además, el juego
deja de usar palabras de menos de 4 letras.
Éxito: con el banco actual, en ES y en EN, la media de fallos simulados de
fácil < medio < difícil, y ningún modo se queda sin palabras.

## Historias
- **HU-01.1** Como niño que juega solo quiero que fácil tenga palabras con letras comunes y difícil palabras con letras raras para que el modo que elijo se note. — P1, web
- **HU-01.2** Como niño quiero saber, antes de elegir, cuántos fallos tengo y si hay pista en cada modo. — P1, web
- **HU-01.3** Como pareja de jugadores queremos que la palabra secreta tenga 4 letras o más, como en un jugador. — P1, web

## Criterios de aceptación

### HU-01.1 Palabras por dificultad real
- **Given** una palabra **When** se puntúa **Then** su puntuación es el número de fallos de un adivinador que prueba las letras en el orden de frecuencia de su idioma (ES con «ñ»), sin distinguir acentos ni diéresis (como `normalizeLetter`).
- **Given** las palabras de un idioma con 4 letras o más **When** se reparten por modo **Then** se ordenan por puntuación y se parten en tres tercios: el de menos fallos es fácil, el del medio es medio y el de más es difícil; cada palabra está en un solo modo.
- **Given** el banco actual en ES y en EN **When** se calcula la media de puntuación de cada modo **Then** fácil < medio < difícil, y cada modo tiene al menos 40 palabras.
- **Given** una palabra de 3 letras o menos en el JSON **When** se reparten las palabras **Then** no sale en ningún modo.
- **Given** un modo **When** se piden palabras seguidas **Then** no se repite ninguna hasta que hayan salido todas las de ese modo e idioma en esta visita (como hoy).
- **Given** un modo sin palabras (JSON vacío o mal formado) **When** empieza la partida **Then** sale la pantalla de error con «Reintentar» (como hoy).
- **Given** los fallos de cada modo **When** empieza una palabra **Then** fácil permite 12, medio 9 y difícil 6, y el dibujo reparte sus 12 fases entre esos fallos (en difícil, 2 fases por fallo).
- **Given** fácil o medio **When** empieza una palabra **Then** se muestra la categoría como hoy (medio cambia a pista a petición en HU-02). **Given** difícil **Then** no se muestra.

### HU-01.2 Pantalla «Elige la dificultad»
- **Given** la pantalla **When** se muestra **Then** debajo de cada modo pone, en ES: «12 fallos · con pista», «9 fallos · pista por 1 fallo» y «6 fallos · sin pista»; en EN: «12 misses · with hint», «9 misses · hint costs 1 miss» y «6 misses · no hint». Ya no se habla de letras.
- **Given** un lector de pantalla **When** se enfoca un modo **Then** lee su nombre y su texto.
- **Given** 393×852, 852×393 y expandido, en claro y oscuro **When** se muestra **Then** cabe como hoy (en horizontal, los tres bloques uno al lado de otro, sin scroll) y pasa `meetsGuideline`.
- **Given** texto al 200 % **When** se muestra **Then** el texto no se corta (se permite scroll).

### HU-01.3 Dos jugadores: mínimo 4 letras
- **Given** escribir la palabra secreta **When** tiene 3 letras o menos **Then** sale el error en línea «Tiene que tener al menos 4 letras.» / «It needs at least 4 letters.» y no se puede continuar.
- **Given** una palabra de 4 a 12 letras válidas **When** se confirma **Then** se acepta (como hoy).

## Dependencias
Bloqueada por: — · Bloquea a: HU-02 (reglas de la pista en medio), HU-03 (equilibrio del banco por modos)

## Decisiones confirmadas
- Puntuación por letras con simulación por frecuencia, calculada en el dominio y no guardada en el JSON — usuario (2026-12-19)
- Reparto en tercios por idioma — propuesta del análisis, confirmada con el desglose — usuario (2026-12-19)
- Fallos 12 / 9 / 6 — usuario (2026-12-19)
- Mínimo 4 letras en un jugador y en dos jugadores — usuario (2026-12-19)
- Textos de los modos «N fallos · …» — usuario (2026-12-19)
- El dibujo sigue con 12 fases, repartidas por `BlockHangmanPainter.stageFor` — `lib/ui/core/widgets/block_hangman_painter.dart`
- Sin repetir palabras en una visita — `lib/data/repositories/word_repository.dart`

## Buenas prácticas exigidas
- Tests: Test-First. Unit de la puntuación (casos conocidos: «kiwi» puntúa más que «dinosaurio»; los acentos no cuentan), del reparto en tercios y de los fallos por modo; test del repositorio con un banco falso; test con los JSON reales de la señal de éxito (fácil < medio < difícil y al menos 40 por modo); widget de `DifficultyScreen` en 393×852, 852×393 y expandido, en claro y oscuro, con `meetsGuideline`; test de `validateSecretWord` con 3 y 4 letras.
- Diseño: `flutter-architecture`, una clase por fichero, YAGNI: sin pesos configurables ni dificultad en el JSON. `Difficulty` deja de tener `minLetters`/`maxLetters`.
- Accesibilidad: WCAG 2.1 AA, como en el plan.
- Seguridad: palabras aptas para niños; sin datos personales.
- Errores y observabilidad: la pantalla de error existente si un modo no tiene palabras.
- Documentación: `CLAUDE.md` (perfil: qué define cada modo).

## Definition of Done
- [ ] Todos los criterios Given/When/Then pasan con tests automatizados
- [ ] Buenas prácticas exigidas cumplidas y revisadas
- [ ] format, analyze y test en verde en local y CI
- [ ] Probado jugando en los tres modos, en ES y en EN

## Fuera de alcance
- Botón de pista en medio: HU-02.
- Más palabras: HU-03 (hasta entonces, unas 45 por modo e idioma).
- Borrar del JSON las palabras de menos de 4 letras: HU-03, que reescribe el banco.
- Enseñar la «dificultad» de la palabra en la partida: no aporta al niño.

## Handoff
`architect` decide: el orden exacto de letras por frecuencia en ES y en EN, y
de dónde sale; dónde vive la puntuación (función del dominio o clase) y cómo
recibe el reparto el `WordRepository`; cómo se desempatan las palabras en el
límite entre dos tercios; y si el reparto se calcula una vez por idioma al
cargar.
