#!/usr/bin/env bash

OUT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$OUT/stats"

printf '%-24s %9s %9s %9s %9s %9s %9s %6s %6s\n' \
  model cost_usd in_tok out_tok reasoning cache_read cache_write steps html

for d in "$OUT"/runs/*/; do
  name=$(basename "$d")
  json=$( cd "$d" && opencode stats --project . --all --models --cost --json 2>/dev/null )
  printf '%s\n' "$json" > "$OUT/stats/$name.stats.json"

  cost=$(printf '%s' "$json" | jq -r '.cost // 0')
  tin=$(printf '%s' "$json" | jq -r '.tokens.input // 0')
  tout=$(printf '%s' "$json" | jq -r '.tokens.output // 0')
  trea=$(printf '%s' "$json" | jq -r '.tokens.reasoning // 0')
  tcr=$(printf '%s' "$json" | jq -r '.tokens.cache.read // 0')
  tcw=$(printf '%s' "$json" | jq -r '.tokens.cache.write // 0')
  steps=$(printf '%s' "$json" | jq -r '.steps // 0')
  html=$( [ -f "$OUT/results/${name}_horse.html" ] && echo yes || echo NO )

  printf '%-24s %9.4f %9d %9d %9d %9d %9d %6d %6s\n' \
    "$name" "$cost" "$tin" "$tout" "$trea" "$tcr" "$tcw" "$steps" "$html"
done
