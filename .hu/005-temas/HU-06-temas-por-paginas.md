# Elegir tema en una lista desplegable — HU-06
Plan: [README](README.md) · Jira: [HANGMAN-25](https://fortizfe.atlassian.net/browse/HANGMAN-25) · Epic: [HANGMAN-21](https://fortizfe.atlassian.net/browse/HANGMAN-21)

## Contexto y valor
El panel «Tema» muestra los cuatro temas como botones y ya se compactó para que
cupieran sin scroll (HU-05). Con más temas no cabrían. Esta HU pone el estilo
en una lista desplegable.
Éxito: con una lista de prueba de 12 temas, el panel cabe sin scroll en toda la
matriz de dispositivos y se llega a todos los temas.

## Historias
- **HU-06.1** Como niño o niña que juega quiero elegir el tema en una lista desplegable para encontrar el que más me gusta aunque haya muchos. — P2, web (y android/ios sin build en CI)

## Criterios de aceptación
- **Given** el panel «Tema» **When** se abre **Then** el estilo es una lista desplegable cerrada que muestra el tema activo con su tecla de muestra y su nombre, sin scroll en los dispositivos soportados.
- **Given** la lista **When** la despliego **Then** veo los temas (hasta 12), cada uno con su tecla de muestra y su nombre, y el activo marcado y a la vista; si no caben, la lista (no el panel) hace scroll.
- **Given** la lista desplegada **When** elijo un tema **Then** se aplica al instante, la lista se cierra y el panel sigue abierto.
- **Given** un teclado o un lector de pantalla **When** uso la lista **Then** puedo desplegarla, recorrerla y elegir, y se anuncia como «Estilo» con el tema activo.
- **Given** el texto al 200 % o un viewport por debajo del rango **When** abro el panel **Then** nada se desborda.

## Dependencias
Bloqueada por: — (HU-01 a HU-05 ya mergeadas) · Bloquea a: el quinto tema

## Decisiones confirmadas
- Lista desplegable en lugar de la cuadrícula por páginas, que no convenció al verla — usuario (2026-12-22)
- La lista desplegada puede hacer scroll; excepción a la regla de no scroll — usuario (2026-12-22)
- Cada opción, con su tecla de muestra y su nombre — usuario (2026-12-22)
- «Modo» no cambia — usuario (2026-12-22)
- Hasta 12 temas — usuario (2026-12-22)

## Buenas prácticas exigidas
Las del [plan](README.md#buenas-prácticas-del-plan).

## Definition of Done
- [ ] Todos los criterios pasan con tests automatizados
- [ ] format, analyze y test en verde en local y CI
- [ ] `CLAUDE.md` actualizado

## Fuera de alcance
- Crear temas nuevos — cada uno en su propia historia; aquí los 12 se prueban con una lista de prueba.
- Buscador, categorías y favoritos — si se superan los 12 temas.
- Recordar el tema entre visitas — si cambia la regla del proyecto de no guardar nada.
