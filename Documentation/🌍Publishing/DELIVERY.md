# DATATYPE.DXF delivery

- **Repository:** https://github.com/LikeDotAudio/APK.softapp.DATATYPE.DXF (private), a submodule
  of the APK.audio monorepo at `PODS/POD.THIN/Softapps/DATATYPE/DATATYPE.DXF`.
- **Build:** nothing to build.
- **Images:** `PODS/POD.THIN/WEB.Frontend-Assets/Docker/Dockerfile` copies the whole
  `PODS/POD.THIN/Softapps` tree to `/srv/www/Softapps` (web-static). `display.json`, the wiki and
  the `Code` symlink land there; the symlink dangles in the image as it does in the checkout.
  `PODS/POD.THICK/NODE.BareMetal/Docker/Dockerfile` also copies the Softapps tree into its build
  stage, for another crate, and does not serve it. Storage-Portal (`DATABASE.server.SQL`, :8080) no
  longer carries a copy: its nginx proxies `/APK:Softapps/` and `/Softapps/` to web-static
  (PLAN-3421.01, `PODS/POD.database/DATABASE.server.SQL/Docker/Dockerfile:35`).
- **Where it lands:** `/APK:Softapps/DATATYPE/DATATYPE.DXF/` on web-static, and the same path
  through :8080. Only `display.json` and the wiki are readable there.
- **After an edit:** run `PODS/POD.manager/MANAGER.Docktor/K8/up-stack.sh WEB.Frontend-Assets`.
  A `DATABASE.server.SQL` rebuild is no longer needed for Softapps since PLAN-3421.01. Commit in
  this repository, then bump the submodule pointer in APK.audio.
