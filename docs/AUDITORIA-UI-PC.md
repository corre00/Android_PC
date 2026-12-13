# Auditoría de interfaz PC — vendor/pc/ui

Fecha de revisión: 13-12-2026  
Repositorio upstream revisado: `mateusseiboth/android_vendor_pc_ui`  
Rama: `lineage-24.0`  
Ruta de sincronización: `vendor/pc/ui`  
Origen declarado en `local_manifest.xml`: remoto `pc` (GitHub `mateusseiboth`).

## Inventario comprobado

El árbol consultado contiene 183 entradas y estos componentes relevantes:

### Fondos de pantalla

- Módulo Android: `wallpapers/Android.bp`, nombre `PcWallpapers`.
- Manifiesto: `wallpapers/AndroidManifest.xml`.
- Selector: `wallpapers/res/xml/wallpapers.xml`.
- Recursos: `wallpapers/res/drawable-nodpi/`.
- Catálogo de créditos: `wallpapers/CREDITS`.
- Hay 24 fondos fotográficos y sus miniaturas.
- Las fotografías se atribuyen a autores de Unsplash. Deben conservarse los créditos y no sustituirse los archivos originales sin revisar licencias.

### Overlays gráficos y de comportamiento

- `PcDesktopFrameworkOverlay`
- `PcDesktopLauncherOverlay`
- `PcDesktopSettingsOverlay`
- `PcDesktopSettingsProviderOverlay`
- `PcDesktopSystemUIOverlay`
- `PcLoginFrameworkOverlay`

Estos overlays configuran recursos y comportamiento de escritorio, launcher, ajustes, SystemUI y pantalla de acceso. No son simples temas: algunos valores controlan funciones específicas del modo PC. No se deben reemplazar en bloque.

### Idiomas

Se encontraron recursos de cadenas en:
- `wallpapers/res/values/strings.xml`
- `wallpapers/res/values-pt-rBR/strings.xml`
- `overlay/PcDesktopLauncherOverlay/res/values/strings.xml`
- `overlay/PcDesktopLauncherOverlay/res/values-pt-rBR/strings.xml`

Hay recursos explícitos en portugués brasileño. No se debe borrarlos sin comprobar el mecanismo de selección de idioma y las cadenas de respaldo. La personalización española deberá añadir o completar `values-es` donde proceda, manteniendo el idioma original y los recursos de respaldo.

### Capturas de referencia

El repositorio contiene capturas de escritorio, ajustes rápidos, notificaciones, launcher, calendario y captura de pantalla en `docs/screenshots/`. Son referencias útiles para comparar el comportamiento antes y después.

## Decisión técnica

No copiar ni reescribir todo `vendor/pc/ui` dentro del árbol de dispositivo. Es un repositorio independiente sincronizado por Repo. La personalización debe realizarse en un fork propio y cambiar el remoto/revisión en `local_manifest.xml`, preservando las ramas y commits upstream.

## Próximos pasos seguros

1. Crear una copia/fork independiente del repositorio upstream bajo la cuenta del proyecto.
2. Mantener el historial original y la rama `lineage-24.0`.
3. Cambiar el manifiesto para sincronizar el fork propio, una vez comprobado.
4. Añadir el fondo ANDROID PC al módulo `PcWallpapers`, generando PNG y miniatura y conservando los 24 originales.
5. Revisar y completar traducciones españolas de los recursos de cadenas.
6. Comparar capturas del escritorio y probar los overlays sin alterar las funciones del modo PC.

## Límites de esta auditoría

Se ha inspeccionado el árbol y se han leído los archivos principales de fondos y overlays. No se ha compilado el módulo, instalado el sistema ni validado visualmente los recursos en un PC. Esta auditoría no certifica compatibilidad.
