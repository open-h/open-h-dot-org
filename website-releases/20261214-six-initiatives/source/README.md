# Open-H public website

Standalone static source for https://www.open-h.org/. Six initiatives:
Open-H-Embodiment, Open-H-Endoluminal, Open-H-RF, Open-H-4DPhysio,
Open-H-Hospital and Open-H-MRD. No application checkout, credentials or model
is required to build this site.

## Changes since 20261019-hospital-release

This release merges the Brev release lineage with the local-failover lineage
that has served www.open-h.org from the office machine since the 2026-10-19
Brev outage (deployed via Cloudflare tunnel `open-h-website-local`).

- Adds the Open-H-MRD initiative card (sixth initiative) and renames
  Open-H-4D to Open-H-4DPhysio with its new header and README-derived copy.
- Marks Open-H-RF as a public dataset, adds its Hugging Face dataset link
  (nvidia/Open-H-RF), and keeps the project-website link from 20261019.
- Flags Open-H-Embodiment v2 as in progress alongside its public-dataset badge.
- Marks the Endoluminal and Hospital repositories public (links no longer say
  private; access notes removed).
- Replaces the placeholder sixth card from 20261019 with the MRD card; the
  initiative grid is a uniform three-column desktop layout (3x2), two columns
  on tablets (RF and MRD span full width), one on phones.
- The Nginx configuration is identical to 20261019-hospital-release, including
  the /meet/ calendar proxy used by the Brev deployment. On hosts without the
  `open_h_calendar` container, /meet/ returns an upstream error; all other
  paths are unaffected.

## Preview and checks

From this directory: `python3 -m http.server 18080 --bind 127.0.0.1`, then open
http://localhost:18080. Stop with Ctrl-C. Container build, with the pinned base
already available: `docker build --pull=false --network=none -t open-h/site:dev .`.
Preview: `docker run --rm -p 127.0.0.1:18080:8080 open-h/site:dev`.

## Deployment state

As of 2026-12-14, www.open-h.org is served from the office machine (temporary
Brev-outage failover; rollback notes live in the annotation-platform repo under
`dev_updates/20261019_154500_local_website_failover.md`). When Brev deployment
resumes, follow the Brev procedure in the 20261019-hospital-release README,
staging this release folder and image `open-h/site:20261214-six-initiatives`.

## Asset provenance

- `assets/open-h-4dphysio-header.jpg`: from the public open-h/open-h-4dphysio
  repository (`assets/open-h-4dphysio-header.png`), converted to JPEG and
  downscaled from 1748x900 to 1200x618 for the card.
- `assets/open-h-mrd-header.png`: Open-H-MRD banner supplied by the project
  owner for the 2026-12-09 local update; matches the banner in the public
  open-h/open-h-mrd repository.
- `assets/open-h-hospital-header.jpg`: Open-H-Hospital banner supplied by the
  project owner for the 2026-10-19 local update, trimmed of its transparent
  border and downscaled from 4440x1560 PNG to 2200x760 JPEG.
- `assets/open-h-rf-header.jpg`: carried from 20261019-hospital-release
  (replacement RF header supplied for that release). The superseded
  `openh-rf-header.jpg` is no longer included.
- `assets/open-h-header.jpg`: public open-h/open-h-embodiment repository.
- `assets/endoluminal-robot.jpg`: Figure 2 from Morino et al., "Initial
  clinical experience with a novel flexible endoscopic robot for transanal
  surgery," CC BY 4.0. Visible source/license attribution remains on the card.
- `assets/open-h-logo.jpg`: existing Open-H brand asset, byte-identical to the
  copy in 20261019-hospital-release.
