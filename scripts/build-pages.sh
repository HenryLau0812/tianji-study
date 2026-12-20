#!/usr/bin/env bash
# Build the same verified static release for Cloudflare Pages.
set -euo pipefail
cd "$(dirname "$0")/.."
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
for n in 01 02 03; do
  if [ -f "tianji-v5.1-part${n}.zip" ]; then
    unzip -p "tianji-v5.1-part${n}.zip" "tianji-v5.1.part${n}" > "$tmp/part${n}"
  elif [ -f "tianji-v5.1.part${n}" ]; then
    cp "tianji-v5.1.part${n}" "$tmp/part${n}"
  else
    echo "Missing release part ${n}" >&2
    exit 1
  fi
done
cat "$tmp/part01" "$tmp/part02" "$tmp/part03" > "$tmp/tianji.zip"
echo "3e9593cd6774baded74fa473b9c1b01ec7210a9cac07db97973a15e1f5b27470  $tmp/tianji.zip" | sha256sum -c -
mkdir -p "$tmp/site"
unzip -q "$tmp/tianji.zip" -d "$tmp/site"
test -s "$tmp/site/index.html"
test -d "$tmp/site/pages"
count=$(find "$tmp/site" -type f | wc -l)
if [ "$count" -gt 20000 ]; then
  echo "Cloudflare Pages Free file count exceeded: $count" >&2
  exit 1
fi
large=$(find "$tmp/site" -type f -size +26214400c -print -quit)
if [ -n "$large" ]; then
  echo "Cloudflare Pages asset exceeds 25 MiB: $large" >&2
  exit 1
fi
rm -rf site
mv "$tmp/site" site
touch site/.nojekyll
# V5.2 overlay: preserve all V5.1 source assets and append the dialogue classroom.
test -s overlays/dialogue-v52.js
cp overlays/dialogue-v52.js site/dialogue-v52.js
# V5.3 advanced course and contextual tutor UI.
test -s overlays/content-v53.js
test -s overlays/deep-v53.js
cp overlays/content-v53.js overlays/deep-v53.js site/
printf '%s\n' '{"version":1,"include":["/api/tutor"],"exclude":[]}' > site/_routes.json
python3 - <<'PYBUILD'
from pathlib import Path
p = Path("site/index.html")
s = p.read_text(encoding="utf-8")
marker = "</body></html>"
assert s.count(marker) == 1, "Unexpected original HTML structure"
s = s.replace(marker, '<script src="dialogue-v52.js?v=53"></script><script src="content-v53.js?v=53"></script><script src="deep-v53.js?v=53"></script>' + marker)
p.write_text(s, encoding="utf-8")
PYBUILD
test -s site/dialogue-v52.js
test -s site/content-v53.js
test -s site/deep-v53.js
echo "Tianji V5.3 ready: base archive verified; shared static lessons and Cloudflare tutor client installed"
