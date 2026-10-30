# DATATYPE.DXF principles

DATATYPE.DXF exists to give the DXF drawing format a place among the Softapps' datatypes, beside
the wireless CSV, PDF and show-file datatypes, so the OS can list "DXF Datatype" as a thing it
knows how to handle. It holds no code of its own. Its one content besides the manifest is a
symbolic link, `Code`, meant to point at the CAD editor that actually reads and writes DXF, so the
DXF handling lives in one place and is linked here rather than copied.

## The rules it keeps

1. **A datatype names itself.** `display.json:2`-`display.json:4` give the name, icon and
   description the OS lists it by.
2. **One DXF implementation, linked, not copied.** `Code` is a symbolic link (git mode `120000`)
   to `../../EDITORS/EDITORS.CAD.Like.audio`; this repository carries no second DXF parser.

## Where it breaks them

- **`Code` resolves only inside APK.audio.** It points at `../../EDITORS/EDITORS.CAD.Like.audio`
  (until 2026-10-30 it pointed at `../EDITORS.CAD.Like.audio`, which did not exist). A link to a
  sibling submodule resolves only inside an APK.audio checkout or the web-static image, never in a
  clone of this repository alone.
- `EDITORS/EDITOR.simulator.SPICE/dxf_io.py` also reads DXF, and this datatype does not reach it.
- There is nothing to test, and no test.
