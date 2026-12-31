#!/usr/bin/env bash
# Stage the publishable files of a release into an output folder and check that
# every file the page references exists. Used by the Pages workflow and by
# scripts/preview.sh so both build the site the same way.
#
# Usage: scripts/stage-release.sh <release> <output-dir>
set -euo pipefail

release="${1:-}"
out="${2:-}"
[ -n "$release" ] && [ -n "$out" ] || { echo "Usage: $0 <release> <output-dir>" >&2; exit 2; }

case "$release" in
  *[!A-Za-z0-9._-]*) echo "Invalid release name: $release" >&2; exit 1 ;;
esac

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
src="$root/website-releases/$release/source"
[ -f "$src/index.html" ] || { echo "No index.html in website-releases/$release/source" >&2; exit 1; }

rm -rf "$out"
mkdir -p "$out"
cp "$src"/index.html "$out"/
cp "$src"/*.css "$src"/*.js "$out"/
cp -R "$src"/assets "$out"/assets

missing=0
for ref in $(grep -oE '(src|href)="/[^"/][^"]*"' "$out/index.html" | sed -E 's/^(src|href)="//; s/"$//'); do
  if [ ! -f "$out$ref" ]; then echo "Missing: $ref" >&2; missing=1; fi
done
[ "$missing" -eq 0 ] || exit 1
echo "Staged release $release in $out; all referenced files present"
