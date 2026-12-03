# TODO: Candidate models for the next horse-generation round

**Status:** proposed only — none of these models have been run as part of this list.

The next round should use OpenRouter for every model. This replaces the earlier mixed-gateway proposal: no JembatanAI or Straitly entries remain. Models already attempted in rounds 1 and 2 are excluded, including runs that failed to produce an HTML deliverable.

Use the exact same task prompt as the previous rounds:

> Create a realistic 3D horse with three.js, make no mistakes. Save the complete, self-contained result as index.html in the current directory.

## Estimate method

Prices below are OpenRouter's current standard per-token rates, expressed as USD per million tokens. Typical and heavy estimates use the observed experiment profiles:

- **Typical:** 158,000 uncached input tokens, 170,000 generated tokens (output plus reasoning), and 7,077,312 cache-read tokens.
- **Heavy:** 319,278 uncached input tokens, 268,468 generated tokens, and 39,004,944 cache-read tokens.

The estimate is `input × input rate + generated × output rate + cache reads × cache-read rate`. Cache writes, multimodal/search charges, discounts, and provider routing differences are excluded. Estimates are planning figures, not guaranteed charges. Actual OpenRouter invoices are authoritative.

The reasoning setting is the highest exposed by the catalog where known. OpenRouter models catalogued without a variant are marked `default`; they may still reason internally, but there is no explicit effort selector to set.

## OpenRouter — Budget (under $1.50 typical per run)

| Model | Model maker | OpenRouter model ID | Effort | Input / output per MTok | Typical | Heavy |
| --- | --- | --- | --- | ---: | ---: | ---: |
| Gemma 4 31B | Google | `google/gemma-4-31b-it` | thinking | $0.20 / $0.40 | $0.10 | $0.17 |
| Mistral Small 4 | Mistral | `mistralai/mistral-small-2603` | high | $0.15 / $0.60 | $0.23 | $0.79 |
| Gemma 4 26B A4B | Google | `google/gemma-4-26b-a4b-it` | thinking | $0.077 / $0.255 | $0.36 | $1.75 |
| Solar Pro 4 | Upstage | `upstage/solar-pro4` | max | $0.15 / $0.60 | $0.34 | $1.38 |
| Muse Glimmer 30B | Meta | `meta/muse-glimmer-30b` | xhigh | $0.25 / $1.10 | $0.44 | $1.55 |
| Nova 2 Lite | Amazon | `amazon/nova-2-lite-v1` | thinking | $0.30 / $2.50 | $0.47 | $0.77 |
| Ling 3.2 Air | inclusionAI | `inclusionai/ling-3.2-air` | thinking | $0.50 / $1.00 | $0.60 | $2.38 |
| MiniMax M3 | MiniMax | `minimax/minimax-m3` | thinking | $0.30 / $1.20 | $0.68 | $2.76 |
| Mistral Large 4 | Mistral | `mistralai/mistral-large-4-0` | high | $0.70 / $2.10 | $0.96 | $3.52 |
| Step 5 Preview | StepFun | `stepfun/step-5-preview` | high | $1.00 / $2.70 | $1.32 | $4.94 |
| Command A+ | Cohere | `cohere/command-a-plus` | thinking | $0.30 / $1.50 | $1.36 | $6.35 |
| GPT-6.1 Terra | OpenAI | `openai/gpt-6.1-terra` | max | $1.00 / $5.00 | $1.36 | $3.61 |
| Gemini 3.8 Flash | Google | `google/gemini-3.8-flash` | high | $0.825 / $4.125 | $1.42 | $4.59 |
| **Budget subtotal (13)** | | | | | **$9.64** | **$34.56** |

## OpenRouter — Mid ($1.50–$5 typical per run)

