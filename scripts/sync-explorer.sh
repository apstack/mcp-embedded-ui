#!/usr/bin/env bash
# Synchronize the explorer embedded in each independently packaged SDK.
set -euo pipefail

case "${1-}" in
  '') check=false ;;
  --check) check=true ;;
  *) echo "Usage: $0 [--check]" >&2; exit 2 ;;
esac
if [ "$#" -gt 1 ]; then
  echo "Usage: $0 [--check]" >&2
  exit 2
fi

cd "$(dirname "${BASH_SOURCE[0]}")/.."
source=docs/explorer.html
targets=(
  python/src/mcp_embedded_ui/explorer.html
  typescript/src/explorer.html
  rust/src/explorer.html
)

if [ ! -f "$source" ]; then
  echo "Missing source template: $source" >&2
  exit 1
fi

status=0
for target in "${targets[@]}"; do
  if cmp -s "$source" "$target"; then
    continue
  fi
  if "$check"; then
    echo "$target is missing or differs from $source; run make sync-html" >&2
    status=1
  else
    cp "$source" "$target"
    echo "Updated $target"
  fi
done
exit "$status"
