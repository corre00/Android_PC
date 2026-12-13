# Hoja de ruta — ANDROID PC

Este documento separa identidad, localización, integración y validación técnica.

## Estado de partida

- Repositorio privado: `corre00/Android-PC`.
- Base técnica: `lineage-24.0`.
- Rama de trabajo: `desarrollo/identidad-visual-android-pc`.
- Identidad del producto: ANDROID PC.
- Logotipo, banner y fondo vectorial propios incorporados.
- Cambios visuales de arranque aún no compilados ni probados.
- No existe todavía una ISO propia validada.

## Fases

### Fase 1 — Identidad y documentación
- [x] Definir nombre comercial ANDROID PC.
- [x] Crear logotipo, banner y fondo vectorial.
- [x] Incorporar identidad al README y al producto.
- [x] Crear guía de marca y documentación visual.

### Fase 2 — Auditoría de fuentes
- [x] Revisar el manifiesto y localizar la interfaz PC externa.
- [x] Identificar launcher, fondos, overlays y flujo de arranque.
- [x] Documentar licencias y procedencia de recursos.
- [x] Auditar estructura de traducciones del repositorio de interfaz.

### Fase 3 — Español de España
- [x] Establecer español de España como idioma preferido del producto (`PRODUCT_LOCALES := es_ES`).
- [ ] Completar y revisar las cadenas visibles del launcher, ajustes, escritorio y overlays (se han añadido 18 cadenas de Launcher3, 2 de Settings y 33 de SystemUI; PcTaskManager tiene traducción es-ES preparada).
- [ ] Revisar textos de inicio, recuperación y documentación. (PcLogin y PcInstaller ya tienen recursos es-ES preparados.)
- [ ] Evitar que se muestre portugués al usar español; conservar los recursos originales de otros idiomas.
- [ ] Comprobar que no queden cadenas visibles en inglés cuando sean traducibles.
- [ ] Mantener nombres técnicos, identificadores, marcas y licencias originales.
- [ ] Revisar longitud de cadenas y formatos para evitar cortes o fallos de interfaz.
- [x] Guardar un punto de recuperación de la fase inicial en `respaldo/espanol-inicial-2026-12-13`.
- [x] Documentar dónde están los recursos españoles y cómo se integrarán.

### Fase 4 — Independizar la interfaz PC
- [x] Identificar el repositorio upstream `mateusseiboth/android_vendor_pc_ui`.
- [ ] Crear copia privada propia bajo `corre00`, conservando historial, ramas, etiquetas y créditos.
- [ ] Verificar la copia y su rama `lineage-24.0`.
- [ ] Actualizar `local_manifest.xml` para usar la copia propia.
- [ ] Crear rama de personalización y añadir la localización española.
- [ ] No modificar el manifiesto hasta que la copia exista y esté verificada.

### Fase 5 — Personalización visual
- [ ] Integrar el fondo ANDROID PC en el paquete correcto.
- [ ] Adaptar iconos y recursos visuales.
- [ ] Personalizar el launcher sin perder funciones de PC.
- [ ] Aplicar identidad a la pantalla de preparación y arranque.
- [ ] Conservar recursos originales y vía de recuperación.

### Fase 6 — Compilación y pruebas
- [x] Documentar requisitos y secuencia del entorno de compilación.\n- [ ] Preparar entorno de compilación compatible.
- [ ] Compilar una imagen de prueba.
- [ ] Probar BIOS/UEFI, escritorio, gráficos, audio, red, suspensión y actualización.
- [ ] Verificar idioma español en primer arranque y en ajustes.
- [ ] Probar en hardware real y registrar resultados.
- [ ] Corregir errores antes de etiquetar una versión.

### Fase 7 — Distribución
- [ ] Definir ISO, instalador y requisitos mínimos.
- [ ] Preparar instrucciones de instalación y recuperación en español.
- [ ] Publicar versión experimental solo después de validarla.
- [ ] Reservar la etiqueta estable para una versión probada.

## Reglas de trabajo

1. Mantener `lineage-24.0` como referencia técnica original.
2. Trabajar en ramas descriptivas y conservar una vía de reversión.
3. No reemplazar recursos de arranque sin verificar su función y formato.
4. No eliminar créditos, licencias ni avisos heredados.
5. No declarar compilación, compatibilidad o estabilidad sin pruebas reproducibles.
6. La traducción debe ser coherente en español de España, no una mezcla de español latinoamericano, portugués e inglés.

## Auditorías

- Interfaz PC: [AUDITORIA-UI-PC.md](AUDITORIA-UI-PC.md).
- Localización: [PLAN-LOCALIZACION-ES.md](PLAN-LOCALIZACION-ES.md).

**Bloqueo actual:** la herramienta conectada permite leer y modificar archivos y ramas, pero no ofrece una operación para crear o bifurcar repositorios. Por tanto, la copia privada del repositorio de interfaz todavía no está creada. No se ha alterado el repositorio upstream ni el manifiesto.
