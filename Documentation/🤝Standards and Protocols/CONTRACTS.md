# Contracts: DATATYPE.DXF

## Launcher manifest, `display.json`

| Field | Value | Kept by |
|---|---|---|
| `name`, `icon` | `DXF Datatype`, a ruler | `display.json:2` |
| `app` | `APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/dist/index.html`, the CAD editor's own entry | `display.json:5` |
| `tech` | `web` | `display.json:6` |

The OS builds its tile list from `display.json` with `walk_project()` in `PODS/POD.THIN/WEB.OsApi/SRC/osapi/apps.py`. A portal path in `app` is placed on the node and framed.

## `SRC/check.sh`

| Call | Checks | Kept by |
|---|---|---|
| `bash SRC/check.sh` | `app` equals the CAD editor's `app`; the page exists | `SRC/check.sh:65` |
| `bash SRC/check.sh <base-url>` | also that the portal answers HTTP 200 | `SRC/check.sh:75` |

A lone clone, without the CAD editor beside it, prints `skip` (`SRC/check.sh:71`). Errors use the shared problem codes `file_unreadable`, `bad_json`, `bad_input` and `fetch_failed` (ROAD-3522, `SRC/check.sh:13`).

## Outside standard

DXF, the Autodesk drawing exchange format. The reader and writer live in the CAD editor, not here.

## Command line and output of `SRC/check.sh`

| Item | Contract | Kept by |
|---|---|---|
| Argument 1 (optional) | portal base URL; a trailing `/` is removed | `SRC/check.sh:73` |
| Exit status | 0 when every check that ran passed; 1 on a failure | `SRC/check.sh:62` |
| Output lines | `ok: ...` and `skip: ...` on stdout; `FAIL: ...` for a failure | `SRC/check.sh:69` |
| Shared problem text | imports `apkaudio_contracts.problems` (installed, or found under a parent `contracts/python`); without it, prints a short line with the code | `SRC/check.sh:18` |

## Audit coverage

Audit of 2026-12-24. Read: `SRC/check.sh`, `display.json`, `README.md`. These are all the first-party files of this repository outside `Documentation/`.
