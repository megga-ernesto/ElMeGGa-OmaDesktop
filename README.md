# ElMeGGa OmaDesktop

Colección de plugins y tema para **Omarchy Quattro**. Desde la barra y el escritorio puedes controlar la música, revisar actualizaciones, consultar el uso del sistema, ver el pronóstico, conectar dispositivos con KDE Connect y configurar el dock por espacio de trabajo.

## Widgets de barra

| Plugin | Qué hace | Repositorio |
|---|---|---|
| **ElMeGGa OmaPlayer** | Controla reproductores compatibles con MPRIS. Muestra carátula, metadatos, progreso, visualizadores de audio y letra sincronizada opcional. | [OmaPlayer](https://github.com/megga-ernesto/omaplayer) |
| **ElMeGGa OmaUpdate** | Busca actualizaciones de Omarchy, Arch, AUR, mise, Flatpak y Snap. Compara versiones, marca paquetes importantes y muestra el plan de actualización en una terminal. | [OmaUpdate](https://github.com/megga-ernesto/omaupdate) |
| **ElMeGGa OmaVitals** | Muestra métricas configurables de CPU, memoria, GPU, disco, red y otros recursos, con gráficas en vivo y una lista de procesos con búsqueda, filtros y agrupación. | [OmaVitals](https://github.com/megga-ernesto/omavitals-monitor) |
| **ElMeGGa OmaWeather** | Muestra las condiciones actuales y los pronósticos de 24 horas y cinco días de Open-Meteo, con búsqueda de ciudades y detalles meteorológicos. | [OmaWeather](https://github.com/megga-ernesto/omaweather) |
| **ElMeGGa OmaConnect** | Empareja dispositivos KDE Connect, muestra batería en la barra, permite enviar archivos, enlaces y portapapeles, leer notificaciones, abrir SMS y controlar la reproducción. | [OmaConnect](https://github.com/megga-ernesto/omaconnect) |

Los cinco widgets de barra ofrecen **Base**, **Cristal** y **Blur** en **Ajustes → Apariencia**. Base sigue el tema de Omarchy. Cristal añade una superficie translúcida con un toque del acento del tema. Blur difumina el fondo mediante Hyprland cuando el efecto está disponible.

## Servicios

| Plugin | Qué hace | Repositorio |
|---|---|---|
| **OmaDock** | Dock configurable de aplicaciones para Omarchy Quattro con selección de modo de espacio de trabajo (`Flotante`, `Mosaico`, `Tiras`), lista de ventanas al pasar el cursor y ajustes de apariencia. | [OmaDock](https://github.com/megga-ernesto/omadock) |

## Base compartida y guía de estilo

* [Guía de estilo y desarrollo](docs/guia-de-estilo.md)
* [Componentes compartidos (`shared/`)](shared/) — fuente canónica de los ocho archivos `Oma*` y `backdrop.py` sincronizados en los cinco widgets de barra (`scripts/check-shared.sh` verifica paridad `sha256sum`).

Cada repositorio contiene el código, los requisitos, las capturas y su propio comando de instalación. Puedes instalar los plugins de forma independiente.

## Tema

[Rubí OLED](https://github.com/megga-ernesto/elmegga.rubi-oled) ofrece negro puro, acento rubí, superficies translúcidas y una galería de 15 fondos. Su identificador de instalación es `elmegga.rubi-oled`.
