# Plan de localización — ANDROID PC

## Objetivo

Toda la interfaz propia de ANDROID PC debe mostrarse en español de España. El idioma principal será español (`es-ES`); en recursos Android se utilizará el calificador regional correspondiente, normalmente `values-es-rES`.

## Alcance

1. **Primer inicio y preparación:** mensajes, estados, botones y avisos.
2. **Escritorio:** launcher, menú de aplicaciones, accesos, ventanas y fondos.
3. **Ajustes:** títulos, categorías, descripciones, preferencias y diálogos.
4. **Sistema visual PC:** overlays de Framework, SystemUI, Settings, SettingsProvider y pantalla de inicio de sesión.
5. **Instalación y recuperación:** instrucciones, mensajes y documentación.
6. **Proyecto:** README, guías, hoja de ruta y notas de versión.

## Criterios

- Traducir el texto visible, no nombres de paquetes, claves XML, identificadores, nombres de módulos, comandos ni rutas.
- Mantener intactos los formatos, marcadores y argumentos: por ejemplo `%1$s`, `%d`, etiquetas XML y secuencias de escape.
- No traducir marcas, nombres propios, licencias ni atribuciones.
- No sustituir traducciones del sistema Android que ya estén correctamente localizadas.
- Evitar traducciones literales; usar terminología técnica natural en España y mantenerla consistente.
- Revisar pluralización, género, variables, accesibilidad y longitud para evitar textos cortados.
- No borrar el portugués original del upstream: añadir los recursos españoles propios y configurar el idioma del producto. El portugués solo debe dejar de aparecer como idioma seleccionado o como sustitución incorrecta.

## Auditoría inicial

El repositorio externo `mateusseiboth/android_vendor_pc_ui` contiene recursos base en inglés y al menos un directorio `values-pt-rBR` en los recursos del launcher. La auditoría inicial también localizó recursos de fondos y seis overlays PC. Antes de traducir hay que revisar todos los archivos `strings.xml` y los textos visibles de cada módulo; no se debe asumir que todos los textos del sistema Android proceden de este repositorio.

## Validación

- Comprobar que los recursos españoles compilan con AAPT2.
- Comprobar que el dispositivo arranca con español de España seleccionado.
- Revisar visualmente cada pantalla y diálogo.
- Buscar cadenas visibles residuales en inglés y portugués.
- Verificar que no se han modificado claves ni referencias técnicas.
