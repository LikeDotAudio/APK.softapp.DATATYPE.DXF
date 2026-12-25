# Development ideas: DATATYPE.DXF

Planned work lives in the APK.audio roadmap. These are directions that the code shows.

## A datatype as a named pointer
A format can have a tile and no code. The tile says "DXF" and opens the editor that handles it (`display.json:5`). Other formats can use the same shape without a second reader.

## Check the pointer, not the tool
The check fails when the two manifests drift (`SRC/check.sh:66`). The editor tests its own DXF code. This repository only proves that its tile still leads there.

## A second DXF reader exists
The SPICE tool reads and writes DXF with its own layers. The tile does not reach it. The code keeps them apart, because a netlist deck and a drawing are different things.
