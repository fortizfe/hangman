# Temas futuros — propuestas de rediseño no elegidas

En diciembre de 2026 se exploraron cuatro rediseños completos para iPhone 16
(portada, partida jugable, fin de partida y las 12 fases del dibujo, en claro y
oscuro). Se eligió **D · Bloques** para desarrollar (plan
`.hu/002-rediseno-bloques/`) y después **B · Papel**, **A · Cristal** y
**C · Constelación**, que llegaron a ser temas (plan `.hu/005-temas/`) y se
retiraron porque no convencía el resultado.

- Maquetas interactivas: [Ahorcado — 4 propuestas de rediseño](https://claude.ai/artifact/Ek6vz4PDnzmivSbiVgnC26)
- Las cuatro comparten estructura de pantallas, objetivos táctiles (teclas de
  50 px de alto en una rejilla de 7 columnas, botones de 60 px) y las 12 fases
  del dibujo en el mismo orden: base, poste, travesaño, refuerzo, cuerda,
  cabeza, cara, cuerpo, brazo izq., brazo der., pierna izq., pierna der. El
  personaje nunca se asusta: al perder se duerme.
- Si se convierten en temas, cada uno sería un juego de tokens (`ThemeExtension`
  en `lib/ui/core/theme/`) más su propio pintor del dibujo. Las tipografías
  irían incluidas en el bundle (el perfil del proyecto prohíbe Google Fonts en
  tiempo de ejecución).
