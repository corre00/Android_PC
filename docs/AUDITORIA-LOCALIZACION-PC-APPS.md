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

## Criterio de integración

Los recursos preparados son una capa de localización independiente. No se modificarán los originales del proveedor ni se cambiará `local_manifest.xml` hasta disponer de una copia privada propia del proveedor, verificada en GitHub.

La ausencia de un directorio español se ha comprobado en las listas de recursos consultadas para estas dos aplicaciones. No se extrapola ese resultado a todos los componentes de Android.

## Estado

- [x] Identificar la función de PcLogin y PcInstaller.
- [x] Comprobar los recursos base y las traducciones regionales existentes.
- [x] Preparar traducción es-ES de PcLogin.
- [x] Preparar traducción es-ES de PcInstaller.
- [x] Comprobar correspondencia de las 344 claves XML de PcInstaller.
- [ ] Verificar marcadores de formato y estructura XML con herramientas de compilación Android.
- [ ] Auditar Launcher3 y Settings con los nombres y revisiones exactos del manifiesto.
- [ ] Auditar SystemUI y Framework en la revisión Android 17 utilizada.
- [ ] Integrar en una copia propia del proveedor y compilar para validar.
