#!/usr/bin/env bash

OUT="$(cd "$(dirname "$0")/.." && pwd)"
mkdir -p "$OUT/stats"

# The repo is a single project, so per-run directories no longer isolate stats.
# Collect the project's per-model breakdown once and attribute rows to the
# models listed in run-eval.sh (model id + reasoning variant).
json=$( cd "$OUT" && opencode stats --project . --all --models --cost --json 2>/dev/null )
if [ -z "$json" ]; then
  echo "!! could not read project stats" >&2
  exit 1
fi
printf '%s\n' "$json" > "$OUT/stats/all.stats.json"

printf '%-28s %9s %9s %9s %9s %9s %6s %6s\n' \
  model cost_usd in_tok out_tok reasoning cache_read steps html

total=0
while IFS= read -r ref; do
  [ -z "$ref" ] && continue
  base="${ref%%#*}"
  variant=""
  case "$ref" in *#*) variant="${ref##*#}";; esac
  name="${base##*/}"
  id="${base#openrouter/}"

  row=$(printf '%s' "$json" | jq -c --arg id "$id" --arg var "$variant" \
    '.models[] | select(.model.providerID == "openrouter" and .model.id == $id and .model.variant == $var)' \
    | head -n 1)

  if [ -z "$row" ]; then
    printf '%-28s %9s %9s %9s %9s %9s %6s %6s\n' "$name" MISSING - - - - - NONO
    continue
  fi

  printf '%s\n' "$row" > "$OUT/stats/$name.stats.json"
  cost=$(printf '%s' "$row" | jq -r '.cost // 0')
  tin=$(printf '%s' "$row" | jq -r '.tokens.input // 0')
  tout=$(printf '%s' "$row" | jq -r '.tokens.output // 0')
  trea=$(printf '%s' "$row" | jq -r '.tokens.reasoning // 0')
  tcr=$(printf '%s' "$row" | jq -r '.tokens.cache.read // 0')
  steps=$(printf '%s' "$row" | jq -r '.steps // 0')
  html=$( [ -f "$OUT/results/${name}_horse.html" ] && echo yes || echo NO )

  printf '%-28s %9.4f %9d %9d %9d %9d %6d %6s\n' \
    "$name" "$cost" "$tin" "$tout" "$trea" "$tcr" "$steps" "$html"

  total=$(awk -v a="$total" -v b="$cost" 'BEGIN { printf "%.6f", a + b }')
done < <(grep -oE '"openrouter/[^"#]+(#[^"]+)?"' "$OUT/scripts/run-eval.sh" | tr -d '"' | sort -u)

printf '%-28s %9.4f\n' "TOTAL" "$total"
