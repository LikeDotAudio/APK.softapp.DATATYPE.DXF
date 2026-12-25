# Operator manual: DXF Datatype

## Purpose

This repository gives the DXF drawing format a tile in APK.audio. The tile opens the CAD editor, which reads and writes DXF. The repository has no code of its own.

![The CAD editor page that the tile opens](../📸Shots/dxf-opens-cad.png)

Figure 1. The CAD editor page that the tile opens, shown from its published build.

## Before you start

- The APK.audio portal must serve the Softapps folder.
- The CAD editor must have a published build in its `dist` folder.

## Open the tool

1. Open the tile **DXF Datatype** in APK.audio.
2. Wait for the CAD editor page.
3. Close the welcome dialog if it shows.

## Open a DXF file

1. In the CAD editor, select **File**, then **Open**.
2. Select your `.dxf` file.
3. Read the drawing. The editor uses the units of the file. It uses millimetres when the file names none.

## Check the tile

1. Run `bash SRC/check.sh` from the repository root.
2. To also test a running portal, run `bash SRC/check.sh http://<bench>:8080`.

## Troubleshooting

| Problem | Cause | Action |
|---|---|---|
| The check says the app is not the CAD editor app. | The two `display.json` files differ. | Copy the `app` value from the CAD editor. |
| The check says the page is missing. | The CAD editor has no build. | Build the CAD editor. |
| The check says no answer. | The portal is down. | Start the portal on port 8080. |
| The tile shows a blank page. | The portal does not serve the build. | Check the CAD editor build. |

## Limits

- The repository does not read DXF itself.
- The SPICE converter reads a DXF that carries a SPICE deck. This tile does not read it.
