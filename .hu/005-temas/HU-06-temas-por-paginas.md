# Elegir tema en una cuadrícula por páginas — HU-06
Plan: [README](README.md) · Jira: [HANGMAN-25](https://fortizfe.atlassian.net/browse/HANGMAN-25) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Contexto y valor
El panel «Tema» muestra los cuatro temas a la vez y ya se compactó para que
cupieran sin scroll (HU-05). Con más temas no cabrían. Esta HU los reparte en
páginas de cuatro. Con los cuatro temas actuales el panel se ve igual que hoy:
las flechas aparecen con el quinto.
Éxito: con una lista de prueba de 12 temas, el panel cabe sin scroll en toda la
matriz de dispositivos y se llega a todos los temas.

## Historias
- **HU-06.1** Como niño o niña que juega quiero ver los temas en una cuadrícula por páginas para encontrar y elegir el que más me gusta aunque haya muchos. — P2, web (y android/ios sin build en CI)

## Criterios de aceptación
- **Given** más de cuatro temas (hasta 12) **When** abro el panel «Tema» **Then** veo la página del tema activo, con ese tema marcado, cada tema con su nombre y su tecla de muestra, y la posición («1 de 3» / «1 of 3»), sin scroll en los dispositivos soportados.
- **Given** el panel con varias páginas **When** pulso la flecha anterior o siguiente **Then** cambia la página sin cambiar el tema elegido; en la primera y en la última, la flecha que no lleva a ningún sitio está desactivada.
- **Given** cuatro temas o menos **When** abro el panel **Then** no se muestran ni las flechas ni la posición, y el panel se ve como hoy.
- **Given** el panel con varias páginas **When** lo uso con teclado **Then** llego a todos los temas, los de las páginas ocultas no reciben el foco y, al llegar a un extremo con la flecha, el foco pasa a la otra flecha.
- **Given** el panel con varias páginas **When** lo uso con lector de pantalla **Then** las flechas y la posición se anuncian con su nombre en el idioma activo, y la posición se anuncia al cambiar de página.
- **Given** el panel con varias páginas **When** cambio de página **Then** el panel no cambia de tamaño ni las flechas se mueven.
- **Given** el texto al 200 % o un viewport por debajo del rango **When** abro el panel **Then** nada se desborda; si hace falta, hay scroll.

## Dependencias
Bloqueada por: — (HU-01 a HU-05 ya mergeadas) · Bloquea a: el quinto tema

## Decisiones confirmadas
- Cuadrícula por páginas con flechas; hasta 12 temas; muestra = la tecla actual — usuario (2026-12-22)
- Cuatro temas por página en todos los dispositivos — usuario (2026-12-22)
- Se abre por la página del tema activo; sin flechas si hay una sola página; en los extremos se desactivan — usuario (2026-12-22)
- Posición visible «1 de 3» — usuario (2026-12-22, al aprobar la historia)
- Feature de una HU, una sola PR — usuario (2026-12-22)

## Buenas prácticas exigidas
Las del [plan](README.md#buenas-prácticas-del-plan).

## Definition of Done
- [ ] Todos los criterios pasan con tests automatizados
- [ ] format, analyze y test en verde en local y CI
- [ ] `CLAUDE.md` actualizado

## Fuera de alcance
- Crear temas nuevos — cada uno en su propia historia; aquí los 12 se prueban con una lista de prueba.
- Buscador, categorías y favoritos — si se superan los 12 temas.
- Pasar página deslizando — si las flechas se quedan cortas en móvil.
- Recordar el tema entre visitas — si cambia la regla del proyecto de no guardar nada.
