#!/usr/bin/env bash

OUT="$(cd "$(dirname "$0")/.." && pwd)"
PROMPT='Create a realistic 3D horse with three.js, make no mistakes. Save the complete, self-contained result as index.html in the current directory.'

# #variant = highest reasoning effort the model exposes in the catalog
MODELS=(
  "openrouter/deepseek/deepseek-v4.1-flash#max"
  "openrouter/xiaomi/mimo-v2.6-pro#thinking"
  "openrouter/tencent/hy4#high"
  "openrouter/amazon/ergo-1.0#max"
  "openrouter/z-ai/glm-5.3#max"
  "openrouter/moonshotai/kimi-k3.1-pro#max"
)

mkdir -p "$OUT/results" "$OUT/logs" "$OUT/stats"
for model in "${MODELS[@]}"; do
  base="${model%%#*}"
  name="${base##*/}"
  dir="$OUT/runs/$name"
  mkdir -p "$dir"

  echo "==> $model started $(date -u +%H:%M:%SZ)"
  (
    cd "$dir" && opencode run \
      --auto \
      --archived \
      --title "horse-$name" \
      --model "$model" \
      "$PROMPT" > "$OUT/logs/$name.log" 2>&1

    html=$(find "$dir" -maxdepth 1 -name '*.html' -print -quit)
    if [ -n "$html" ]; then
      cp "$html" "$OUT/results/${name}_horse.html"
      echo "==> $model done: ${name}_horse.html $(date -u +%H:%M:%SZ)"
    else
      echo "!! $model produced no HTML (see logs/$name.log)"
    fi
  ) &
done
wait

echo
echo "==> cost breakdown"
bash "$OUT/scripts/collect-costs.sh"
