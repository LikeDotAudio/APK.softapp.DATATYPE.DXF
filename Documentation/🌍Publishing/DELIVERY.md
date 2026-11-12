# DATATYPE.DXF delivery

- **Repository:** https://github.com/LikeDotAudio/APK.softapp.DATATYPE.DXF (private), a submodule
  of the APK.audio monorepo at `PODS/POD.THIN/Softapps/DATATYPE/DATATYPE.DXF`.
- **Build:** nothing to build.
- **Images:** `PODS/POD.THIN/WEB.Frontend-Assets/Docker/Dockerfile` copies the whole
  `PODS/POD.THIN/Softapps` tree to `/srv/www/Softapps` (web-static). `display.json` and the wiki
  land there; the CAD editor it opens lands at `/srv/www/Softapps/EDITORS/EDITORS.CAD.Like.audio`.
  `PODS/POD.THICK/NODE.BareMetal/Docker/Dockerfile` also copies the Softapps tree into its build
  stage, for another crate, and does not serve it. Storage-Portal (`DATABASE.server.SQL`, :8080) no
  longer carries a copy: its nginx proxies `/APK:Softapps/` and `/Softapps/` to web-static
  (PLAN-3421.01, `PODS/POD.database/DATABASE.server.SQL/Docker/Dockerfile:35`).
- **Where it lands:** `/APK:Softapps/DATATYPE/DATATYPE.DXF/` on web-static, and the same path
  through :8080. The tile opens `/APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/dist/index.html`.
- **Tested:** `bash SRC/check.sh` (ok 2026-10-30); with a bench URL it also asserts HTTP 200.
- **After an edit:** run `PODS/POD.manager/MANAGER.Docktor/K8/up-stack.sh WEB.Frontend-Assets`.
  A `DATABASE.server.SQL` rebuild is no longer needed for Softapps since PLAN-3421.01. Commit in
  this repository, then bump the submodule pointer in APK.audio.

## Delivered 2026-11-04

From this repository's own commits (the commit message is the record):

- fix(DATATYPE.DXF): a common mistake prints what to do, not a traceback (ROAD-3522) (`863b650`)

## Delivered from the 2026-10-30 audit

- **No symlink into a sibling repo** — the tracked `Code -> ../../EDITORS/EDITORS.CAD.Like.audio` link is deleted; `display.json` `app` is the CAD editor's portal path `APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/dist/index.html` (no `entry`), so the tile opens the editor through the portal. The OS's generated `project-apps.json` picks it up on its next regeneration (root, handoff filed).
- **A check that the target exists** — `SRC/check.sh`: the `app` equals the CAD editor's own `display.json` `app`, the page exists in the checkout, and with a bench URL the portal answers 200. Verified: ok.
- **The CAD editor's stable entry** — EDITORS.CAD.Like.audio already declares `app: APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/dist/index.html` in its own `display.json`; this datatype references exactly that, and the check fails if they drift.
- **WS-07 accent (from the SDK/contracts audit)** — the matches were in the CAD editor's source, reached only through the removed `Code` link; this repository carries no code. The CAD editor fixed its own (EDITORS.CAD.Like.audio `1ccb26f`, "the accent is never spelled in src/").

## Releases
- **Released `2.0.0`, tag `v2.0.0`** (2026-11-01, ROAD-3452, the owner's V2) — no SDK pin; every manifest says 2.0.0; GitHub release `v2.0.0`.
