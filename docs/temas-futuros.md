# Temas futuros — propuestas de rediseño no elegidas

En diciembre de 2026 se exploraron cuatro rediseños completos para iPhone 16
(portada, partida jugable, fin de partida y las 12 fases del dibujo, en claro y
oscuro). Se eligió **D · Bloques** para desarrollar (plan
`.hu/002-rediseno-bloques/`) y después **B · Papel**, **A · Cristal** y
**C · Constelación**, ya seleccionables (plan `.hu/005-temas/`, diseños en
`specs/015-tema-papel/`, `specs/017-tema-cristal/` y
`specs/018-tema-constelacion/`).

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

## A · Cristal — implementado

Ya es un tema de la app (HANGMAN-23), sin el desenfoque de la maqueta. Lo que
sigue es la propuesta original; la paleta final está en
`specs/017-tema-cristal/plan.md`.

Inspirada en el iOS actual: cielo con nubes, superficies de cristal translúcido
(blur σ≈20) y botones píldora. Es la más sobria y nativa.

- **Tipografía**: Nunito (900 en el título, 700 en botones y teclas).
- **Dibujo**: trazo continuo redondeado de grosor uniforme (7 px en un lienzo de
  200×240). Cuerda coral, cabeza redonda blanca con mejillas y cuerpo en cápsula
  azul.
- **Forma**: teclas con radio 14 sobre blanco translúcido, botones píldora
  (radio 30), huecos de la palabra subrayados con 4 px de azul.
- **Contra**: es la menos infantil, y el blur cuesta más de renderizar en
  Flutter web.

| Rol | Claro | Oscuro |
|---|---|---|
| Fondo | `#E6F0FF` | `#0B1424` |
| Superficie cristal | `rgba(255,255,255,.62)` | `rgba(40,56,84,.55)` |
| Tinta / secundaria | `#10233F` / `#475A75` | `#EEF4FF` / `#A9B8CE` |
| Acento (botón principal) | `#0A62E8` sobre blanco | `#7DB2FF` sobre `#06101F` |
| Acento 2 (fallos, letras reveladas) | `#F0604F` | `#FF8F82` |
| Tecla acertada | `#CFF2DD` / texto `#0B5530` | `#174A31` / texto `#A6F2C9` |
| Dibujo: trazo · cuerda · cuerpo | `#10233F` · `#F0604F` · `#0A62E8` | `#EEF4FF` · `#FF8F82` · `#7DB2FF` |

## B · Papel — implementado

Ya es un tema de la app (HANGMAN-19). Lo que sigue es la propuesta original; la
paleta final, con los colores derivados, está en `specs/015-tema-papel/plan.md`.

Cuento de papel recortado: capas de cartulina con sombra corta (desplazada
3,4 px), colinas al fondo y teclas que se hunden al pulsarlas. Es cálida y
artesanal, como un libro infantil.

- **Tipografía**: Baloo 2 (800 en el título).
- **Dibujo**: tiras de papel verde azulado ligeramente giradas sobre un montículo
  de hierba, cuerda mostaza. El personaje es un niño con pelo castaño, bufanda
  mostaza, cuerpo teja y piernas azul tinta, todo con sombra de papel.
- **Forma**: teclas blancas de radio 12 con sombra sólida de 3 px, botones de
  radio 20 con sombra de 5 px, huecos de la palabra como fichas blancas.
- **Contra**: es la que más detalle tiene, así que el pintor y las sombras llevan
  más trabajo.

| Rol | Claro | Oscuro |
|---|---|---|
| Fondo | `#E4F2EA` | `#17221F` |
| Superficie | `#FFFFFF` | `#23312D` |
| Tinta / secundaria | `#233130` / `#4C5F5C` | `#F1F7F4` / `#B5C6C1` |
| Acento (botón principal) | `#C8432E` sobre blanco | `#FF8A73` sobre `#2A0E07` |
| Tecla acertada | `#23786A` / texto blanco | `#5CC7AE` / texto `#0B2420` |
| Sombra de papel | `rgba(35,49,48,.16)` | `rgba(0,0,0,.4)` |
| Dibujo: madera · cuerpo · bufanda · cara | `#2F8F7A` · `#E8553E` · `#F4B63F` · `#FFD7B8` | `#5CC7AE` · `#FF8A73` · `#F4B63F` · `#FFD7B8` |

## C · Constelación — implementado

Ya es un tema de la app (HANGMAN-24), sin la luna de la maqueta. Lo que sigue
es la propuesta original; la paleta final está en
`specs/018-tema-constelacion/plan.md`.

Cielo nocturno tranquilo: cada fallo enciende una estrella nueva y la une con un
trazo fino, así que el ahorcado aparece como una constelación. En claro se
convierte en un amanecer lila. Es la más elegante y serena.

- **Tipografía**: Lexend (600 en el título; pensada para facilitar la lectura).
- **Dibujo**: líneas de 2,5 px que unen nodos-estrella (punto con halo dorado);
  la cuerda va en línea discontinua, la cabeza es un anillo con dos estrellas, y
  los ojos y la sonrisa son dorados.
- **Forma**: teclas de radio 12 con borde fino, botones píldora, huecos
  subrayados con 2 px. Un solo acento dorado y estrellas de fondo estáticas.
- **Contra**: luce más en oscuro y puede resultar seria para los más pequeños.

| Rol | Claro (amanecer) | Oscuro (noche) |
|---|---|---|
| Fondo | `#F1EEFF` | `#0E1033` |
| Superficie | `#FFFFFF` | `rgba(255,255,255,.07)` |
| Tinta / secundaria | `#1E1B4B` / `#4F4A80` | `#F3F1FF` / `#B9B6E0` |
| Acento (botón principal) | `#4B3FD1` sobre blanco | `#FFD66B` sobre `#241A00` |
| Tecla acertada | `#FFE9A8` / texto `#4A3600` | `#FFD66B` / texto `#241A00` |
| Dibujo: línea · estrella · halo | `#6C63D9` · `#C98A00` · `rgba(255,196,0,.28)` | `#B9B6FF` · `#FFE7A3` · `rgba(255,214,107,.3)` |
