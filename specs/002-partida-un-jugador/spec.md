# Spec 002 — Partida de un jugador
HU: [.hu/001-ahorcado-kawaii/HU-02-partida-un-jugador.md](../../.hu/001-ahorcado-kawaii/HU-02-partida-un-jugador.md) · Jira: [HANGMAN-3](https://fortizfe.atlassian.net/browse/HANGMAN-3)

## Historias (de la HU)
- HU-02.1 Elegir dificultad (fácil 3-5 letras / 12 fallos / pista; medio 6-8 / 10 / pista; difícil 9+ / 8 / sin pista).
- HU-02.2 Adivinar una palabra aleatoria letra a letra con teclado en pantalla y físico, tildes libres, Ñ propia en español, dibujo de 12 fases.
- HU-02.3 Victoria o derrota, «Otra palabra» y «Menú».

Los criterios Given/When/Then de la HU son el contrato.

## Alcance técnico
- Motor del juego en Dart puro (`lib/domain/`), reutilizable por HU-03.
- Listas de palabras en `assets/words/es.json` y `assets/words/en.json`, por categoría.
- Rutas `/one-player` (elegir dificultad) y `/one-player/:difficulty` (partida).
- Pantalla de partida con layout compacto y expandido; el fin de partida se muestra en la misma pantalla.

## Decisiones tomadas en el diseño (a confirmar con el plan)
- **Longitud máxima 12 letras** en las listas (también en difícil: 9-12), para que los huecos quepan en 390 px y por coherencia con el límite de 2 jugadores.
- **Al menos 20 palabras por dificultad e idioma**: con eso no se repite ninguna en una sesión normal (lo comprueba un test sobre los assets reales).
- **La dificultad sale de la longitud de la palabra**: el JSON no la guarda; añadir una palabra la clasifica sola.
- **Teclado en orden alfabético** (A-Z con la Ñ tras la N), en filas que se reparten solas: los niños pequeños buscan las letras por orden; el teclado físico sigue funcionando.
- **El idioma de la partida se fija al empezar**: cambiar el idioma cambia la interfaz; palabra, pista y teclado siguen en el idioma de la palabra hasta «Otra palabra».
- **Fin de partida en la misma pantalla**: el teclado se sustituye por el panel de resultado y el dibujo queda a la vista. Victoria: figura contenta. Derrota: dibujo completo con cara dormida (ojos cerrados), nada que asuste.
- **Fases del dibujo**: `fase = ceil(fallos × 12 / fallos permitidos)`. Fácil avanza 1 por fallo; en medio y difícil el último fallo completa el dibujo.

## Fuera de alcance
- Sonidos — HU-04.
- Elegir categoría, récords, adivinar la palabra completa — ver HU.
- Animaciones de revelado más allá de un fundido corto (se apagan con movimiento reducido).
- `integration_test` en CI — necesita un runner con simulador o navegador; se ejecuta en local en el simulador de iOS.
