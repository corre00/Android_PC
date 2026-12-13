# Auditoría de localización de aplicaciones PC

Revisión de los repositorios upstream declarados en `local_manifest.xml`, en las ramas fijadas por el manifiesto.

## Función de los componentes

| Componente | Función |
|---|---|
| `PcLogin` | Inicio de sesión del escritorio: cuentas, invitado, PIN/contraseña, accesibilidad, energía y gestión de usuarios. |
| `PcInstaller` | Instalador Live: discos, particiones, instalación, actualización, cifrado, menú de arranque, parches y complementos. |
| `Launcher3` | Escritorio y lanzador de aplicaciones adaptado a PC. |
| `Settings` | Aplicación de Ajustes del sistema adaptada a PC. |
| `vendor/pc/ui` | Overlays, recursos visuales y personalizaciones de Framework, SystemUI, launcher, fondos y acceso. |

## PcLogin

- Repositorio: `mateusseiboth/android_packages_apps_PcLogin`, rama `lineage-24.0`.
- Recursos base en inglés; existen recursos `values-pt` y `values-pl`.
- No se encontró una carpeta `values-es-rES` en la revisión consultada.
- Traducción preparada en `localization/pc-apps/PcLogin/res/values-es-rES/strings.xml`.
- Incluye los textos de acceso, usuarios, credenciales, accesibilidad y energía.
- Aún no integrada en el repositorio de la aplicación ni compilada.

## PcInstaller

- Repositorio: `mateusseiboth/android_packages_apps_PcInstaller`, rama `lineage-24.0`.
- Recursos base en inglés; existen recursos regionales `values-pt` y `values-pl`.
- No se encontró una carpeta `values-es-rES` en la revisión consultada.
- Traducción preparada en `localization/pc-apps/PcInstaller/res/values-es-rES/strings.xml`.
- Incluye instalación, selección y formateo de discos, particiones, BitLocker, cifrado, actualizaciones, firmas, descargas, complementos y opciones de arranque.
- Se comprobó que las 344 claves XML del recurso base tienen correspondencia en la traducción, sin claves ausentes ni adicionales.
- Pendiente validar también los marcadores de formato, compilar y revisar la interfaz en ejecución.
- La traducción utiliza ANDROID PC en los textos visibles de marca. Los nombres técnicos de recursos y las opciones externas de Secure Boot se conservan.

## Launcher3, Settings y SystemUI

Las tres aplicaciones ya disponen de una base de traducción española en sus revisiones PC. No se ha sustituido esa traducción general.

La comparación de claves entre recursos base y españoles detectó cadenas añadidas en inglés que no estaban cubiertas:

- **Launcher3:** 18 cadenas, incluidas categorías del cajón, creación de carpetas y textos del espacio de trabajo.
- **Settings:** 2 cadenas relacionadas con gestos del panel táctil y detección de gestos sobre el teclado.
- **SystemUI:** 33 cadenas relacionadas con la bandeja Linux, notificaciones del escritorio y la integración del teléfono CapivaConnect.

Se han preparado recursos complementarios en:

- `localization/pc-apps/Launcher3/res/values-es-rES/strings.xml`
- `localization/pc-apps/Settings/res/values-es-rES/strings.xml`
- `localization/pc-apps/SystemUI/res/values-es-rES/strings.xml`

Se comprobó que todas las claves añadidas existen en los recursos base correspondientes y que los marcadores de formato coinciden. Esto es una comprobación estática, no una compilación.

Framework también contiene una traducción regional `values-es-rES`; queda revisar sus recursos PC específicos y los componentes restantes del sistema.

## PcTaskManager\n\n- Repositorio: `mateusseiboth/android_packages_apps_PcTaskManager`, rama `lineage-24.0`.\n- Los recursos base revisados están en inglés.\n- Traducción completa preparada en `localization/pc-apps/PcTaskManager/res/values-es-rES/strings.xml`.\n- Incluye procesos, rendimiento de CPU/GPU, memoria, disco, red, historial de aplicaciones, inicio, usuarios, detalles y servicios.\n- Pendiente comparar automáticamente todas las claves y marcadores, validar XML con herramientas Android e integrar en el árbol de compilación.\n\n## Criterio de integración

Los recursos preparados son una capa de localización independiente. No se modificarán los originales del proveedor ni se cambiará `local_manifest.xml` hasta disponer de una copia privada propia del proveedor, verificada en GitHub.

La ausencia de un directorio español se ha comprobado en PcLogin y PcInstaller. Launcher3, Settings y SystemUI ya disponen de traducción española general; se han añadido únicamente las cadenas PC que faltaban.

## Estado

- [x] Identificar la función de PcLogin y PcInstaller.
- [x] Comprobar los recursos base y las traducciones regionales existentes.
- [x] Preparar traducción es-ES de PcLogin.
- [x] Preparar traducción es-ES de PcInstaller.
- [x] Comprobar correspondencia de las 344 claves XML de PcInstaller.
- [ ] Verificar marcadores de formato y estructura XML con herramientas de compilación Android.
- [x] Auditar recursos españoles existentes de Launcher3, Settings y SystemUI.
- [x] Añadir las cadenas PC que faltaban en esos tres componentes.
- [x] Preparar traducción es-ES de PcTaskManager.\n- [ ] Auditar las cadenas específicas de PC en Framework y los demás componentes.
- [ ] Integrar en una copia propia del proveedor y compilar para validar.
