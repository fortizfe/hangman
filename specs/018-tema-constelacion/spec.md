# 018 · Tema Constelación — spec

HU: [`.hu/005-temas/HU-05-tema-constelacion.md`](../../.hu/005-temas/HU-05-tema-constelacion.md) · Jira: [HANGMAN-24](https://fortizfe.atlassian.net/browse/HANGMAN-24)

## Estado actual (verificado en el código)
- `AppThemeStyle.all = [blocks, paper, glass]`; el panel pinta cualquier estilo de la lista.
- `HangmanDrawing` elige descripción y pintor con dos ternarios anidados, y todos
  los dibujos se animan igual: la pieza cae con rebote, o se funde con movimiento reducido.
- `ScreenScaffold` pinta el cielo de Cristal si el tema lleva `GlassDrawingPalette`.
- `AppShape.glass` ya da contorno fino, píldoras y pulsación que encoge.
- Con un cuarto estilo de prueba, el panel pide scroll: 55 px a 360×540 y 27 px a 640×320.

## Qué cambia para el usuario
- **Constelación** («Constellation») es la cuarta opción del panel, con su tecla de muestra.
- Fondo de noche en oscuro y amanecer lila en claro, con 28 estrellas fijas.
- Teclas de radio 12 con contorno de 1,5 px, sin sombra; botones píldora; Lexend.
- Al pulsar, la pieza se encoge al 95 %; con movimiento reducido se atenúa.
- Dibujo de estrellas unidas por líneas finas. Cada fallo enciende la fase en su sitio.
- El panel «Tema» aprieta márgenes en ventanas bajas. Los demás temas, sin cambios.

## Fuera de alcance
El de la HU: estrellas animadas, luna, persistencia y colores de `web/`.
