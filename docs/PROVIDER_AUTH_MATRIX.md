# Provider, Multi-Vendor Pairing & ToS Matrix (`hermes-stack`, Verified Dec 13, 2026)

> [!CAUTION]
> Native `pstack` inside Hermes requires **two distinct frontier model families** (continuous `@poteto` builder + fresh-context `@interrogator` reviewer) with reliable prompt caching over a `~20k-26k` Turn-1 prefix.
> Every item marked `PILOT` or `UNKNOWN` below MUST be re-verified after **January 9, 2027** before graduating `hermes-stack` from `PROTOTYPE` to `ACTIVE`.

---

## 1. Verified Native Hermes Provider Tracks

| Provider Track | Auth Mechanism in Hermes | Eligibility, Models & Quotas | Data & Privacy Terms | Fit for `hermes-stack` |
|---|---|---|---|---|
| **Google AI Ultra Official OAuth (`PILOT`)** | Built-in `hermes model` -> Google AI Ultra OAuth (launched **Dec 9, 2026**) | **30-day pilot (Dec 9, 2026 - Jan 9, 2027).** Personal `@gmail.com` individual Google AI Ultra or paying family manager ONLY (excludes Free, AI Plus, AI Pro, family members, Workspace, Business, Education). Unlocks **Gemini 4 (`Hydrogen`, `Neon`, `Carbon`)** + **Gemini `3.5 Flash-Lite`** on a separate monthly pooled allowance (zero impact on Antigravity or Gemini app quota). 7-day OAuth re-auth; inference-only. | **Unpaid Services terms:** prompts, code context, and completions may be logged and used by Google for product/model improvement. **Prohibited for confidential, client, or commercial repos.** | **Strong `@interrogator` (Gemini 4 Neon) or builder slot on public/non-sensitive repos** during pilot; post-Jan 9, 2027 status is **`UNKNOWN`**. |
| **OpenCode Go / Nous Portal (`ACTIVE` on host)** | Native Hermes provider setup + `hermes fallback` | Included/pooled allowance (`gpt-6-luna` / frontier routing depending on active tier); supports prompt caching where enabled | Review each provider's current retention policy before sending private repos | **Viable builder or fallback slot** for zero-billing public/personal prototyping. |
| **Paid Developer APIs (Anthropic / OpenAI / Gemini API)** | Standard API keys (`~/.hermes/.env`, never committed) | Pay-as-you-go with full prompt caching (`prompt_caching.cache_ttl: auto`) and reliable cross-vendor selection | Commercial zero-training / API data-privacy terms; permits automated and cron execution | **Required path** for confidential/commercial codebases and unattended LLM cron jobs; violates strict `$0` billing unless budgeted. |
| **OpenAI Codex OAuth (`ChatGPT Free / Go`)** | Consumer OAuth (`openai-codex` / `codex_responses`) | Tight interactive caps; frequently triggers free-tier rejection or `429 usage_limit_reached` under autonomous loops; OAuth refresh-token rotation fragility | Consumer plan terms | **DISQUALIFIED for `hermes-stack`:** ~20k-26k Turn-1 prefix (`60` skills + `21` MCP tools) exhausts Free/Go caps almost immediately. |
| **Local Models (RTX 2050 `4 GB` VRAM)** | Local Ollama / `llama.cpp` | `$0` billing, 100% offline | 100% private | **Insufficient for native `pstack`:** 3B-4B quantized models in `4 GB` VRAM cannot reliably drive `60` skills + `21` MCP tool schemas + adversarial review. |

---

## 2. Recommended Cross-Vendor Pairing Blueprint (`@poteto` vs `@interrogator`)

To preserve Lauren Tan's core `/interrogate` guarantee (catching single-vendor blindspots natively via Hermes `delegate_task`), `builder_slot` and `interrogator_slot` in [config/config.prototype.yaml](../config/config.prototype.yaml) MUST belong to **different model families**:

| Repo Privacy Class | Candidate Builder (`@poteto` Continuous) | Candidate Reviewer (`@interrogator` Fresh `delegate_task`) | Allowed? |
|---|---|---|---|
| **Public / OSS / Personal Learning** | OpenCode Go / Claude / GPT builder slot (with prompt caching) | Gemini 4 Neon via **Google AI Ultra Official OAuth (`PILOT`)** or Gemini API | **Yes** (human-supervised; re-evaluate after Jan 9, 2027) |
| **Private / Client / Proprietary** | Paid Anthropic / OpenAI API key (zero-training tier) | Paid Gemini API key (paid tier, zero-training) | **Yes** (never route via Unpaid Services OAuth pilot) |
| **Unattended `hermes cron`** | Deterministic scripts only (`verify-hygiene.sh`, `hermes security`) or paid API key | N/A | **Consumer OAuth strictly forbidden** |

---

## 3. Hard Red Lines (ToS & Compliance)

1. **Raw Antigravity OAuth Extraction is Banned:** Never install third-party plugins that extract Antigravity OAuth tokens to proxy raw LLM completions into Hermes (violates Google Antigravity Additional Terms Section 6 and triggers Antigravity access suspension).
2. **No `agy` Wrapper in `hermes-stack`:** `hermes-stack` intentionally omits `agy` CLI bindings so `pstack` executes natively inside Hermes + hardened Docker once native Hermes providers stabilize.
   Workflows requiring consumer Antigravity CLI (`agy`) stay cleanly in Gen 2 `npcmaul/agent-stack`.
3. **Google Workspace OAuth is Separate:** Hermes's built-in `google-workspace` skill (Gmail, Drive, Calendar) uses your permanent Google Cloud Console OAuth 2.0 credentials and is independent of the Dec 9, 2026 - Jan 9, 2027 Google AI Ultra Gemini model pilot.
