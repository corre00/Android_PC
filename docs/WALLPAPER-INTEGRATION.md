# Integración del fondo ANDROID PC en la interfaz de escritorio

## Hallazgos verificados en el repositorio externo

El manifiesto `local_manifest.xml` sincroniza:

- Repositorio: `mateusseiboth/android_vendor_pc_ui`
- Rama: `lineage-24.0`
- Ruta local de compilación: `vendor/pc/ui`

En ese proyecto existe el módulo Android `PcWallpapers`, definido en `wallpapers/Android.bp`. El selector de fondos lee `wallpapers/res/xml/wallpapers.xml` mediante el receptor de personalización del paquete.

Los fondos actuales se encuentran en `wallpapers/res/drawable-nodpi/`, y sus créditos están documentados en `wallpapers/CREDITS`. Son fotografías de Unsplash con atribuciones individuales. No deben eliminarse ni sustituirse sin conservar sus créditos y condiciones de uso.

El overlay del launcher está en `overlay/PcDesktopLauncherOverlay`. Actualmente solo cambia el texto del botón de fondo a “Change wallpaper”; el módulo mantiene la interfaz de escritorio.

## Recurso original preparado

En este repositorio:

- `branding/wallpaper-desktop.svg`

Es el diseño maestro vectorial de ANDROID PC, 1920 × 1080, 16:9.

## Integración pendiente

El SVG debe rasterizarse a PNG de alta calidad y generar una miniatura. Después, en el repositorio externo `android_vendor_pc_ui`, habrá que:

1. Añadir la imagen y miniatura a `wallpapers/res/drawable-nodpi/`.
2. Añadir sus cadenas de título y autor a los recursos de `wallpapers/res/values/strings.xml`.
3. Añadir un elemento `static-wallpaper` a `wallpapers/res/xml/wallpapers.xml`.
4. Comprobar que `PcWallpapers` lo incluye en la compilación.
5. Compilar, instalar y comprobar que el selector de fondos lo muestra y permite aplicarlo.

No se ha cambiado todavía el repositorio externo ni se ha integrado el fondo en Android. Este documento evita confundir el recurso de diseño con un cambio ya instalado en el sistema.

## Criterios de aceptación

- El fondo ANDROID PC aparece en el selector.
- La miniatura se muestra correctamente.
- El fondo se aplica en escritorio y pantallas compatibles.
- Los 24 fondos heredados y sus créditos siguen disponibles.
- No se alteran los overlays de escritorio, SystemUI ni las configuraciones de pantalla.
