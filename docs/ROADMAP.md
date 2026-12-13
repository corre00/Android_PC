# Hoja de ruta — ANDROID PC

Este documento separa el trabajo visual del trabajo de integración y validación técnica.

## Estado de partida

- Repositorio privado: `corre00/Android-PC`.
- Rama base técnica conservada: `lineage-24.0`.
- Rama de referencia de esta etapa: `android-pc-identidad-inicial`.
- Identidad del repositorio: ANDROID PC.
- Marca/modelo/fabricante declarados en el producto: ANDROID PC.
- Logotipo SVG y banner SVG incorporados.
- README con presentación propia y documentación técnica heredada preservada.
- No existe todavía una ISO propia compilada y validada a partir de estos cambios.

## Fases

### Fase 1 — Identidad y documentación
- [x] Definir nombre comercial ANDROID PC.
- [x] Crear logotipo vectorial.
- [x] Crear banner del proyecto.
- [x] Incorporar identidad al README.
- [x] Crear guía de marca.
- [x] Definir marca, modelo y fabricante en el archivo de producto.
- [x] Crear una rama privada de referencia de esta etapa.
- [ ] Configurar avatar, descripción y temas del repositorio desde GitHub.
- [ ] Crear una imagen social/portada para GitHub.
- [x] Diseñar un fondo de escritorio original ANDROID PC en SVG.

### Fase 2 — Auditoría de fuentes
- [ ] Revisar el manifiesto completo y los repositorios externos requeridos.
- [ ] Identificar dónde se definen realmente el launcher, los fondos, iconos y recursos de interfaz.
- [ ] Identificar el flujo de arranque: `pc-prepare`, `pc-bootlog` y recursos del framework.
- [ ] Documentar las licencias y procedencia de cada recurso gráfico.

### Fase 3 — Personalización visual del sistema
- [ ] Diseñar fondos de escritorio ANDROID PC.
- [ ] Diseñar iconos y recursos visuales propios.
- [ ] Adaptar el launcher de escritorio sin perder sus funciones de PC.
- [ ] Crear pantalla de preparación y marca de inicio compatibles con el arranque existente.
- [ ] Mantener una vía de recuperación y los recursos originales.

### Fase 4 — Compilación y pruebas
- [ ] Preparar un entorno de compilación compatible con el proyecto completo.
- [ ] Compilar una imagen de prueba.
- [ ] Probar arranque BIOS/UEFI, escritorio, gráficos, audio, red, suspensión y actualización.
- [ ] Probar en hardware real y registrar resultados.
- [ ] Corregir errores antes de etiquetar una versión.

### Fase 5 — Distribución
- [ ] Definir instalador, estructura de ISO y requisitos mínimos.
- [ ] Preparar documentación de instalación y recuperación en español.
- [ ] Publicar una versión experimental solo después de validarla.
- [ ] Reservar la etiqueta estable para una versión probada.

## Reglas de trabajo

1. Mantener `lineage-24.0` como referencia técnica original.
2. Desarrollar cada bloque en ramas descriptivas independientes.
3. No reemplazar recursos de arranque sin verificar su función y formato.
4. No eliminar créditos, licencias ni avisos heredados.
5. No declarar compatibilidad ni estabilidad sin pruebas reproducibles.
