# ElMeGGa OmaDesktop — Guía de estilo y desarrollo de plugins

Usa esta guía al crear o revisar un plugin ElMeGGa para Omarchy Quattro. Los widgets de barra comparten la misma experiencia: la barra resume, el panel permite actuar y el engranaje abre los ajustes. El tema activo controla los colores. Rubí OLED es la referencia visual de la suite.

## Referencias de la suite

| Plugin y revisión analizada | Qué muestra la barra | Qué aporta el panel | Patrón que conviene reutilizar |
| --- | --- | --- | --- |
| [OmaPlayer](https://github.com/megga-ernesto/omaplayer/tree/a11c7e4cccb6eb732e133b65a297bcc967b40178) · 1.1.3 | Reproducción activa, con opciones de título, controles y visualizador | Carátula, transporte MPRIS, progreso y letra sincronizada | Da el acento a la acción principal y conserva los controles aunque falte contenido opcional. Habilita cada acción según lo que soporte la fuente. |
| [OmaUpdate](https://github.com/megga-ernesto/omaupdate/tree/9aeede5ce79607c0ecf7dea755b66ab56e6fc2e3) · 1.3.2 | Contador de actualizaciones | Estado por fuente, comparación de versiones, revisión del plan y terminal de actualización | Distingue revisar de aplicar. Explica qué fuente falló o falta y qué acción puede tomar el usuario. |
| [OmaVitals](https://github.com/megga-ernesto/omavitals-monitor/tree/8ac489500f9ae43530328b54bfb666a94d9d43f9) · 0.5.2 | Métricas elegidas por el usuario | Tarjetas con valores y gráficas de un minuto, hardware y explorador de procesos | Mantén cifra y unidad legibles, permite ordenar con ratón o teclado y limita el muestreo detallado de procesos al panel abierto. |
| [OmaWeather](https://github.com/megga-ernesto/omaweather/tree/d4fc0e049ec757a249ab4b696825d95150b746aa) · 0.4.2 | Condición y temperatura | Estado actual, pronóstico por hora y de cinco días, detalles y avisos opcionales | Muestra la hora del dato. Ante un fallo, conserva la última lectura válida e indica su estado. |
| [OmaConnect](https://github.com/megga-ernesto/omaconnect/tree/10cfa8b4eb00db5cd8a84419ef4a6d7574535649) · 0.2.1 | Dispositivo KDE Connect preferido y batería opcional | Emparejamiento, envío de archivos/enlaces/portapapeles, timbre, notificaciones, multimedia y revisión de dependencias/UFW | Detecta paquetes o puertos faltantes sin bloquear el panel, habilita acciones según capacidades del dispositivo y usa controles tematizados (`Ui.TextField`, `RoundedSelect`). |

Los cinco widgets de barra (`elmegga.*`) comparten panel de teclado, catálogos en español e inglés y ocho archivos de interfaz y composición idénticos byte por byte. Cada plugin instala su propia copia. OmaWeather resulta una base compacta para un plugin de datos, OmaVitals para una cuadrícula densa, OmaPlayer para controles interactivos, OmaUpdate para operaciones que se revisan antes de ejecutarse y OmaConnect para servicios locales por D-Bus con asistente de configuración.

Además, [OmaDock](https://github.com/megga-ernesto/omadock/tree/a718e316ea1ddd403a0efa9108d3068e5f48b1a7) (0.3.9) es un plugin de **servicio** (`kinds: ["service"]`) derivado de `omarchy.dock`. Al usar `PanelWindow` propios en lugar de `Ui.KeyboardPanel`, no hereda `OmaPanelFrame`, pero respeta el contrato visual con `Ui.BorderSurface`, `C.Color.popups.*`, `C.Style.cornerRadius`, `C.Style.spacing.hairline` y el tinte de Cristal en la barra del dock (`omarchy-omadock`).

## Identidad visual y Rubí OLED

En las capturas de la suite, Rubí OLED aporta superficies casi negras, texto claro y acento rojo rubí. El rojo conecta vistas con funciones distintas: destaca el transporte y el progreso en OmaPlayer, señala cambios de versión en OmaUpdate, traza las métricas en OmaVitals y marca iconos y selección en OmaWeather. En QML, el significado de un estado determina el color. Reserva `Color.urgent` para una alerta real del plugin y acompáñala con texto o icono. Con Rubí OLED, el rojo también es el acento normal.

| Elemento | Aplicación en QML |
| --- | --- |
| Fondo, texto y borde del panel | `C.Color.popups.background`, `C.Color.popups.text` y `C.Color.popups.border` con `C.Border.surfaceSpec` en Base. |
| Selección y acción principal | `C.Color.accent`. Para texto o icono sobre un relleno de acento, usa `OmaColors.inkOn`, que busca contraste de 4.5:1 y recurre a negro o blanco cuando hace falta. |
| Tarjetas y grupos | `OmaGroup` usa un tinte del texto al 5.5 % de opacidad, borde `C.Style.spacing.hairline` al 15 %, radio `C.Style.cornerRadius`, margen `spacing.xxl` y separación `spacing.rowGap`. |
| Tipografía y jerarquía | `C.Style.font.family`, tamaños `title` y `body` del shell. Título y cifra principal dominan. Unidad, fuente y hora se leen como información secundaria. |
| Tamaño y espaciado | Usa `C.Style.space(n)`, `C.Style.spacing` y layouts que adapten su ancho. El marco usa 442 unidades de ancho principal por defecto y 318 para los ajustes laterales. |
| Iconos, controles y movimiento | Reutiliza `Ui.WidgetButton`, `Ui.Button`, `Ui.TextField`, `Ui.Dropdown` y `Ui.ToggleSwitch`, con glifos Nerd Font y etiquetas accesibles (evita `Controls.*` sin tematizar). Deja la apertura y el cierre en manos de `Ui.KeyboardPanel`. Para animaciones propias usa `C.Style.duration(ms)`. |

El plugin debe conservar la jerarquía al cambiar de tema, incluido uno claro. Rubí OLED sirve para revisar el carácter visual, mientras que las propiedades de Omarchy mantienen la compatibilidad con el resto de la instalación. En [Rubí OLED](https://github.com/megga-ernesto/elmegga.rubi-oled), el `colors.toml` verificado usa `background = "#000000"`, `foreground = "#F1EFF0"` (18.35:1), `accent = "#E32845"` (4.66:1), `selection = "#3C111C"` (14.23:1) y `red = "#FF6173"` (7.21:1), con `popups.background = "#000000"` al `0.80` en `shell.toml` (`panel-gap = 10`, `panel-padding = 10`). Como `#F1EFF0` sobre `#E32845` da solo `3.94:1`, `OmaColors.inkOn` garantiza `4.66:1` recurriendo a `#000000`. [Presentación de Rubí OLED](https://github.com/omacom/omarchy-site/pull/827) · [ElMeGGa OmaDesktop](https://github.com/megga-ernesto/ElMeGGa-OmaDesktop)

### Acabados de Apariencia

| Opción | Contrato |
| --- | --- |
| Base · `base` | Predeterminado. Conserva el fondo, el borde y las reglas de transparencia del shell. |
| Cristal · `glass` | Tinte de acento de 6 %, 3 % y 0 % en las paradas 0, 0.54 y 1. Opacidades iniciales del fondo de 0.77, 0.72 y 0.88. `OmaMaterial` puede subir la opacidad para conservar el contraste. Radio `C.Style.cornerRadius`, borde `C.Style.spacing.hairline` al 24 % del texto y un brillo superior tenue. |
| Blur · `blur` | Conserva el material de Cristal y pide a Hyprland difuminar el fondo de la capa del panel. Si falla el desenfoque, muestra Cristal y explica el estado. Si el shell deja de exponer la superficie que necesita el adaptador, conserva Base y muestra el aviso correspondiente. |

Persiste `appearanceMode` en los ajustes de la instancia mediante `updateEntryInline`, preservando las demás claves. Actualiza el estado local al confirmar la escritura y muestra el fallo si no se guarda. En un plugin existente, conserva sus claves históricas como respaldo de lectura cuando `appearanceMode` falte o sea inválido. En uno nuevo puedes dejar vacíos `legacyGlassKey` y `legacyBlurKey`.

### Paridad del acabado Base con Omarchy

En Base, deja que `Ui.KeyboardPanel` dibuje la superficie exterior con `Color.popups.background` y sus valores de transparencia y radio. Mantén el mismo `Border.surfaceSpec` del shell y el namespace Wayland `omarchy-keyboard-panel`. Lee el texto de `Color.popups.text`. Reserva los cambios de superficie y el namespace del plugin para los acabados especiales. Las tarjetas internas y los controles pueden mantener el estilo de la suite.

En los cinco plugins de barra revisados, este contrato coincide por código con el shell instalado en Omarchy `4.6.0rc2-1`. Repite la comparación con un tema que defina `popups.background`, `popups.background-alpha`, `popups.text` y `popups.border` distintos de los valores globales. Abre el reloj nativo y el plugin en Base sobre el mismo fondo y compara la superficie exterior, el borde y el texto principal. Alterna también Cristal → Base con el panel abierto para comprobar que se restauren la superficie y la capa nativas.

## Interacción y composición

1. **Barra.** Presenta el dato o estado imprescindible. El clic principal abre o alterna el panel. Ajusta el ancho al contenido y comprueba la orientación vertical. Conserva la ayuda contextual y el estilo interactivo de `WidgetButton`.
2. **Panel principal.** Coloca el título a la izquierda y las acciones contextuales y el engranaje arriba a la derecha. Después muestra el dato, la acción o el resumen más importante. Las listas, gráficas, pronósticos y demás detalles pueden desplazarse dentro de la vista.
3. **Ajustes.** Usa el engranaje común y una cabecera con el botón de cerrar. Cuando hay espacio, `OmaWorkspace` muestra los ajustes a la derecha con un separador. En espacio estrecho sustituye temporalmente la vista principal. El marco activa el modo lateral con 760 unidades escaladas más `panelGap` de ancho disponible.
4. **Foco.** Usa objetivos explícitos para el panel principal y los ajustes. Tras abrir o cerrar ajustes, coloca el foco en su destino. Escape vuelve al panel principal desde Ajustes y cierra el panel desde la vista principal. El selector de acabado expone nombre, selección y navegación por flechas en el sentido de lectura.
5. **Contenido dinámico.** Prevé primera carga, valor válido, vacío, dependencia ausente y fallo de actualización. Distingue cero de valor desconocido. Conserva la última lectura cuando siga siendo útil y comunica la hora o antigüedad del dato. Los estados de color también deben poder leerse como texto, cifra o icono.

## Archivos que se copian juntos

| Archivo | Responsabilidad |
| --- | --- |
| `OmaPanelFrame.qml` | Extiende `Ui.KeyboardPanel`. Ajusta tamaño y foco, persiste el acabado y gestiona el nombre de capa Wayland. |
| `OmaMaterial.qml` | Aplica Cristal a la superficie del panel y adapta la opacidad al contraste. Contiene la dependencia de la estructura interna de `Ui.BorderSurface`. |
| `OmaColors.js` | Calcula luminancia y el color de texto sobre un relleno. |
| `OmaWorkspace.qml` | Coordina panel principal, ajustes, columna lateral y foco. Cada vista aporta su propio encabezado y desplazamiento. |
| `OmaAppearance.qml` | Presenta Base, Cristal y Blur, con estados de guardado, compatibilidad y desenfoque. |
| `OmaGroup.qml` | Agrupa ajustes en superficies con título y espaciado uniforme. |
| `OmaSettingsButton.qml` | Proporciona engranaje, cierre y etiquetas accesibles. |
| `backdrop.py` | Gestiona la regla de desenfoque de Hyprland para la capa del panel. El marco lo ejecuta solo mientras Blur está activo, el material se aplicó y la capa está lista. Consulta `decoration.blur.enabled` con la API Lua de Hyprland, respeta la preferencia global y registra el motivo si falla. |

Copia estos ocho archivos de una misma revisión, junto con las claves `oma.*` de `i18n/en.json` e `i18n/es.json`. Usa un `layerName` propio, por ejemplo `omarchy-omatareas`. Revisa el comportamiento al cambiar de acabado con el panel abierto, cerrar o recargar el plugin. Conserva los avisos de licencia y la atribución que correspondan a los archivos reutilizados. Puedes comprobar si las copias siguen sincronizadas con `sha256sum`.

## Receta para un plugin nuevo

1. Define el dato o estado que merece estar en la barra, la acción más frecuente del panel y qué información o capacidad puede faltar.
2. Crea `manifest.json` siguiendo [el manifiesto de OmaWeather](https://github.com/megga-ernesto/omaweather/blob/d4fc0e049ec757a249ab4b696825d95150b746aa/manifest.json). Usa `schemaVersion: 1`, un ID `elmegga.<nombre>` que coincida con `moduleName`, `kinds: ["bar-widget"]` y el QML de entrada en `entryPoints.barWidget`. Mantén una sola instancia salvo que el producto necesite varias.
3. Copia el conjunto compartido. Para la conexión completa, toma como ejemplo [Weather.qml](https://github.com/megga-ernesto/omaweather/blob/d4fc0e049ec757a249ab4b696825d95150b746aa/Weather.qml#L304). Conecta el botón a la apertura y pasa `owner: root`, `bar: root.bar`, `anchorItem`, `open` y `configuring` a `OmaPanelFrame`. Define `close()` en el widget para mantener coherentes la apertura y los ajustes.
4. En el `content` del marco, coloca `OmaWorkspace`. Asigna el marco y los dos objetivos de foco, y enlaza `onSettingsRequested` al estado de ajustes del widget. Usa `page.showSettings(...)` desde los botones con objeto de trasladar el foco. Dentro de `settingsPane`, añade un grupo Apariencia con esta composición.

   ```qml
   OmaGroup {
       title: strings.t("oma.appearance")
       OmaAppearance {
           Layout.fillWidth: true
           frame: popup
           catalog: strings
       }
   }
   ```

5. Implementa la función del plugin fuera del marco común. Conserva el estado y la presentación en QML. Si necesitas procesos, usa `Quickshell.Io.Process` con argumentos separados. Devuelve datos estructurados, valida la entrada y el resultado, limita tiempos de espera y evita consultas superpuestas. En segundo plano, ajusta el trabajo al dato visible en la barra y activa las tareas costosas según la vista o la preferencia correspondiente.
6. Traduce etiquetas, acciones, estados y ayudas en los dos catálogos. Usa `C.Translations` dentro de bindings, `C.I18n.formatNumber` para números y `Qt.locale(C.I18n.formatLocale)` para fechas. Usa `Text.PlainText` para texto dinámico y protege las ayudas o notificaciones compartidas que puedan interpretar marcado. Para operaciones de red, documenta los servicios, datos enviados, frecuencia y opciones manuales.
7. Añade un README con función, dependencias obligatorias y opcionales, instalación, controles, apariencia, datos y licencia. Si publicas una comparativa con datos ficticios o Blur simulado, indícalo junto a la imagen.

## Verificación antes de publicar

```bash
plugin_dir="$HOME/.config/omarchy/plugins/elmegga.omatareas"
omarchy plugin validate "$plugin_dir"
omarchy agent look plugin "$plugin_dir"
```

- Revisa la captura de la barra y los errores QML. Abre también el panel en una sesión Quattro para probar foco, disposición y composición.
- Comprueba Rubí OLED y otro tema con colores distintos. Usa un fondo claro y uno oscuro detrás de Cristal y Blur. Cambia de tema con el plugin cargado.
- Prueba Base, Cristal y Blur, persistencia después de recargar y fallback con el desenfoque deshabilitado. En una actualización, prueba también ajustes de la versión anterior.
- Comprueba ancho reducido y amplio, barra horizontal y vertical, Tab, flechas y Escape, español e inglés, textos largos, valores grandes y nombres con caracteres especiales.
- Simula falta de datos, dependencia opcional ausente, fallo temporal y recuperación. Verifica que los procesos de trabajo visible o desenfoque se detengan al cerrar cuando corresponda y que una operación con efectos requiera la acción explícita prevista.
- Registra la versión de Omarchy usada y la revisión de los componentes compartidos. Si cambia un componente común, revisa el cambio con al menos un panel compacto y uno denso antes de llevarlo a los demás repositorios.
