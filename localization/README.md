# Recursos de localización — ANDROID PC

Este directorio contiene recursos españoles preparados para integrarse en la copia propia de `vendor/pc/ui`.

## Recursos preparados

- `vendor-pc-ui/overlay/PcDesktopLauncherOverlay/res/values-es-rES/strings.xml`: texto del botón para cambiar el fondo.
- `vendor-pc-ui/wallpapers/res/values-es-rES/strings.xml`: nombres de los fondos y créditos fotográficos.

## Integración prevista

Cuando exista la copia privada del repositorio de interfaz, estos archivos se incorporarán en las rutas equivalentes bajo `vendor/pc/ui`. No se deben copiar a ciegas sobre los recursos base: los archivos regionales `values-es-rES` complementan los valores por defecto y conservan las traducciones de otros idiomas.

El manifiesto de Android aún apunta al repositorio externo original. Por tanto, estos recursos están versionados en este proyecto, pero todavía no forman parte del árbol que compila Android.

## Elementos que no deben traducirse

- Nombres de paquetes, módulos Soong, claves de recursos y atributos XML.
- Identificadores internos, rutas, comandos y propiedades.
- Nombres de autores, marcas, licencias y enlaces de atribución.

## Cobertura pendiente

La interfaz PC utiliza principalmente recursos de Framework, Launcher3, Settings y SystemUI. La mayoría de sus textos proceden de los proyectos Android/LineageOS y no de los overlays de este proveedor. La traducción completa requiere revisar los recursos españoles de esos componentes en la revisión exacta de Android 17 utilizada por esta rama y localizar únicamente las cadenas que realmente aparezcan sin traducción en pantalla.
