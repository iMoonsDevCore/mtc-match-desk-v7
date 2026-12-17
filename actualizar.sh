#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
APP="${1:-$HERE/../mtc-match-desk-v6/app}"
[[ -f "$APP/package.json" && -f "$APP/src/views/Desktop.tsx" && -f "$APP/MTC-UPSTREAM-REVISION" ]] || { echo 'Indica la carpeta app de tu instalación v6.' >&2; exit 1; }
APP="$(cd -- "$APP" && pwd)"
[[ "$(cat "$APP/MTC-UPSTREAM-REVISION")" == '8c83e028b4362f0f31d0ef60b1c295dd9634bf1f' ]] || { echo 'La revisión del motor no coincide; actualización cancelada.' >&2; exit 1; }
[[ -d "$APP/node_modules" ]] || { echo 'No se encontraron las dependencias instaladas.' >&2; exit 1; }
BACKUP="$(mktemp -d "$(dirname -- "$APP")/.md7-backup.XXXXXX")"
cp "$APP/src/views/Desktop.tsx" "$BACKUP/Desktop.tsx"
if [[ -d "$APP/.next" ]]; then mv "$APP/.next" "$BACKUP/next"; fi
restore(){ cp "$BACKUP/Desktop.tsx" "$APP/src/views/Desktop.tsx"; rm -rf -- "$APP/.next"; if [[ -d "$BACKUP/next" ]]; then mv "$BACKUP/next" "$APP/.next"; fi; echo "Se restauró v6: $BACKUP" >&2; }
trap 'restore' ERR
trap 'restore; exit 130' INT TERM
cp "$HERE/patch/Desktop.tsx" "$APP/src/views/Desktop.tsx"
cd "$APP"
export NEXT_TELEMETRY_DISABLED=1
node node_modules/next/dist/bin/next build
trap - ERR INT TERM
printf '\nV7 compilada. Copia anterior: %s\n' "$BACKUP"
printf 'Inicia desde v6 con bash iniciar.sh o usa bash %q %q\n' "$HERE/iniciar.sh" "$APP"
