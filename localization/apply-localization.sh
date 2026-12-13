#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OVERLAY_ROOT="$ROOT/overlay"

# Recursos es-ES adicionales para las aplicaciones PC y SystemUI.
declare -A TARGETS=(
  [Launcher3]="packages/apps/Launcher3"
  [PcDiagnostics]="packages/apps/PcDiagnostics"
  [PcFiles]="packages/apps/PcFiles"
  [PcInstaller]="packages/apps/PcInstaller"
  [PcLogin]="packages/apps/PcLogin"
  [PcTaskManager]="packages/apps/PcTaskManager"
  [Settings]="packages/apps/Settings"
  [SystemUI]="packages/SystemUI"
)

for app in "${!TARGETS[@]}"; do
  source_dir="$ROOT/localization/pc-apps/$app/res/values-es-rES"
  target_dir="$OVERLAY_ROOT/${TARGETS[$app]}/res/values-es-rES"
  if [[ -d "$source_dir" ]]; then
    mkdir -p "$target_dir"
    cp -a "$source_dir/." "$target_dir/"
    printf 'Aplicado: %s\n' "$app"
  fi
done

echo "Recursos es-ES preparados en: $OVERLAY_ROOT"
