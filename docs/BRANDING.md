# ANDROID PC — Identidad visual

## Nombre

**ANDROID PC** es el nombre de trabajo de la distribución independiente para ordenadores x86_64. El nombre del repositorio es `Android-PC`.

## Descripción

Sistema Android para ordenadores, basado actualmente en el árbol de dispositivo x86_64 de LineageOS 24.0. El proyecto está en fase de personalización y validación; no debe anunciarse como una distribución estable hasta completar compilaciones y pruebas reales.

## Dirección visual

- **Fondo principal:** negro profundo y grafito.
- **Color de acento:** azul eléctrico/cian.
- **Color secundario:** verde lima para el símbolo.
- **Estilo:** tecnológico, limpio, legible y orientado a ordenadores.
- **Símbolo:** equipo/monitor estilizado con órbita, evitando reproducir logotipos oficiales de Android o LineageOS.

## Archivos de marca

- `branding/logo.svg`: símbolo vectorial principal.
- `branding/banner.svg`: banner vectorial para el README y documentación.

## Uso responsable de la marca

ANDROID PC es una identidad independiente. No implica afiliación, patrocinio ni aprobación por parte de Google, Android, LineageOS o sus colaboradores. Deben conservarse los avisos de copyright, las licencias y las atribuciones del código heredado.

## Reglas para cambios futuros

1. No sustituir logotipos o avisos de terceros por la marca ANDROID PC.
2. No modificar componentes de arranque, kernel o HAL como parte de un cambio puramente visual.
3. Probar cada modificación del sistema en una rama separada.
4. No publicar una ISO como estable sin compilarla y probarla en hardware real.
5. Mantener la documentación técnica original mientras se prepara su traducción y adaptación.

## Fondo de escritorio original

- `branding/wallpaper-desktop.svg`: diseño vectorial original ANDROID PC en formato panorámico 16:9 (1920 × 1080).
- Paleta: negro/grafito, azul eléctrico/cian y verde lima.
- El SVG es el archivo maestro editable. Android normalmente necesita un recurso rasterizado compatible (por ejemplo PNG o JPEG) y su incorporación al paquete de fondos de pantalla de `vendor/pc/ui`.
- Este recurso todavía no está integrado en la imagen Android. Antes hay que convertirlo a PNG con resolución y densidad adecuadas, revisar el resultado y modificar el módulo de wallpapers respetando su estructura y licencias.
