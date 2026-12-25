# DATATYPE.DXF principles

DATATYPE.DXF exists to give the DXF drawing format a place among the Softapps' datatypes, beside
the wireless CSV, PDF and show-file datatypes, so the OS can list "DXF Datatype" as a thing it
knows how to handle. It holds no code of its own: its manifest names the CAD editor's published
entry, so the DXF handling lives in one place and is referenced here rather than copied or linked.

## The rules it keeps

1. **A datatype names itself.** `display.json:2` gives the name, icon and description the OS lists it by.
2. **One DXF implementation, referenced by its published entry.** `display.json` `app` is the CAD
   editor's own declared `app`; `SRC/check.sh:65` fails when the two differ or the page is gone. No
   symlink and no path into the editor's checkout (the tracked `Code` link was removed 2026-10-30).

## Where it breaks them

- `EDITORS/EDITOR.simulator.SPICE/dxf_io.py` also reads DXF, and this datatype does not reach it.
- The live check needs a bench URL (`bash SRC/check.sh http://<bench>:8080`); `smoke.py` checks only the push.
