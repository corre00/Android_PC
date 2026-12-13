# Auditoría de localización de aplicaciones PC

Revisión de los repositorios upstream declarados en `local_manifest.xml`, rama indicada por el propio manifiesto.

## Función de los componentes examinados

| Componente | Función | Repositorio y revisión |
|---|---|---|
| `PcLogin` | Pantalla de inicio de sesión del escritorio PC: selección de cuenta, usuario invitado, PIN/contraseña, accesibilidad, energía y gestión de usuarios. | `mateusseiboth/android_packages_apps_PcLogin`, `lineage-24.0` |
| `PcInstaller` | Instalador del sistema desde el entorno Live: selección de disco/partición, instalación, actualización, arranque, gestión de parches y complementos. | `mateusseiboth/android_packages_apps_PcInstaller`, `lineage-24.0` |
| `Launcher3` | Escritorio y lanzador de aplicaciones. Incluye la interfaz de escritorio adaptada a PC. | `mateusseiboth/android_packages_apps_Launcher3`, rama `pc` |
| `Settings` | Aplicación Ajustes del sistema, adaptada a PC. | `mateusseiboth/android_packages_apps_Settings`, rama `pc` |
| `vendor/pc/ui` | Recursos compartidos y overlays de la interfaz PC: framework, SystemUI, launcher, fondos y pantalla de acceso. | `mateusseiboth/android_vendor_pc_ui`, `lineage-24.0` |

## Hallazgos comprobados

### PcLogin
- Los recursos base están en inglés.
- Existe una carpeta regional `values-pt` con traducción al portugués.
- No se encontró `values-es-rES` en la revisión consultada.
- Se ha preparado una traducción española completa de las cadenas visibles del archivo base en:
  `localization/pc-apps/PcLogin/res/values-es-rES/strings.xml`.
- La traducción conserva nombres de recursos, marcadores de formato y pluralización.
- Todavía no está integrada en el repositorio upstream ni compilada.

### PcInstaller
- Los recursos base están en inglés.
- Existe una carpeta `values-pt` en portugués y otra `values-pl` en polaco.
- No se encontró `values-es-rES` en la revisión consultada.
- Sus textos cubren operaciones sensibles sobre discos, particiones, cifrado, instalación y arranque. La traducción debe mantener exactamente el sentido de las advertencias y no alterar identificadores ni parámetros.
- Pendiente preparar y revisar la traducción española completa.

## Criterio de integración

Los recursos preparados en este repositorio son una capa de localización independiente. No se modificarán los originales del proveedor ni se cambiará `local_manifest.xml` hasta disponer de una copia privada propia del proveedor, verificada en GitHub.

La ausencia de un directorio español en estos dos proyectos se ha comprobado en las listas de recursos consultadas. No se extrapola ese resultado a todos los componentes de Android.

## Estado

- [x] Identificar la función de PcLogin y PcInstaller.
- [x] Comprobar sus recursos base y las traducciones regionales existentes.
- [x] Preparar traducción es-ES de PcLogin.
- [ ] Preparar traducción es-ES de PcInstaller.
- [ ] Auditar Launcher3 y Settings con los nombres y revisiones exactos del manifiesto.
- [ ] Auditar SystemUI y Framework en la revisión Android 17 utilizada.
- [ ] Integrar en una copia propia del proveedor y compilar para validar.
