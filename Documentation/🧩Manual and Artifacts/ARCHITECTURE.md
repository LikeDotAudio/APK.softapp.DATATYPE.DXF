# DATATYPE.DXF architecture

## Using it

The OS lists Softapps from `PODS/POD.THIN/OS/system/project-apps.json`, which `walk_project()`
(`PODS/POD.THIN/WEB.OsApi/SRC/server.py:3842`) builds from the checkout. Under Softapps that walker
reads `name`, `icon` and `description` from `display.json` and opens `entry`, or the first entry
file it finds (`APP_ENTRY_MARKERS`); `place_app` carries a portal-path `app` (`APK:...`) onto the node and the Launch Pad frames it (`OS.projectAppUrl`).
`display.json` declares `entry: Code/dist/index.html`, the CAD editor's committed build reached
through the `Code` link, so the walker records "DXF Datatype" as a `web` app and opening it opens
the CAD editor (`PODS/POD.THIN/Softapps/EDITORS/EDITORS.CAD.Like.audio`). There is nothing else
to run. For a DXF that carries a SPICE deck, use
`EDITORS/EDITOR.simulator.SPICE/convert.py` for a DXF that carries a SPICE deck.

## Parts

| Part | File | What it holds |
| :-- | :-- | :-- |
| Launcher manifest | `display.json` | Name "DXF Datatype", icon, description, `entry` `Code/dist/index.html`, `app` its portal path `APK:Softapps/DATATYPE/DATATYPE.DXF/Code/dist/index.html`. |
| Link to the implementation | `Code` | Symbolic link to `../../EDITORS/EDITORS.CAD.Like.audio`. |

## Data flow

1. The OS reads `display.json` when it builds `project-apps.json` and lists the datatype.
2. Opening it loads the CAD editor through `Code`; this repository adds no
   behaviour of its own: no file, bus topic or HTTP endpoint beyond what the CAD editor uses.
