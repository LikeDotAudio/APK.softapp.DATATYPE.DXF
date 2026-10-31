# DATATYPE.DXF architecture

## Using it

The OS lists Softapps from `PODS/POD.THIN/OS/system/project-apps.json`, which `walk_project()`
(`PODS/POD.THIN/WEB.OsApi/SRC/server.py:3842`) builds from the checkout. Under Softapps that walker
reads `name`, `icon` and `description` from `display.json` and opens `entry`, or the first entry
file it finds (`APP_ENTRY_MARKERS`); `place_app` carries a portal-path `app` (`APK:...`) onto the node and the Launch Pad frames it (`OS.projectAppUrl`).
`display.json` declares no `entry` and `app: APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/dist/index.html`,
the CAD editor's own declared entry (its `display.json` `app`), so the walker records "DXF Datatype" as a
declared app carrying that portal path and opening it frames the CAD editor
(`PODS/POD.THIN/Softapps/EDITORS/EDITORS.CAD.Like.audio`). There is nothing else
to run. For a DXF that carries a SPICE deck, use
`EDITORS/EDITOR.simulator.SPICE/convert.py`.

## Parts

| Part | File | What it holds |
| :-- | :-- | :-- |
| Launcher manifest | `display.json` | Name "DXF Datatype", icon, description, `app` = the CAD editor's declared portal entry `APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/dist/index.html`. |
| Check | `SRC/check.sh` | the `app` equals the CAD editor's `display.json` `app`, the page exists in the checkout, and (with a base URL) the portal answers 200. |

## Data flow

1. The OS reads `display.json` when it builds `project-apps.json` and lists the datatype.
2. Opening it frames the CAD editor at its portal path; this repository adds no
   behaviour of its own: no file, bus topic or HTTP endpoint beyond what the CAD editor uses.
