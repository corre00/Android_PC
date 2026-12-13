# Mapa de dependencias del sistema ANDROID PC

## Alcance del repositorio

El repositorio `Android-PC` contiene el árbol de dispositivo `device/pc/pc_x86_64` y archivos de configuración asociados. No contiene por sí solo todos los componentes necesarios para compilar una distribución Android completa.

El archivo `local_manifest.xml` declara repositorios adicionales que el sistema de compilación sincroniza en sus rutas correspondientes.

## Componentes relevantes para personalización

| Componente | Ruta sincronizada | Función |
|---|---|---|
| Interfaz de escritorio | `vendor/pc/ui` | Recursos de interfaz y configuración visual del escritorio PC. |
| Framework Android | `frameworks/base` | SystemUI, ventanas, recursos y comportamiento del framework. |
| Launcher | `packages/apps/Launcher3` | Lanzador y escritorio. |
| Framework nativo | `frameworks/native` | Superficie gráfica y composición. |
| Ajustes | `packages/apps/Settings` | Aplicación de configuración. |
| Instalador PC | `packages/apps/PcInstaller` | Instalación y actualización en PC. |
| Inicio de sesión PC | `packages/apps/PcLogin` | Experiencia de inicio de sesión. |
| Recursos del dispositivo | `device/pc/pc_x86_64` | Configuración específica del hardware PC. |

## Repositorios externos declarados

El manifiesto usa el remoto `pc`, que apunta a la organización/cuenta de origen del proyecto, y sincroniza ramas específicas como `pc` y `lineage-24.0`. También incluye proyectos AOSP y microG.

Esto significa que cambiar solamente este repositorio no crea una distribución completamente independiente: al sincronizar las fuentes, los componentes externos seguirán procediendo de los repositorios declarados en el manifiesto.

## Decisión de arquitectura pendiente

Antes de independizar los componentes, debemos decidir qué repositorios externos se van a:

1. Mantener como dependencias upstream con sus licencias y créditos.
2. Bifurcar a la cuenta `corre00` para poder mantener modificaciones propias.
3. Sustituir por implementaciones propias, solo cuando exista una razón técnica.

No conviene copiar todos los repositorios indiscriminadamente. Primero hay que identificar qué componentes necesitan cambios de marca y cuáles deben permanecer intactos para conservar compatibilidad.

## Próxima auditoría

- Revisar los recursos gráficos de `vendor/pc/ui`.
- Localizar fondos, iconos, fuentes y recursos del launcher.
- Revisar overlays y recursos de SystemUI/framework.
- Identificar el recurso que dibuja `pc-prepare` y el logo del componente `pc-bootlog`.
- Registrar licencias y condiciones de redistribución antes de sustituir recursos.
