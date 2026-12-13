# Personalización visual del arranque — ANDROID PC

## Cambio realizado en esta rama

Se ha adaptado la paleta de color de `bootlog/prepare_scene.cpp`, que dibuja la pantalla de preparación inicial antes de que arranque SurfaceFlinger.

| Elemento | Paleta anterior | Paleta ANDROID PC |
|---|---|---|
| Fondo superior | Morado oscuro | Azul marino |
| Fondo inferior | Violeta casi negro | Negro azulado |
| Resplandor | Violeta | Azul eléctrico |
| Anillo animado | Morado → naranja | Cian → verde lima |
| Pista del anillo | Violeta oscuro | Azul petróleo |

El cambio afecta únicamente a constantes de color del renderizador de la escena. No altera el flujo de arranque, DRM, el kernel, los controladores ni los estados de preparación.

## Recursos que siguen pendientes

- `bootlog/prepare/art.png`: ilustración usada durante la preparación. El generador indica que procede de `packages/apps/PcInstaller/art/installer-capybara.png`; antes de sustituirla hay que revisar su procedencia y licencia.
- `bootlog/prepare/title-*.png`, `note-*.png` y `*-*.png`: textos rasterizados generados por `bootlog/prepare/make_assets.py` para inglés, portugués y español.
- `bootlog/logo.png`: recurso del componente `pc-bootlog`, independiente de la escena de preparación.
- `bootlog/font/*.png`: tiras de glifos del registro; no deben sustituirse sin regenerarlas y probar la legibilidad.

## Cómo se generan los textos

El script `bootlog/prepare/make_assets.py` genera los PNG a partir de las cadenas definidas en el propio script y de la fuente Roboto del árbol completo de Android. Si se cambia una cadena o su color, hay que regenerar los PNG con Pillow desde el árbol de fuentes sincronizado.

## Validación requerida

Este cambio todavía no se ha compilado ni probado. Antes de integrarlo en la rama principal hay que:

1. Compilar el módulo que contiene `pc-prepare`.
2. Arrancar en QEMU/UEFI y en al menos un PC físico.
3. Verificar que la pantalla de preparación se dibuja en todos los monitores detectados.
4. Comprobar contraste, legibilidad de textos y registro de arranque.
5. Confirmar que el inicio normal y las actualizaciones siguen funcionando.
