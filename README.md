# DATATYPE.DXF

The DXF drawing format's entry among the Softapps datatypes: a `display.json` that lists "DXF
Datatype" in the OS and opens the CAD editor that implements DXF, by the editor's own published
portal entry (`app: APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/dist/index.html` — the same `app`
EDITORS.CAD.Like.audio declares in its `display.json`). No code, no link into a sibling checkout.

- [Principles](Documentation/🏛Philosophy/PRINCIPLES.md) — what it is for, and where it falls short.
- [Architecture](Documentation/🧩Manual and Artifacts/ARCHITECTURE.md) — how the OS lists it.
- [Delivery](Documentation/🌍Publishing/DELIVERY.md) — the repository, what the images carry, and where it lands.

Check: `bash SRC/check.sh` (the entry is the CAD editor's declared `app` and exists), or
`bash SRC/check.sh http://<bench>:8080` (the portal answers it with 200).

Remote: https://github.com/LikeDotAudio/APK.softapp.DATATYPE.DXF

<!-- wiki:smoke -->
**Smoke test** — ✅ PASS 1/1 since 2026-10-30 13:08 EDT — [results](Documentation/%F0%9F%A7%A9Manual%20and%20Artifacts/SMOKE.md)
<!-- /wiki:smoke -->
