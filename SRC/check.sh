#!/usr/bin/env bash
# Part of the APK.audio project — http://APK.audio — made by Anthony Kuzub
# MIT Licence. Free, for everyone, for ever. Full text in LICENSE at the root.
# The one thing this datatype promises: the page its tile opens exists.
#   bash SRC/check.sh                      # in the APK.audio checkout
#   bash SRC/check.sh http://<bench>:8080  # and the portal answers it with 200
# 1. display.json `app` is the CAD editor's own published entry — the `app` in
#    EDITORS.CAD.Like.audio/display.json — not a path into its build folder.
# 2. In a checkout, that page is on disk (a moved or renamed CAD build fails here).
# 3. With a base URL, the portal serves it: HTTP 200.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
ours=$(python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["app"])' "$here/display.json")
cad="$here/../../EDITORS/EDITORS.CAD.Like.audio"
if [ -f "$cad/display.json" ]; then
  theirs=$(python3 -c 'import json,sys;print(json.load(open(sys.argv[1]))["app"])' "$cad/display.json")
  [ "$ours" = "$theirs" ] || { echo "FAIL: display.json app $ours is not the CAD editor's declared app $theirs"; exit 1; }
  page="$cad/${theirs#APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/}"
  [ -f "$page" ] || { echo "FAIL: $page is missing in the checkout"; exit 1; }
  echo "ok: $ours is the CAD editor's entry and exists"
else
  echo "skip: EDITORS.CAD.Like.audio is not beside this repository (a lone clone)"
fi
if [ $# -ge 1 ]; then
  url="${1%/}/${ours}"
  code=$(curl -s -o /dev/null -w '%{http_code}' "$url")
  [ "$code" = 200 ] || { echo "FAIL: $url answered $code"; exit 1; }
  echo "ok: $url answered 200"
fi
