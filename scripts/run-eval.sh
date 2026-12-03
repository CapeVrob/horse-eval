#!/usr/bin/env bash

OUT="$(cd "$(dirname "$0")/.." && pwd)"
PROMPT='Create a realistic 3D horse with three.js, make no mistakes. Save the complete, self-contained result as index.html in the current directory.'
MAX_PARALLEL="${MAX_PARALLEL:-6}"

# Round 2: value tier. Models already tested in round 1 are excluded.
# #variant = highest reasoning effort the model exposes in the catalog.
MODELS=(
  # Luna-priced tier (~$0.10-0.15 in / $0.44-0.50 out per Mtok)
  "openrouter/openai/gpt-6-luna#max"
  "openrouter/anthropic/claude-haiku-5.5#max"
  "openrouter/z-ai/glm-5.3-flash#max"
  "openrouter/minimax/minimax-m3.1-flash#max"
  "openrouter/qwen/qwen3.8-flash#max"
  "openrouter/thinkingmachines/inkling-2-small#max"
  "openrouter/xiaomi/mimo-v2.6-flash#thinking"
  "openrouter/deepseek/deepseek-v4-flash#xhigh"

  # Below-Luna tier (output <= $0.30 per Mtok)
  "openrouter/deepseek/deepseek-v4.1-flash-1017#max"
  "openrouter/openai/gpt-oss-120b#high"
  "openrouter/openai/gpt-oss-20b#high"
  "openrouter/tencent/hy4-flash#thinking"
  "openrouter/deepseek/deepseek-v4-flash-0731#max"
  "openrouter/nvidia/nemotron-3.5-lightning#thinking"
  "openrouter/nvidia/nemotron-3-super-120b-a12b#medium"
  "openrouter/thinkingmachines/inkling-2-mini#max"
  "openrouter/upstage/solar-mini-4-5#max"
  "openrouter/z-ai/glm-4.7-flash#thinking"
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

  while [ "$(jobs -rp | wc -l)" -ge "$MAX_PARALLEL" ]; do wait -n; done
done
wait

echo
echo "==> cost breakdown"
bash "$OUT/scripts/collect-costs.sh"
