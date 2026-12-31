# Previewing a release locally

Anyone with a clone of this repo, `bash`, and `python3` can preview a release
exactly as GitHub Pages will serve it, without publishing anything.

```bash
scripts/preview.sh                          # newest dated release, port 8000
scripts/preview.sh 20261214-six-initiatives # a specific release
scripts/preview.sh 20261214-six-initiatives 8080
```

Open http://127.0.0.1:8000/ (or the port you chose). Press Ctrl+C to stop.
The script serves from a temporary folder and removes it when it stops.

## What it does

`scripts/preview.sh` calls `scripts/stage-release.sh`, the same script the
Pages workflow uses. It copies only the publishable files (`index.html`, the
CSS and JS, and `assets/`) from `website-releases/<release>/source/`, then
fails if any file the page references is missing. The page is served from the
root of the host because its links are root-absolute (`/assets/...`).

The `Dockerfile`, `nginx.conf` and README in a release are not part of the
preview or the Pages deploy.

## Differences from the live site

- No nginx response headers (for example no-store on CSS and JS).
- No `/meet/` calendar path.
- Served over `http://` on `127.0.0.1` only. It is not reachable from other
  machines.

## Only want to check a release builds?

```bash
scripts/stage-release.sh <release> /tmp/site-check
```

Pull requests that touch `website-releases/` run the same check in CI.
