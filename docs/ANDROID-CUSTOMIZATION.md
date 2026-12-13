# Personalización del sistema ANDROID PC

## Cambios de identidad aplicados

El archivo `lineage_pc_x86_64.mk` establece:

- Marca del producto: `ANDROID PC`.
- Modelo: `ANDROID PC`.
- Fabricante declarado: `ANDROID PC`.

El nombre interno del producto de compilación (`lineage_pc_x86_64`) se conserva deliberadamente para no romper los comandos de compilación ni los scripts que dependen de él.

## Elementos que todavía no se han cambiado

### Pantalla de arranque

Este árbol incluye `pc-bootlog`, que sustituye el servicio habitual de animación de arranque y muestra el registro del sistema en directo. También existe `pc-prepare`, que muestra recursos gráficos durante la preparación inicial.

No se debe sustituir `bootlog/logo.png` ni los recursos de `bootlog/prepare/` hasta identificar con precisión su función, dimensiones, formato y método de generación. La imagen `bootlog/logo.png` pertenece al componente de registro de arranque; no debe confundirse con una animación de inicio convencional.

### Animación convencional

La animación de Android puede estar definida en componentes del framework que no forman parte de este árbol de dispositivo. Para cambiarla correctamente hay que localizar el recurso efectivo en el código fuente completo y comprobar cómo interactúa con el servicio `pc-bootlog`.

### Fondos de pantalla, iconos y launcher

La interfaz de escritorio se incorpora desde el proyecto externo `vendor/pc/ui` y componentes de Launcher3/frameworks. Este repositorio por sí solo no contiene todo el código necesario para cambiar de forma completa los fondos, iconos, launcher y recursos de interfaz.

## Requisitos antes de integrar cambios visuales en el sistema

1. Sincronizar el manifiesto completo de fuentes Android y los repositorios externos requeridos.
2. Identificar los recursos realmente incluidos en la compilación.
3. Preparar recursos ANDROID PC con tamaños y formatos adecuados.
4. Mantener intactos los recursos originales en una rama de respaldo.
5. Compilar la imagen y probar arranque, inicio de sesión, pantalla de escritorio y actualización.
6. No etiquetar una compilación como estable hasta completar pruebas en hardware físico.

## Estado

La identidad del producto está preparada en esta rama, pero todavía no se ha compilado ni validado en un dispositivo. Los cambios de pantalla de arranque, fondos e iconos quedan pendientes de disponer del árbol completo de fuentes y de comprobar sus puntos de integración.
