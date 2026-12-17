#!/usr/bin/env bash
set -euo pipefail
HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DEST="${1:-$HERE/app}"
REV='8c83e028b4362f0f31d0ef60b1c295dd9634bf1f'
for cmd in git node npm; do command -v "$cmd" >/dev/null || { echo "Falta $cmd. Instala Node.js 22+, npm y Git." >&2; exit 1; }; done
node -e 'if (+process.versions.node.split(".")[0]<22) { console.error("Se necesita Node.js 22 o posterior."); process.exit(1) }'
if [[ -e "$DEST" ]]; then echo "Ya existe $DEST. No se sobrescribirá. Usa otra ruta o inicia la instalación existente." >&2; exit 1; fi
mkdir -p -- "$(dirname -- "$DEST")"
DEST="$(cd -- "$(dirname -- "$DEST")" && pwd)/$(basename -- "$DEST")"
WORK="$(mktemp -d "$(dirname -- "$DEST")/.mtc-build.XXXXXX")"
trap 'rm -rf -- "$WORK"' EXIT
export GIT_LFS_SKIP_SMUDGE=1 NEXT_TELEMETRY_DISABLED=1
printf '\n[1/4] Descargando versión original de MTC…\n'
git init -q "$WORK/source"
git -C "$WORK/source" remote add origin https://github.com/grand-hawk/artillery-calculator.git
git -C "$WORK/source" config remote.origin.promisor true
git -C "$WORK/source" config remote.origin.partialclonefilter blob:none
git -C "$WORK/source" sparse-checkout init --cone
git -C "$WORK/source" sparse-checkout set packages/mtc-artillery
git -C "$WORK/source" -c protocol.version=2 fetch --depth=1 --filter=blob:none origin "$REV"
git -C "$WORK/source" checkout --detach FETCH_HEAD
[[ "$(git -C "$WORK/source" rev-parse HEAD)" == "$REV" ]] || { echo 'La revisión no coincide.' >&2; exit 1; }
printf '\n[2/4] Instalando la interfaz Match Desk…\n'
cp -a "$WORK/source/packages/mtc-artillery" "$WORK/app"
cp "$WORK/source/LICENSE.md" "$WORK/app/LICENSE.md"
cp "$HERE/patch/Desktop.tsx" "$WORK/app/src/views/Desktop.tsx"
printf '%s\n' "$REV" > "$WORK/app/MTC-UPSTREAM-REVISION"
printf '\n[3/4] Instalando dependencias…\n'
cd "$WORK/app"
if command -v pnpm >/dev/null && [[ "$(pnpm --version)" == 10.* ]]; then PM=(pnpm); else PM=(npm exec --yes --package=pnpm@10 -- pnpm); fi
"${PM[@]}" install --frozen-lockfile
printf '\n[4/4] Compilando la aplicación con los datos de MTC…\n'
"${PM[@]}" run next:build
# Only publish a successfully built application. The installed tree stays intact on failure.
cd "$HERE"
[[ ! -e "$DEST" ]] || { echo 'La ruta de instalación apareció durante la compilación; no se sobrescribirá.' >&2; exit 1; }
mv -- "$WORK/app" "$DEST"
printf '\nInstalación terminada: %s\n' "$DEST"
printf 'Iniciar: bash %q %q\n' "$HERE/iniciar.sh" "$DEST"
