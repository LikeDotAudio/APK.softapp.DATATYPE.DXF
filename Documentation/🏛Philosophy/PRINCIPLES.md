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
   to `../EDITORS.CAD.Like.audio`; this repository carries no second DXF parser.

## Where it breaks them

- **`Code` dangles.** It points at `../EDITORS.CAD.Like.audio`, which resolves to
  `PODS/POD.THIN/Softapps/DATATYPE/EDITORS.CAD.Like.audio`. That folder does not exist; the CAD
  editor is at `PODS/POD.THIN/Softapps/EDITORS/EDITORS.CAD.Like.audio`, which would need
  `../../EDITORS/EDITORS.CAD.Like.audio`. Even corrected, a link to a sibling submodule resolves
  only inside an APK.audio checkout, never in a clone of this repository alone.
- `display.json:5` names `"app": "index.html"`, and there is no `index.html`. Under Softapps the
  launcher ignores `app` anyway and, finding no entry file, lists the folder itself, which has no
  page to show.
- `display.json:4` says "DXF file parsing and storage". Nothing here parses or stores a DXF. The
  DXF code in this tree is the CAD editor's and `EDITORS/EDITOR.simulator.SPICE/dxf_io.py`, and this
  datatype reaches neither.
- There is nothing to test, and no test.
