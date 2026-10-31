# 🔍 Architecture audit — DATATYPE.DXF (2026-10-30)

Audited against the APK.audio multi-repo architecture standard: coupling, boundaries, duplication, contracts.
← [Audits](INDEX.md) · Improvements: [🛣Roadmap/IMPROVEMENTS.md](../%F0%9F%9B%A3Roadmap/IMPROVEMENTS.md)

## Bounded context
The DXF format's entry in the Softapps datatype catalogue: a Launch Pad manifest ("DXF Datatype") that opens the CAD editor. No code of its own; two meaningful files (`display.json`, the tracked symlink `Code`). Sampled: every tracked file (14).

## Context map
| Talks to | How (topic / endpoint / file / import) | Relationship |
|---|---|---|
| EDITORS.CAD.Like.audio | `display.json` `app` = the editor's own declared portal entry; `SRC/check.sh` holds the two equal | Conformist, by published entry |
| APK:OS Launch Pad (WEB.OsApi `walk_project()`) | `display.json` (`app`, `tech: web`) | Conformist (manifest schema) |
| EDITOR.simulator.SPICE | doc pointer for DXF files carrying a SPICE deck | none in code |

## Scorecard
| Category | Score (0–3) | Finding |
|---|---|---|
| Coupling & Cohesion | 3 | No symlink; the manifest names the CAD editor's published entry |
| Boundary Integrity | 2 | No translation layer — by nature a pointer to the editor |
| Duplication Control | 3 | Carries no copy of the CAD editor or DXF code |
| Testing & Contracts | 3 | `SRC/check.sh` fails when the entry drifts or disappears (and on a non-200 with a bench URL) |
| Change management | 2 | Small and documented; follows the editor's declared entry rather than a version |
Score key: 3 meets the standard · 2 minor gaps · 1 significant gaps · 0 absent / violated.

## Findings
1. **Good — honest about having no code.** ARCHITECTURE states it adds no behaviour, topic or endpoint.
2. **Good — a pointer by published entry.** `display.json` `app` equals EDITORS.CAD.Like.audio's `display.json` `app`; `SRC/check.sh` holds it.
