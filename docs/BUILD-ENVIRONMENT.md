# Preparación del entorno de compilación

## Estado

Documento de preparación. No significa que el entorno esté instalado ni que se haya generado una imagen.

## Requisitos identificados en la documentación técnica

- Sistema anfitrión Linux.
- Fuentes Android 17 / LineageOS 24.0 sincronizadas con Repo y Git LFS.
- Herramientas AOSP y herramientas de creación de ISO: `grub2-mkimage`, `sbsign`, `sbverify`, `openssl`, `xorriso`, `mtools`, `dosfstools`, `curl`, `rpm2cpio` y `cpio`.
- Para las herramientas de compilación de Mesa en Fedora 45: paquetes de desarrollo LLVM 22, Clang 22, libclc 22, traductor SPIR-V de LLVM y sus herramientas de desarrollo.
- Rust y herramientas auxiliares para NVK: objetivos `x86_64-linux-android` e `i686-linux-android`, además de `bindgen-cli` y `cbindgen`.
- Firmware, kernel, shim y dependencias externas descargadas según los scripts del árbol de dispositivo.

La documentación de origen advierte que en máquinas con 32 GB de RAM Soong puede necesitar zram amplia y límites de memoria/GC específicos. No se fija aquí un mínimo universal porque depende de la configuración y del objetivo de compilación.

## Claves

Las claves de Secure Boot y de firma de Chromium deben generarse y conservarse fuera del árbol Git. No se deben subir al repositorio ni compartir en artefactos públicos. La pérdida de la clave de firma de Chromium impediría actualizar instalaciones que usen esa misma firma.

## Preparación de la localización ANDROID PC

Antes de ejecutar `lunch` y la compilación, desde la raíz del árbol Android:

```sh
bash device/pc/pc_x86_64/localization/apply-localization.sh
```

El script copia las traducciones es-ES mantenidas en este repositorio a los overlays de Launcher3, PcDiagnostics, PcFiles, PcInstaller, PcLogin, PcTaskManager, Settings y SystemUI. El producto incluye esa carpeta mediante `PRODUCT_PACKAGE_OVERLAYS`. Los recursos originales de los proyectos upstream no se sobrescriben.

La preparación de overlays no demuestra por sí sola que todas las cadenas visibles estén traducidas; eso requiere compilar y revisar el sistema en ejecución.

## Secuencia de compilación documentada

Desde la raíz del árbol de fuentes, una vez sincronizado y preparado:

```sh
device/pc/pc_x86_64/secureboot/make_keys.sh
device/pc/pc_x86_64/secureboot/fetch_shim.sh
# Preparar las herramientas host de Mesa y Rust según la documentación.
device/pc/pc_x86_64/kernel/stage_firmware.sh
device/pc/pc_x86_64/kernel/build_kernel.sh
source build/envsetup.sh
lunch lineage_pc_x86_64-cp2a-userdebug
m systemimage
python3 device/pc/pc_x86_64/iso/build_iso.py out/lineage-pc.iso
```

La secuencia es una referencia del README técnico heredado. Deben revisarse los scripts y sus dependencias antes de ejecutarla en un equipo concreto.

## Validación antes de distribuir

1. Confirmar que la sincronización de todos los repositorios termina sin errores.
2. Aplicar los parches documentados del árbol de dispositivo.
3. Confirmar que kernel, firmware, shim y claves están preparados.
4. Generar la imagen del sistema y la ISO.
5. Verificar el arranque en UEFI y BIOS cuando corresponda.
6. Probar escritorio, idioma, gráficos, sonido, red, suspensión, instalador y actualización.
7. Publicar el artefacto solo si el proceso termina correctamente; etiquetarlo como experimental hasta completar pruebas en hardware real.

## Limitación actual

La integración GitHub disponible permite modificar el código y la documentación, pero no proporciona una máquina Linux de compilación ni una ejecución de GitHub Actions configurada para este árbol. Por tanto, desde esta integración no se puede afirmar que exista una ISO compilada.
