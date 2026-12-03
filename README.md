# 3D Horse Generation Test

A head-to-head test of six language models on one scene-generation task: build a realistic 3D horse with three.js as a single, self-contained HTML file.

Run date: 2026-12-03 (UTC). Harness: OpenCode CLI, models served through OpenRouter.

## The test

Each model received the identical prompt, a fresh session with no prior context, its highest available reasoning effort, and its own empty working directory. The six runs executed in parallel, and each result was collected as `<model>_horse.html`.

This is a single unscripted pass — the prompt is one paragraph and the models self-verify with screenshots and local checks, so the runs measure the full "ship a working page" behavior, not just code generation.

## Exact prompt

Byte for byte, for every model:

```
Create a realistic 3D horse with three.js, make no mistakes. Save the complete, self-contained result as index.html in the current directory.
```

## Method

- One `opencode run` invocation per model, with no `--continue` or `--session`, so every run starts a new session at zero context.
- Each run executes in its own empty directory, so no model can see another model's output or any pre-existing project files.
- Model selection uses `--model <provider>/<model>#<variant>`, where the variant is the highest reasoning effort the model exposes in the catalog.
- `--auto` approves file writes and shell commands without prompting; `--archived` keeps test sessions out of the session list.
- The six runs execute in parallel, and the final artifact is copied to `results/<model>_horse.html`.
- Cost and token usage come from `opencode stats --project . --all --models --cost --json` executed inside each model's run directory. Each run directory is its own project, so the numbers attribute exactly that model's session.
- Every delivered file was rendered in headless Chrome at 960×640 and checked for a non-blank frame with a full-range luminance histogram.

Reasoning effort per model (highest exposed):

| Model ref | Variant | Note |
| --- | --- | --- |
| `openrouter/deepseek/deepseek-v4.1-flash` | `max` | |
| `openrouter/xiaomi/mimo-v2.6-pro` | `thinking` | toggle only, no effort levels |
| `openrouter/tencent/hy4` | `high` | highest exposed, no `max` |
| `openrouter/amazon/ergo-1.0` | `max` | |
| `openrouter/z-ai/glm-5.3` | `max` | |
| `openrouter/moonshotai/kimi-k3.1-pro` | `max` | |

## Results

All six models delivered an HTML file. Costs are per run, in USD.

| Model | Cost | Wall time | Steps | Input tokens | Output tokens | Reasoning tokens | Cache read | File |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| deepseek-v4.1-flash | 0.3306 | 9m39s | 103 | 228,082 | 64,379 | 172,026 | 9,310,590 | 31 KB |
| glm-5.3 | 0.7262 | 26m45s | 38 | 146,525 | 53,102 | 139,030 | 6,487,296 | 50 KB |
| ergo-1.0 | 1.0181 | 7m01s | 132 | 524 | 56,206 | 88,113 | 8,237,026 | 650 KB |
| hy4 | 1.3667 | 30m43s | 111 | 272,562 | 38,044 | 161,187 | 15,265,280 | 698 KB |
| kimi-k3.1-pro | 1.4938 | 27m10s | 64 | 213,794 | 43,328 | 40,391 | 2,219,840 | 645 KB |
| mimo-v2.6-pro | 3.8802 | 33m03s | 191 | 490,364 | 111,143 | 237,339 | 39,240,816 | 743 KB |
| **Total** | **8.8156** | | | | | | | |

The cache-write figures are not shown because only Ergo reported any (195,997 tokens); every other run reported zero.

Deliverable check:

| Model | Works offline | Three.js delivery |
| --- | --- | --- |
| deepseek-v4.1-flash | No | CDN import (`jsdelivr`, three 0.160.0) |
| glm-5.3 | No | CDN import (`jsdelivr`, three 0.160.0) |
| ergo-1.0 | Yes | embedded |
| hy4 | Yes | embedded |
| kimi-k3.1-pro | Yes | embedded |
| mimo-v2.6-pro | Yes | embedded, CDN fallback in the loader |

## Caveats

- Costs are estimates computed from model list prices; the OpenRouter invoice is authoritative.
- Wall times include each model's own verification loops and any provider stalls, so the ordering is noisy. Kimi spent about 17 minutes idle waiting on a leftover test server it had started; GLM 5.3 was silent for about 12 minutes before its first token.
- Reasoning effort is capped at what each provider exposes: HY4 and MiMo cannot be set to `max`.
- A static screenshot proves the scene renders; it does not prove the gallop loop is seamless. Watch the files to judge animation quality.

## Repository layout

```
results/       final HTML artifacts (<model>_horse.html)
screenshots/   headless Chrome renders of each result
stats/         per-run cost and token JSON
logs/          per-run agent transcripts
scripts/       batch runner and cost collector
```

## Reproduce

```bash
bash scripts/run-eval.sh
```

Requires the OpenCode CLI with an OpenRouter provider configured. The runner recreates each model's working directory under `runs/` on demand and writes artifacts, logs, and stats into the folders above.
