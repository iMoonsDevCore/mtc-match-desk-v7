#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
APP="${1:-$HERE/app}"
PORT="${PORT:-8888}"
if [[ ! -f "$APP/.next/BUILD_ID" ]]; then echo "No hay compilación en $APP. Ejecuta bash instalar.sh primero." >&2; exit 1; fi
cd "$APP"
export NEXT_TELEMETRY_DISABLED=1
printf '\nAbre en el navegador: http://127.0.0.1:%s/es-ES\n' "$PORT"
printf 'Mantén esta terminal abierta mientras juegas. Ctrl+C para detener.\n\n'
exec node node_modules/next/dist/bin/next start --hostname 127.0.0.1 --port "$PORT"
