# 3D Horse Generation Test

See [`TODO.md`](TODO.md) for the proposed next-round model roster, OpenRouter pricing estimates, and follow-up checklist.

A head-to-head test on one scene-generation task: build a realistic 3D horse with three.js as a single, self-contained HTML file. Two rounds were run — a frontier tier of six models and a value tier of eighteen.

Run date: 2026-12-03 (UTC). Harness: OpenCode CLI, models served through OpenRouter.

## The test

Each model received the identical prompt, a fresh session with no prior context, its highest available reasoning effort, and its own empty working directory. Every result was collected as `<model>_horse.html`.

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
- Round 1 ran six models in parallel; round 2 ran eighteen with a six-slot concurrency cap (`MAX_PARALLEL`).
- The final artifact is copied to `results/<model>_horse.html`.
- Cost and token usage come from `opencode stats --project . --all --models --cost --json`, attributed by model id and reasoning variant. The repo is a single project, so per-directory queries return project-wide totals; the collector matches each run's model+variant row instead.
- Every delivered file was rendered in headless Chrome at 960×640 and checked for a non-blank frame with a full-range luminance histogram.

## Round 1 — frontier tier

Six models, started 01:03 UTC. All six delivered an HTML file. Costs are per run, in USD.

| Model | Cost | Wall time | Steps | Input tokens | Output tokens | Reasoning tokens | Cache read | File |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| deepseek-v4.1-flash | 0.2491 | 9m39s | 52 | 26,052 | 33,088 | 129,618 | 7,667,328 | 31 KB |
| glm-5.3 | 0.7262 | 26m45s | 36 | 146,525 | 53,102 | 139,030 | 6,487,296 | 50 KB |
| ergo-1.0 | 0.5940 | 7m01s | 81 | 324 | 34,040 | 41,984 | 5,972,672 | 650 KB |
| hy4 | 1.3111 | 30m43s | 107 | 252,424 | 37,678 | 146,146 | 15,257,600 | 698 KB |
| kimi-k3.1-pro | 0.9801 | 27m10s | 38 | 168,686 | 26,370 | 24,257 | 1,622,016 | 645 KB |
| mimo-v2.6-pro | 3.1965 | 33m03s | 181 | 319,278 | 76,004 | 192,464 | 39,004,944 | 743 KB |
| **Total** | **7.0569** | | | | | | | |

Ergo also reported 105,904 cache-write tokens; every other run reported zero.

Reasoning effort per model (highest exposed):

| Model ref | Variant | Note |
| --- | --- | --- |
| `openrouter/deepseek/deepseek-v4.1-flash` | `max` | |
| `openrouter/xiaomi/mimo-v2.6-pro` | `thinking` | toggle only, no effort levels |
| `openrouter/tencent/hy4` | `high` | highest exposed, no `max` |
| `openrouter/amazon/ergo-1.0` | `max` | |
| `openrouter/z-ai/glm-5.3` | `max` | |
| `openrouter/moonshotai/kimi-k3.1-pro` | `max` | |

Deliverable check:

| Model | Works offline | Three.js delivery |
| --- | --- | --- |
| deepseek-v4.1-flash | No | CDN import (`jsdelivr`, three 0.160.0) |
| glm-5.3 | No | CDN import (`jsdelivr`, three 0.160.0) |
| ergo-1.0 | Yes | embedded |
| hy4 | Yes | embedded |
| kimi-k3.1-pro | Yes | embedded |
| mimo-v2.6-pro | Yes | embedded, CDN fallback in the loader |

## Round 2 — value tier

Eighteen models, started 02:07 UTC, split into a Luna-priced tier (roughly $0.10–0.15 in / $0.44–0.50 out per million tokens) and a below-Luna tier (output at or under $0.30 per million tokens). Models from round 1 were excluded. Fifteen delivered a file.

| Model | Cost | Wall time | Steps | Input tokens | Output tokens | Reasoning tokens | Cache read | File |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| gpt-6-luna | 0.0905 | 14m23s | 46 | 138 | 26,409 | 56,752 | 3,290,923 | 42 KB |
| claude-haiku-5.5 | 1.3083 | 26m23s | 32 | 15,439 | 61,612 | 289,081 | 8,099,146 | 710 KB |
| glm-5.3-flash | 0.0749 | 7m06s | 15 | 81,053 | 15,178 | 76,035 | 1,195,008 | 618 KB |
| minimax-m3.1-flash | 0.7220 | 36m37s | 183 | 562,207 | 77,645 | 130,494 | 34,188,800 | 744 KB |
| inkling-2-small | 0.4344 | 28m48s | 124 | 242,375 | 69,766 | 120,321 | 10,100,736 | 655 KB |
| mimo-v2.6-flash | 0.1211 | 20m28s | 60 | 238,583 | 36,583 | 174,570 | 10,200,448 | 715 KB |
| deepseek-v4-flash | 0.0923 | 9m25s | 20 | 121,378 | 25,671 | 24,897 | 1,465,600 | 15 KB |
| deepseek-v4.1-flash-1017 | 0.2714 | 45m08s | 172 | 455,335 | 130,883 | 209,377 | 47,330,304 | 694 KB |
| hy4-flash | 0.0189 | 5m08s | 29 | 94,087 | 12,567 | 23,975 | 1,012,403 | 20 KB |
| deepseek-v4-flash-0731 | 0.1272 | 12m37s | 29 | 547,592 | 19,713 | 76,547 | 2,637,056 | 29 KB |
| nemotron-3.5-lightning | 0.0031 | 13s | 7 | 19,271 | 4,905 | 3,786 | 77,440 | 7 KB |
| nemotron-3-super-120b-a12b | 0.0685 | 4m19s | 20 | 708,113 | 2,773 | 35,786 | 0 | 3 KB |
| inkling-2-mini | 1.8593 | 25m18s | 239 | 6,045,693 | 66,123 | 109,546 | 33,198,336 | 712 KB |
| solar-mini-4-5 | 0.0350 | 19m43s | 119 | 405,410 | 43,354 | 194,259 | 21,415,168 | 671 KB |
| glm-4.7-flash | 0.0027 | 1m42s | 2 | 16,877 | 3,889 | 360 | 0 | 15 KB |
| **Total** | **5.2342** | | | | | | | |

