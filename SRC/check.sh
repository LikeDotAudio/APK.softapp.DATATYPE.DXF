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
# A display.json that is missing or does not parse, or a portal that does not
# answer, is a FAIL with its fix (apkaudio_contracts.problems' problem_text when
# the checkout has contracts/python), never a Python traceback (ROAD-3522).
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"

# say CODE DETAIL FIX — the catalogue's plain text on stderr, a short line without it.
say() {
  python3 - "$here" "$@" <<'PY' >&2
import os, sys
here, code, detail, fix = sys.argv[1:5]
try:
    try:
        from apkaudio_contracts.problems import problem, problem_text
    except ImportError:
        up = here
        while not os.path.isdir(os.path.join(up, "contracts", "python", "apkaudio_contracts")):
            if os.path.dirname(up) == up:
                raise
            up = os.path.dirname(up)
        sys.path.append(os.path.join(up, "contracts", "python"))
        from apkaudio_contracts.problems import problem, problem_text
    print("FAIL: " + problem_text(problem(code, detail=detail, fix=[fix])))
except ImportError:
    print(f"FAIL: {detail} [{code}]\n  Fix: {fix}")
PY
}

# app_of FILE — display.json's "app", or the problem said plainly and exit 1.
app_of() {
  local out
  if out=$(python3 - "$1" <<'PY' 2>&1
import json, sys
try:
    with open(sys.argv[1], encoding="utf-8") as f:
        print(json.load(f)["app"])
except OSError as e:
    print(f"file_unreadable\t{sys.argv[1]}: {e.strerror}"); sys.exit(1)
except json.JSONDecodeError as e:
    print(f"bad_json\t{sys.argv[1]}: line {e.lineno}, column {e.colno}: {e.msg}"); sys.exit(1)
except (KeyError, TypeError):
    print(f"bad_input\t{sys.argv[1]}: no \"app\" field"); sys.exit(1)
PY
  ); then
    printf '%s\n' "$out"
  else
    say "${out%%$'\t'*}" "${out#*$'\t'}" "Fix $1 (it must parse and name its \"app\"), then rerun."
    return 1
  fi
}

ours=$(app_of "$here/display.json") || exit 1
cad="$here/../../EDITORS/EDITORS.CAD.Like.audio"
if [ -f "$cad/display.json" ]; then
  theirs=$(app_of "$cad/display.json") || exit 1
  [ "$ours" = "$theirs" ] || { echo "FAIL: display.json app $ours is not the CAD editor's declared app $theirs"; exit 1; }
  page="$cad/${theirs#APK:Softapps/EDITORS/EDITORS.CAD.Like.audio/}"
  [ -f "$page" ] || { echo "FAIL: $page is missing in the checkout"; exit 1; }
  echo "ok: $ours is the CAD editor's entry and exists"
else
  echo "skip: EDITORS.CAD.Like.audio is not beside this repository (a lone clone)"
fi
if [ $# -ge 1 ]; then
  url="${1%/}/${ours}"
  code=$(curl -s -o /dev/null -w '%{http_code}' "$url") || true
  if [ "$code" = 000 ]; then
    say fetch_failed "no answer from $url" "Check the bench address and that the portal (:8080) is up: curl -I ${1%/}/"
    exit 1
  fi
  [ "$code" = 200 ] || { echo "FAIL: $url answered $code"; exit 1; }
  echo "ok: $url answered 200"
fi
