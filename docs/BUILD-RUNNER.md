# Runner de compilación — ANDROID PC

El workflow `.github/workflows/build-android-pc.yml` requiere un runner Linux autohospedado. No utiliza los runners estándar de GitHub.

## Requisitos

- Linux x86_64; recomendado Fedora 45.
- 32 GiB de RAM como mínimo (64 GiB recomendado).
- 200 GB libres como mínimo; el workflow comprueba 180 GB libres al comenzar.
- SSD y conexión estable a Internet.
- GitHub Actions Runner registrado en este repositorio con etiquetas `self-hosted`, `linux`, `x64` y `android-pc-builder`.
- Herramientas: `repo`, Git/LFS, Python 3, OpenJDK 21, Meson, Rust/rustup/cargo, bindgen, cbindgen, grub2-mkimage, sbsign/sbverify, OpenSSL, xorriso, mtools, dosfstools, curl, rpm2cpio y cpio.
- Dependencias de desarrollo de Mesa para Intel: LLVM/Clang 22, libclc y spirv-llvm-translator; configuración Meson de `external/mesa3d` preparada según «Mesa host tools» del README técnico.

## Registrar el runner

1. GitHub → **Settings → Actions → Runners → New self-hosted runner**.
2. Seleccionar Linux x64 y seguir las instrucciones de descarga y configuración que GitHub muestra.
3. Añadir la etiqueta `android-pc-builder`.
4. Instalar el runner como servicio y mantenerlo activo.

No guardar el token temporal de registro en el repositorio ni en un workflow.

## Ejecutar

En **Actions → ANDROID PC — compilación completa → Run workflow**.

El flujo sincroniza LineageOS 24.0 y el manifiesto, sustituyendo el origen del árbol de dispositivo para usar la rama privada `corre00/Android-PC:lineage-24.0`. Después prepara Secure Boot, aplica parches, compila kernel y `systemimage`, genera la ISO y calcula SHA-256. El artefacto queda disponible siete días.

La primera sincronización y compilación pueden tardar muchas horas. El runner conserva fuentes y caché entre ejecuciones.

## Límites

- Las claves Secure Boot se generan localmente en el runner y no se suben al repositorio.
- El workflow no publica releases ni modifica `lineage-24.0`.
- El workflow comprueba que Mesa esté preparada; no inventa ni automatiza una configuración Meson que el README upstream deja dependiente del entorno host.
- Una ejecución correcta no demuestra que la ISO arranque. Antes de publicar una versión hay que probarla en QEMU y en el Mini PC.
