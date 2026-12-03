#!/usr/bin/env bash

OUT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$OUT/screenshots"

for f in "$OUT"/results/*_horse.html; do
  n=$(basename "$f" .html)
  google-chrome --headless=new --enable-unsafe-swiftshader --hide-scrollbars \
    --window-size=960,640 --virtual-time-budget=10000 \
    --screenshot="$OUT/screenshots/$n.png" "file://$f" >/dev/null 2>&1 \
    || echo "!! screenshot failed: $n"
done
echo "screenshots done"
