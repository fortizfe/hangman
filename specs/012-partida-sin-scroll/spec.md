# 012 · Partida sin scroll en móviles bajos — spec

HU: [`.hu/004-sin-scroll-en-moviles/HU-01-partida-sin-scroll.md`](../../.hu/004-sin-scroll-en-moviles/HU-01-partida-sin-scroll.md) · Jira: [HANGMAN-17](https://fortizfe.atlassian.net/browse/HANGMAN-17)

## Qué cambia para el usuario
- **Vertical, desde 360×540**: la partida de 1J (fácil, medio con y sin
  pista, difícil, fin de palabra) y la de 2J (adivinar, fin de ronda) caben
  sin scroll.
  - Teclado: en 360-375 px de ancho hay 7 teclas por fila (4 filas), en lugar
    de 6 (5 filas).
  - Dibujo: puede bajar hasta 112 px de alto (hoy, 190) cuando no hay sitio.
  - Huecos: en pantallas de menos de 740 px de alto útil se aprietan de 8 a
    4 px.
  - Marcador 2J: en esas mismas pantallas va en una fila
    (`[Ana 1 🔍]  A 3 puntos  [Leo 0]`).
- **Horizontal, desde 640×320**: la partida cabe sin scroll.
  - En horizontal bajo (< 500 px de alto), los fallos restantes suben al
    centro de la barra superior.
  - Las teclas miden 48 px.
  - La columna del teclado se ensancha lo justo para que quepan 9 teclas por
    fila (3 filas).
- **Móviles altos (iPhone 16 393×852 o más), tablets y escritorio**: se ve
  igual que hoy.
- **Fuera del rango** (320×568, 568×320, 800×290) **o con el texto ampliado**:
  sin desbordamiento; si no cabe, hace scroll, como hoy.

## Medición que respalda el diseño
Prueba desechable del 2026-12-20, con estos cambios aplicados en local y
revertidos después: todas las pantallas de partida, en 15 viewports en
vertical (de 360×540 a 440×956) y 7 en horizontal (de 640×320 a 852×393),
quedan con `maxScrollExtent` 0 y sin excepciones.
- A 360×540, el dibujo queda en 145 px en 1J medio con la pista y en 133 px
  en 2J. Para la medición se usó un marcador de 56 px en lugar del real.
- Sin el marcador en una fila, el dibujo de 2J bajaría a unos 70 px. Por eso
  hace falta.
- Sin los fallos en la barra, a 640×320 sobran 26 px. Por eso van en la barra
  en horizontal bajo.
- En vertical no hacen falta.

## Fuera de alcance
- Las demás pantallas (configuración 2J, inicio en horizontal, turno, fin de
  partida 2J, diálogo de salir): HU-02.
- Fallos en la barra en vertical: no hace falta (medido). Entraría si una
  pantalla nueva de partida no cupiera.
- Teclas más planas (cara de 42 px y sombra dentro de los 48 px): solo
  serviría para 568×320, que queda fuera del rango.
- Cambiar de layout según la orientación (`width > height`) en lugar del
  ancho: con el mínimo de 640×320, el corte en 600 px de ancho basta.
