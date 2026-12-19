# Spec 004 — Efectos de sonido con botón de silencio

HU: [HU-04](../../.hu/001-ahorcado-kawaii/HU-04-efectos-de-sonido.md) · Jira: [HANGMAN-5](https://fortizfe.atlassian.net/browse/HANGMAN-5)

## Historias
- **HU-04.1 Sonidos**: acierto, fallo, palabra adivinada, palabra perdida (amable) y celebración del ganador en 2 jugadores; en los dos modos, con el teclado en pantalla y con el físico.
- **HU-04.2 Silencio**: un botón de sonido/silencio siempre visible en la barra superior de todas las pantallas. Arranca activado y no se recuerda entre visitas.

Los criterios Given/When/Then son los de la HU.

## Decisiones de diseño (por defecto)
- **Origen de los sonidos**: los generamos nosotros con un script del repo (`tool/generate_sounds.dart`, Dart sin dependencias) como WAV cortos (mono, 22 050 Hz, < 1 s, unos 15-40 KB cada uno). Al ser obra propia, se publican como CC0 (licencia anotada en `assets/sounds/LICENSE.md` y en el README). Así no se descarga nada de terceros y el resultado es reproducible.
- **Formato WAV**: lo reproducen Chrome, Safari, Firefox, Android e iOS sin códecs. MP3/OGG ocuparían menos, pero hace falta un codificador externo y Safari no admite OGG.
- **Carácter de los sonidos**: tonos suaves con envolvente (sin clics). Acierto: dos notas que suben. Fallo: un «boop» grave y corto. Palabra adivinada: arpegio que sube. Palabra perdida: dos notas que bajan despacio, sin disonancias. Celebración: arpegio más largo con brillo (dura menos de 1 s, como todos).
- **Fin de partida en 2 jugadores**: la celebración sustituye al sonido de fin de palabra de esa última ronda, para que no se solapen.
- **Repeticiones rápidas**: cada efecto tiene su propio reproductor y vuelve a empezar si se repite, así que no se acumulan copias. Efectos distintos pueden solaparse un instante.
- **Botón**: icono de altavoz o altavoz tachado, de 48×48, con tooltip y etiqueta para lector de pantalla «Sonido activado» o «Sonido desactivado», y la pista de la acción («Silenciar» o «Activar sonido»). Va en la barra superior a la derecha; en la portada, junto al selector de idioma.
- **iOS/Android** (para cuando se compilen): categoría de audio «ambient», que respeta el interruptor de silencio del iPhone y no corta la música de otras apps.

## Fuera de alcance
Lo que ya excluye la HU (música, volumen, recordar el silencio). Sonidos al pulsar botones de menú: solo suenan los eventos del juego; se añadirían si se pide.
