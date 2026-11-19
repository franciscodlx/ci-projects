#!/usr/bin/env bash
# Sincroniza los stubs de callers/<nombre>/.github/workflows/ hacia un repo local.
#
#   scripts/install-callers.sh <nombre> <ruta-al-repo>           # dry-run: muestra qué cambiaría
#   scripts/install-callers.sh <nombre> <ruta-al-repo> --apply   # lo aplica (sin commitear)
#
# Los workflows del repo que no estén en callers/<nombre>/ se BORRAN (eran la versión
# vieja, ahora centralizada). Corre esto solo DESPUÉS de haber pusheado el hub y
# creado el tag v1, o el CI del repo se rompe al no encontrar los reusables.
set -euo pipefail

HUB="$(cd "$(dirname "$0")/.." && pwd)"
NAME="${1:?nombre del caller (ver callers/)}"
REPO="${2:?ruta al repo destino}"
APPLY="${3:-}"

SRC="$HUB/callers/$NAME/.github/workflows"
DST="$REPO/.github/workflows"
[ -d "$SRC" ] || { echo "No existe $SRC" >&2; exit 1; }
git -C "$REPO" rev-parse --git-dir >/dev/null 2>&1 || { echo "$REPO no es un repo git" >&2; exit 1; }

echo "Hub:  $SRC"
echo "Repo: $DST"
echo

shopt -s nullglob
for f in "$DST"/*.yml "$DST"/*.yaml; do
  b="$(basename "$f")"
  [ -f "$SRC/$b" ] || echo "  - borrar   $b"
done
for f in "$SRC"/*.yml; do
  b="$(basename "$f")"
  if [ ! -f "$DST/$b" ]; then echo "  + crear    $b"
  elif ! cmp -s "$f" "$DST/$b"; then echo "  ~ reemplazar $b"
  else echo "  = igual    $b"; fi
done

if [ "$APPLY" != "--apply" ]; then
  echo; echo "(dry-run — agrega --apply para aplicar)"; exit 0
fi

mkdir -p "$DST"
for f in "$DST"/*.yml "$DST"/*.yaml; do
  [ -f "$SRC/$(basename "$f")" ] || rm -- "$f"
done
cp "$SRC"/*.yml "$DST"/
echo; echo "✓ Aplicado. Revisa con: git -C \"$REPO\" status -- .github"