Round 2 reasoning variants:

| Model ref | Variant |
| --- | --- |
| `openrouter/openai/gpt-6-luna` | `max` |
| `openrouter/anthropic/claude-haiku-5.5` | `max` |
| `openrouter/z-ai/glm-5.3-flash` | `max` |
| `openrouter/minimax/minimax-m3.1-flash` | `max` |
| `openrouter/qwen/qwen3.8-flash` | `max` |
| `openrouter/thinkingmachines/inkling-2-small` | `max` |
| `openrouter/xiaomi/mimo-v2.6-flash` | `thinking` |
| `openrouter/deepseek/deepseek-v4-flash` | `xhigh` |
| `openrouter/deepseek/deepseek-v4.1-flash-1017` | `max` |
| `openrouter/openai/gpt-oss-120b` | `high` |
| `openrouter/openai/gpt-oss-20b` | `high` |
| `openrouter/tencent/hy4-flash` | `thinking` |
| `openrouter/deepseek/deepseek-v4-flash-0731` | `max` |
| `openrouter/nvidia/nemotron-3.5-lightning` | `thinking` |
| `openrouter/nvidia/nemotron-3-super-120b-a12b` | `medium` |
| `openrouter/thinkingmachines/inkling-2-mini` | `max` |
| `openrouter/upstage/solar-mini-4-5` | `max` |
| `openrouter/z-ai/glm-4.7-flash` | `thinking` |

Three runs produced no deliverable:

| Model | Cost | Failure |
| --- | --- | --- |
| qwen3.8-flash | 0.0000 | never ran — OpenRouter refused every endpoint under the account's ZDR/data policy |
| gpt-oss-120b | 0.0010 | session ended after one step with no output |
| gpt-oss-20b | 0.0036 | wrote the complete HTML into the chat reply and never called the file tool |

Deliverable check:

| Model | Works offline | Three.js delivery |
| --- | --- | --- |
| gpt-6-luna | No | CDN import (`jsdelivr`, three 0.170.0) |
| claude-haiku-5.5 | Yes | embedded |
| glm-5.3-flash | Yes | embedded |
| minimax-m3.1-flash | Yes | embedded |
| inkling-2-small | Yes | embedded |
| mimo-v2.6-flash | Yes | embedded |
| deepseek-v4-flash | No | CDN import (`jsdelivr`, three 0.163.0) |
| deepseek-v4.1-flash-1017 | Yes | embedded |
| hy4-flash | No | CDN import (`jsdelivr`, three 0.160.0) |
| deepseek-v4-flash-0731 | No | CDN import (`jsdelivr`, three 0.160.0) |
| nemotron-3.5-lightning | No | CDN import (`unpkg`, three 0.160.0) |
| nemotron-3-super-120b-a12b | No | CDN import plus a remote `Horse.glb` fetched from GitHub |
| inkling-2-mini | Yes | embedded |
| solar-mini-4-5 | Yes | embedded |
| glm-4.7-flash | No | CDN import (`cdnjs`, three r128) |

Render check at 960×640: thirteen files produce a non-blank frame with a wide luminance spread (119–235). `nemotron-3.5-lightning` renders an almost entirely dark frame (mean luminance 18/255), and `nemotron-3-super-120b-a12b` renders blank white — its remote model asset never loads.

## Caveats

- Costs are estimates computed from model list prices; the OpenRouter invoice is authoritative.
- Wall times include each model's own verification loops and any provider stalls, so the ordering is noisy. In round 1, Kimi spent about 17 minutes idle waiting on a leftover test server it had started, and GLM 5.3 was silent for about 12 minutes before its first token. Round 2 was capped at six concurrent runs, so its wall times are not directly comparable to round 1.
- Reasoning effort is capped at what each provider exposes: HY4 and MiMo cannot be set to `max`.
- Round 2 includes small models, and several are weak or absent at vision. Since self-verification often depends on reading screenshots, a visual defect in those runs reflects both coding and verification limits.
- An earlier cancelled attempt left sessions in the same project. Project-wide usage therefore reads $14.05, which includes about $1.76 from that attempt; the tables above attribute exact model+variant rows and exclude it.
- A static screenshot proves the scene renders; it does not prove the gallop loop is seamless. Watch the files to judge animation quality.

## Repository layout

```
results/       final HTML artifacts (<model>_horse.html)
screenshots/   headless Chrome renders of each result
stats/         project stats (all.stats.json) and per-model cost/token JSON
logs/          per-run agent transcripts
scripts/       batch runner, cost collector, screenshot collector
```

## Reproduce

```bash
MAX_PARALLEL=6 bash scripts/run-eval.sh
```

Requires the OpenCode CLI with an OpenRouter provider configured. The runner contains the round 2 roster; round 1's roster is in this file's history. It recreates each model's working directory under `runs/` on demand and writes artifacts, logs, and stats into the folders above.