| Model | Model maker | OpenRouter model ID | Effort | Input / output per MTok | Typical | Heavy |
| --- | --- | --- | --- | ---: | ---: | ---: |
| DeepSeek V4 Pro 0813 | DeepSeek | `deepseek/deepseek-v4-pro-0813` | max | $0.248 / $4.40 | $2.56 | $11.01 |
| Muse Spark 1.3 | Meta | `meta/muse-spark-1.3` | xhigh | $1.25 / $4.25 | $1.98 | $7.39 |
| Inkling | Thinking Machines | `thinkingmachines/inkling` | max | $1.00 / $4.05 | $2.05 | $8.04 |
| Claude Sonnet 5.5 | Anthropic | `anthropic/claude-sonnet-5.5` | max | $2.00 / $10.00 | $2.72 | $7.22 |
| GPT-6.2 Sol | OpenAI | `openai/gpt-6.2-sol` | max | $2.00 / $10.00 | $2.72 | $7.22 |
| GLM-5.4 | Z.ai | `z-ai/glm-5.4` | max | $1.40 / $4.40 | $2.81 | $11.77 |
| Kimi K3 | Moonshot AI | `moonshotai/kimi-k3` | max | $0.192 / $16.00 | $4.04 | $11.46 |
| Gemini 4 Hydrogen | Google | `google/gemini-4-hydrogen` | xhigh | $1.50 / $7.50 | $2.04 | $5.42 |
| Qwen3.8 Max 0902 | Alibaba Qwen | `qwen/qwen3.8-max-0902` | xhigh | $2.00 / $6.00 | $3.11 | $12.00 |
| Gemini 4 Neon | Google | `google/gemini-4-neon` | xhigh | $3.00 / $15.00 | $4.09 | $10.84 |
| Grok 4.7 | xAI | `x-ai/grok-4.7` | xhigh | $2.00 / $6.00 | $4.87 | $21.75 |
| **Mid subtotal (11)** | | | | | **$32.99** | **$114.12** |

## OpenRouter — Frontier (at least $5 typical per run)

| Model | Model maker | OpenRouter model ID | Effort | Input / output per MTok | Typical | Heavy |
| --- | --- | --- | --- | ---: | ---: | ---: |
| Gemini 4 Carbon | Google | `google/gemini-4-carbon` | high | $4.00 / $20.00 | $5.45 | $14.45 |
| Gemini 4 Argon | Google | `google/gemini-4-argon` | high | $4.00 / $20.00 | $5.45 | $14.45 |
| Muse Wonder | Meta | `meta/muse-wonder` | max | $4.00 / $20.00 | $5.45 | $14.45 |
| Claude Opus 5.5 | Anthropic | `anthropic/claude-opus-5.5` | max | $4.00 / $20.00 | $5.45 | $14.45 |
| Ember-1 | Fireworks | `fireworks/ember-1` | max | $3.00 / $15.00 | $5.15 | $16.69 |
| Claude Fable 5.2 | Anthropic | `anthropic/claude-fable-5.2` | max | $8.00 / $40.00 | $9.48 | $21.09 |
| GPT-6.2 Astra | OpenAI | `openai/gpt-6.2-astra` | max | $8.00 / $40.00 | $10.89 | $28.89 |
| **Frontier subtotal (7)** | | | | | **$47.32** | **$124.47** |

## Budget summary

| Tier | Runs | Typical total | Heavy total |
| --- | ---: | ---: | ---: |
| Budget | 13 | $9.64 | $34.56 |
| Mid | 11 | $32.99 | $114.12 |
| Frontier | 7 | $47.32 | $124.47 |
| **All proposed models** | **31** | **$89.95** | **$273.15** |

All 31 use **OpenRouter**. The `Model maker` column identifies the organization associated with the model, not a separate gateway. No JembatanAI or Straitly routes are included.

## Selection notes

- Newest-generation preference applied: Claude Sonnet 5.5 over 4.6, Claude Opus 5.5 over older Opus, and the current GPT-6.2 tiers over GPT-6.1 Sol where applicable. GPT-6.1 Terra remains because it is the current Terra-tier entry in the selected roster.
- Models already attempted in rounds 1–2 are omitted. The failed Qwen3.8 Flash attempt is omitted; Qwen3.8 Max 0902 is a separate model.
- `Claude Fable 5.2` is included as Anthropic's newer, distinct high-end family, not as an older Opus substitute.
- Some budget models expose only a `thinking` toggle or a `high` ceiling; these are their maximum advertised settings, not equivalent to `max`.
- Availability and prices can change. Verify the OpenRouter model page and account policy before starting a paid run.

## Next actions

- [ ] Choose a subset and a hard maximum spend before launching.
- [ ] Verify candidate availability and current pricing in OpenRouter.
- [ ] Add the approved roster to the runner; keep the six-run concurrency cap.
- [ ] Run each model in a fresh isolated directory with the same prompt.
- [ ] Record session/model/variant-specific cost (do not use project-wide totals as per-run costs).
- [ ] Render each HTML output and record both offline/CDN behavior and screenshot checks.
