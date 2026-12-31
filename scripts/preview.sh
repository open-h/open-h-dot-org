#!/usr/bin/env bash
# Preview a release locally, served from the root of http://127.0.0.1:<port>/
# as it will be on GitHub Pages. Needs only bash and python3.
#
# Usage: scripts/preview.sh [release] [port]
#   release  folder under website-releases/ (default: newest dated release)
#   port     local port (default: 8000)
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
release="${1:-}"
port="${2:-8000}"

if [ -z "$release" ]; then
  release="$(ls "$root/website-releases" | grep -E '^[0-9]{8}-' | sort | tail -n 1)"
  [ -n "$release" ] || { echo "No dated release found in website-releases/" >&2; exit 1; }
fi

out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT

"$root/scripts/stage-release.sh" "$release" "$out"
echo "Previewing $release at http://127.0.0.1:$port/  (Ctrl+C to stop)"
python3 -I -m http.server "$port" --bind 127.0.0.1 --directory "$out"
