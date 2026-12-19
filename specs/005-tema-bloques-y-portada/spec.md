# Spec 005 — Tema Bloques y portada lista para iPhone

HU: [HU-01](../../.hu/002-rediseno-bloques/HU-01-tema-bloques-y-portada.md) · Jira: [HANGMAN-8](https://fortizfe.atlassian.net/browse/HANGMAN-8) · Epic: [HANGMAN-7](https://fortizfe.atlassian.net/browse/HANGMAN-7)

## Historias
- **HU-01.1 Tema Bloques**: tokens claro y oscuro de la maqueta D, Fredoka, y botones-ficha con contorno grueso y sombra sólida que se hunden al pulsarlos. Al mergear, todas las pantallas toman los colores y los botones nuevos; su distribución cambia en HU-03 y HU-04.
- **HU-01.2 Portada**: cabe sin scroll en un iPhone 16 vertical (393×852) y en horizontal (852×393), con la versión ancha adaptada, respetando las safe areas.
- **HU-01.3 iPhone y pantalla de inicio**: `viewport-fit=cover`, safe areas en todas las pantallas, `theme-color`, manifest e icono nuevo (la cabeza del monstruito), sin zoom por doble toque.

Los criterios Given/When/Then son los de la HU.

## Decisiones de diseño
- **Contorno en oscuro**: lavanda grisáceo `#8C8CB8` (5,6:1 sobre el fondo), en lugar del casi negro de la maqueta (1,1:1). La sombra sólida sigue casi negra (`#05050F`). — usuario (2026-12-19)
- **Icono**: la cabeza lila con cuernos del monstruito, con contorno grueso, sobre fondo cobalto. — usuario (2026-12-19)
- **El lila nunca lleva texto pequeño**: la tinta sobre lila da 4,44:1. El lila solo pinta dibujo e icono; las fichas con texto usan acento, girasol, menta o superficie.
- **Texto sobre las piezas**: siempre tinta `#1B1B3A` (`onPiece`), en los dos temas, porque las piezas son vivas en ambos. Nunca blanco sobre tomate (3,1:1).
- **Foco de teclado**: anillo de 3 px separado 3 px del control, en `focusRing` (cobalto en claro, girasol en oscuro), solo con navegación por teclado. Así no se confunde con el contorno.
- **Pulsar**: al tocar (pointer-down) la ficha baja 6 px y tapa su sombra, sin esperar a soltar; vuelve al soltar o cancelar. Con reducir movimiento no se mueve: se atenúa al 70 %.
- **Selector de idioma**: se mantiene como está (`Español | English`, autónimos), con el estilo Bloques: elegido en acento con ✓ y contorno de 3 px.
- **Zoom**: se evita el zoom por doble toque con `touch-action: manipulation`, pero no se bloquea el zoom con dos dedos (`maximum-scale` / `user-scalable=no` irían contra la accesibilidad).
- **Barra de estado en la PWA**: `black-translucent`, así el fondo del tema llega por detrás de la isla y la app se encarga de apartar el contenido (safe areas).
- **Metadatos web**: la descripción de `index.html` y `manifest.json` deja de decir «kawaii» («Ahorcado para niños, en español e inglés»). No es texto de la interfaz, así que no choca con «mantener los textos».

## Fuera de alcance
Lo que ya excluye la HU. Además:
- **Splash de carga con el monstruo** en `index.html`: si la carga en iPhone se nota lenta.
- **Icono monocromo para Android 13+** (`monochrome`): cuando se publique en Android.
