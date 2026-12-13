# Recursos de localización — ANDROID PC

Este directorio contiene recursos españoles preparados para integrarse en la distribución ANDROID PC.

## Aplicaciones PC

- `pc-apps/PcLogin/res/values-es-rES/strings.xml`: traducción de la pantalla de inicio de sesión.
- `pc-apps/PcInstaller/res/values-es-rES/strings.xml`: traducción del instalador, actualizaciones, gestión del arranque y operaciones de disco.\n- `pc-apps/PcTaskManager/res/values-es-rES/strings.xml`: traducción del administrador de tareas, procesos, rendimiento, usuarios y servicios.

## Interfaz PC compartida

- `vendor-pc-ui/overlay/PcDesktopLauncherOverlay/res/values-es-rES/strings.xml`: texto del botón para cambiar el fondo.
- `vendor-pc-ui/wallpapers/res/values-es-rES/strings.xml`: nombres de los fondos y créditos fotográficos.

## Estado de integración

Estos recursos están versionados en este proyecto, pero todavía no forman parte del árbol que compila Android. Los recursos de `pc-apps` deberán integrarse en los repositorios de cada aplicación; los recursos `vendor-pc-ui`, en la copia propia del proveedor.

No se debe cambiar `local_manifest.xml` hasta que exista y esté verificada la copia privada de `android_vendor_pc_ui`. Tampoco deben sobrescribirse los recursos base: `values-es-rES` complementa los valores predeterminados y conserva otros idiomas.

## Criterios

- Mantener exactamente las claves XML, marcadores de formato, plurales y tipos de recurso.
- No traducir nombres de paquetes, módulos Soong, identificadores, rutas, comandos ni propiedades.
- Conservar nombres de autores, marcas, licencias y enlaces de atribución.
- Revisar especialmente las advertencias de borrado, formateo, cifrado y arranque.
- No afirmar que una traducción está integrada o probada hasta compilar y verificar la aplicación.

## Cobertura pendiente

La interfaz completa también utiliza recursos de Framework, Launcher3, Settings y SystemUI. Hay que revisar las traducciones españolas ya existentes en las revisiones exactas del manifiesto y añadir únicamente las cadenas que falten o sean incorrectas.
