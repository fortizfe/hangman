# 010 · Pista a petición en el modo medio — spec

HU: [HU-02](../../.hu/003-modos-de-dificultad/HU-02-pista-a-peticion.md) · Jira: HANGMAN-14

## Historia
- **HU-02.1** En medio, pedir la pista cuando me atasco, a cambio de un fallo.

## Alcance
- **Regla de pista por modo**: fácil enseña la categoría desde el principio,
  medio la da a petición y difícil no da pista. La pantalla «Elige la
  dificultad» sigue diciendo «con pista / pista por 1 fallo / sin pista».
- **Pedir la pista** (medio): un botón-ficha de 48 px en la barra superior,
  en el hueco de la ficha de la pista, con una bombilla y el texto «Pista (−1
  fallo)» / «Hint (−1 miss)», en girasol (el color de medio). Al pulsarlo
  (toque, clic, Enter o Espacio):
  - cuenta como un fallo: el contador baja, el dibujo avanza y suena el fallo;
  - el botón se convierte en la ficha «Pista: {categoría}»;
  - se anuncia «Pista: {categoría}. Te quedan N fallos» (textos existentes).
- **Una vez por palabra**. Con la palabra terminada no hay botón, y la
  siguiente palabra empieza sin pista.
- **Con 1 fallo restante** el botón sigue en su sitio, pero desactivado: no
  se hunde, va en gris (`muted`) y su texto pasa a «Te queda solo 1 fallo» /
  «Only 1 miss left». El lector lo lee como botón desactivado con ese texto.
- **Foco**: tras pedirla con el teclado, el foco vuelve al teclado del juego
  y se puede seguir escribiendo letras.
- **Movimiento**: la ficha aparece sin animación, así que no hay nada que
  reducir.
- **Layouts**: la partida en medio cabe sin scroll en 393×852 y 852×393, con el
  botón y con la ficha más larga («Pista: Frutas y verduras»). Con texto al
  200 %, la barra salta de línea como hoy.

## Fuera de alcance
- Otras pistas (destapar una letra): si la categoría se queda corta.
- Pista en dos jugadores.
- Un sonido propio para la pista.

## Decisiones confirmadas
- Barra superior, en el hueco de la ficha — usuario (2026-12-19).
- Con 1 fallo, el botón desactivado cambia su texto a «Te queda solo 1 fallo» — usuario (2026-12-19).
- Gasta 1 fallo, una vez por palabra, y suena como un fallo — HU-02.
- Botón de 48 px (no `BlockButton`, de 64 px, que agrandaría la barra) — diseño.
