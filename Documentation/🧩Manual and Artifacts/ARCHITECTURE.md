# DATATYPE.DXF architecture

## Using it

The OS lists Softapps from `PODS/POD.THIN/OS/system/project-apps.json`, which `walk_project()`
(`PODS/POD.THIN/WEB.OsApi/SRC/server.py:3842`) builds from the checkout. Under Softapps that walker
reads `name`, `icon` and `description` from `display.json` and opens `entry`, or the first entry
file it finds (`APP_ENTRY_MARKERS`, `server.py:3814`); `app` is inert there (`server.py:2758`).
This folder has neither an `entry` nor an entry file, and `Code` is not a directory because its
target is missing, so the walker records "DXF Datatype" as a declared `folder` app with an empty
entry. Opening it shows the folder, not a DXF tool.

There is nothing to run on its own. To work with a DXF, open the CAD editor at
`PODS/POD.THIN/Softapps/EDITORS/EDITORS.CAD.Like.audio`, or use
`EDITORS/EDITOR.simulator.SPICE/convert.py` for a DXF that carries a SPICE deck.

## Parts

| Part | File | What it holds |
| :-- | :-- | :-- |
| Launcher manifest | `display.json` | Name "DXF Datatype", icon, description, `app: index.html` (no such file). |
| Link to the implementation | `Code` | Symbolic link to `../EDITORS.CAD.Like.audio`; dangling. |

## Data flow

1. The OS reads `display.json` when it builds `project-apps.json` and lists the datatype.
2. Nothing else happens. No file is read or written, no bus topic is published or subscribed, and
   no HTTP endpoint is called.
