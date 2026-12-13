<div align="center">

# hermes-stack

**`ASPIRING` / `PROTOTYPE` Gen 3 agentic engineering stack integrating unmodified `backnotprop/pstack` natively inside Hermes Agent (`v1.0.2+`), with residual workflow gaps filled by `hermes-coder` infrastructure (Kanban, `graphify` MCP, reconfigured `second-brain-engine` MCP, hardened Docker isolation, and local 4-layer E2E verification).**

[![Status: PROTOTYPE / ASPIRING](https://img.shields.io/badge/Status-PROTOTYPE%20%2F%20ASPIRING-orange.svg)](#status-and-prototype-caution)
[![Target Runtime: Hermes Agent v1.0.2+](https://img.shields.io/badge/Target-Hermes%20Agent%20v1.0.2%2B%20(Olympus)-blue.svg)](https://github.com/NousResearch/hermes-agent)
[![Methodology: Unmodified pstack](https://img.shields.io/badge/Methodology-backnotprop%2Fpstack%20(60%20skills)-0A66C2.svg)](https://github.com/backnotprop/pstack)
[![Gap Fillers: Kanban + Graphify + Second Brain](https://img.shields.io/badge/Gap%20Fillers-Kanban%20%2B%20Graphify%20%2B%20Second%20Brain-2E8555.svg)](#12-gap-closure-matrix-how-hermes-coder--hermes-v102-complete-pstack)
[![Static Hygiene: Verified](https://img.shields.io/badge/Static%20Hygiene-verify--hygiene.sh-brightgreen.svg)](scripts/verify-hygiene.sh)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

[Status](#status-and-prototype-caution) · [Evolution & Gap Matrix](#1-system-purpose-evolution-and-gap-closure) · [Architecture](#2-five-layer-architecture-aspiring) · [Workflow](#3-end-to-end-native-pstack-in-hermes-workflow-aspiring) · [Structure](#4-repository-structure) · [Validation](#5-validation-and-graduation-gate) · [Docs](#6-documentation-reading-order) · [References](#7-references-and-provenance)

</div>

> [!CAUTION]
> **PROTOTYPE / ASPIRING BLUEPRINT ONLY - NOT YET DEPLOYED OR RUNTIME-VERIFIED.**
> This repository intentionally contains **only** architecture documentation, machine-readable contracts, portable prototype configs, and static hygiene checks.
> There is **no installer (`install.sh`)**, **no vendored `pstack/` runtime copy yet**, **no `agy` runtime wrapper**, and **no live `~/.hermes/` setup** in this prototype phase.
> Active daily engineering remains on `npcmaul/agent-stack` (`v2.2.1`) + `npcmaul/second-brain-engine` until the [Graduation Gate](#52-graduation-criteria-prototype---active) passes.
> Legacy `hermes-coder` `v1.0.1` runnable scripts remain preserved in Git history under tag `v1.0.1-legacy`.

---

## Status and Prototype Caution

`hermes-stack` is an **early-adopter Gen 3 architectural blueprint** merging the best of two previous systems into one native Hermes Agent (`v1.0.2+`) stack without duplicating harnesses:

1. **From `agent-stack` (Gen 2):** Unmodified `backnotprop/pstack` (`60` skills, `24` Lauren Tan principles, `comment-sicko`), hard deterministic hygiene gates, `FEATURE_MAP.md`, `GARDENING_QUEUE.md`, Trust Ladder / One-Way Door boundaries, Human Merge Gate, and cross-family adversarial review (`@poteto` -> `@interrogator`).
2. **From `hermes-coder` + Hermes Agent `v1.0.2+` ("The Olympus Release"):** Every missing operational subsystem around `pstack` - persistent Kanban task tracking (`~/.hermes/kanban.db`), structural code-graph intelligence (`graphify` MCP), reconfigured cross-project strategic memory (`second-brain-engine` MCP), true hardened Docker sandbox isolation, local 4-layer zero-billing E2E verification (`hermes verify` + Playwright + PR CI), and native multi-vendor fresh-context subagents (`delegate_task`) without OpenBot Electron GUI overhead.

**Why this repository is staged as `PROTOTYPE` right now:**
Running `pstack` **natively inside Hermes** (without wrapping `agy`) depends on stable, affordable frontier model authentication directly inside Hermes.
On **December 9, 2026**, Google opened a **30-day official OAuth pilot (Dec 9, 2026 - Jan 9, 2027)** granting personal **Google AI Ultra** subscribers direct OAuth login inside 7 coding agents including **Hermes Agent** (unlocking Gemini 4 `Hydrogen`, `Neon`, `Carbon` and Gemini `3.5 Flash-Lite` on a separate monthly allowance).
Because post-Jan 9, 2027 OAuth terms, non-Ultra eligibility, Unpaid Services data boundaries, and real `v1.0.2+` `/context` token budgets with `60` skills + `21` MCP tools are still settling, `hermes-stack` freezes the clean target architecture first before writing installers or retiring `agent-stack`.

---

## 1. System Purpose, Evolution, and Gap Closure

### 1.1 Workflow Evolution: Gen 1 -> Gen 2 -> Gen 3 (`ASPIRING`)

| Generation | Repository | Architecture | Status |
|---|---|---|---|
| **Gen 1** | `npcmaul/dotfiles` | OS-level configuration, legacy multi-harness hooks, and early prompting workflows | Archived / Superseded |
| **Gen 2** | `npcmaul/agent-stack` (`v2.2.1`) | Unmodified `pstack` (`60` skills) running on `100% agy` + 2-bot OpenBot Desktop GUI (`@poteto` + `@interrogator`) + hard hygiene gates | **ACTIVE (Daily Driver)** |
| **Side Lab** | `hermes-coder` (`v1.0.1-legacy`) | Isolated Hermes `v0.23.6` Docker coding assistant with Kanban, `second-brain` MCP, and local 4-layer E2E verification | Archived at Git tag `v1.0.1-legacy` |
| **Gen 3** | **`npcmaul/hermes-stack`** *(this repo)* | **Native `pstack` inside Hermes Agent `v1.0.2+`**, with `pstack` & `agent-stack` residual gaps closed by `hermes-coder` subsystems (Kanban, `graphify`, reconfigured `second-brain-engine`, Docker sandbox, 4-layer E2E, multi-vendor `delegate_task`) | **`PROTOTYPE / ASPIRING`** |

### 1.2 Gap Closure Matrix: How `hermes-coder` + Hermes `v1.0.2+` Complete `pstack`

Every architectural component in `hermes-stack` exists to close a **verified residual gap** documented in `agent-stack` (`docs/PSTACK_WORKFLOW_GUIDEBOOK.md` Section 10) or inherent to standalone `pstack`:

| # | Gap in `pstack` / Gen 2 (`agent-stack`) | Closed in `hermes-stack` By | Concrete Engineering Gain |
|---|---|---|---|
| **1** | **OpenBot Sandbox only overrides `HOME`** (Electron AppImage needs GUI sockets, preventing true container isolation) | **Hermes `v1.0.2+` headless CLI/TUI/Gateway + hardened Docker sandbox** (`3584 MB` RAM, `2` CPU, `1g` `/dev/shm`, `--pids-limit=256`, `docker_forward_env: []`) + `hermes worktree` / `egress` firewall | True container containment with zero Electron GUI RAM overhead inside `15 GiB` RAM (viable precisely because `pstack` runs natively inside Hermes without needing host `agy`!) |
| **2** | **Manual GUI/Git drift** between `openbot/bots.json` and OpenBot's event-sourced `openbot.db` | **Declarative filesystem-first Hermes profile** (`~/.hermes/profiles/pstack/` synced strictly from Git) | Zero manual prompt copy-pasting; `SOUL.md`, `config.yaml`, `skills/`, and `hooks/` stay 100% reproducible |
| **3** | **Host plugin bloat** (`vercel-plugin` + `data-agent-kit-plugin` adding 50+ unrelated skills on host `agy`) | **Strict Hermes profile isolation** (`hermes profile use pstack`) + tiered on-demand skill loading + `prompt_caching.cache_ttl: auto` | Clean engineering profile containing only `60` unmodified `pstack` skills, `custom-skills/`, and explicitly declared MCP servers |
| **4** | **Single-bot `/interrogate` in direct `agy` cannot mix vendors** (`invoke_subagent` exposes 4 tiers, not vendor slugs, forcing 2-bot OpenBot) | **Hermes native multi-provider `delegate_task` + `fallback` + `moa`** | Restores Lauren Tan's true single-session continuous builder (`@poteto`) spawning a **fresh-context cross-vendor `@interrogator` subagent** (e.g., Gemini 4 Neon via Google AI Ultra OAuth/API auditing Claude/GPT builder diffs) plus `comment-sicko` |
| **5** | **`pstack` lacks persistent multi-task board & work queuing** across repositories | **Hermes Kanban** (`~/.hermes/kanban.db`, `--max 1` RAM-safe dispatch, evidence-enforced `triage -> todo -> ready -> running -> review -> done`) | Durable multi-feature tracking across sessions without polluting global `AGENTS.md` |
| **6** | **`pstack` `/blast-radius`, `/how`, and `/interrogate` rely on slow text grep** | **`graphify` MCP (`12` structural code-graph tools)** (`query_graph`, `affected`, `get_neighbors`, `god_nodes`, `shortest_path`, `get_pr_impact`, `triage_prs`) | Instant dependency/blast-radius analysis before edits and during adversarial review |
| **7** | **`pstack` has no cross-project strategic memory engine** | **Reconfigured `second-brain-engine` stdio MCP (`9` guarded FastMCP tools)** decoupled from `agy`/OpenBot assumptions | Sub-millisecond bi-temporal Obsidian recall (`get_context_pack`, `search_notes`) before `/how` and verified persistence (`write_memory`) after merge |
| **8** | **Ad-hoc local E2E testing & external transcript scraping** (`mine-transcripts.py` coupled to `agy` JSONL) | **`hermes verify` + `hermes-coder` 4-layer local zero-billing verification** (`static/hygiene -> unit -> live API -> headless Playwright E2E` + PR Actions gate) + **native Hermes SQLite `FTS5` `state.db` reflection** | Full debugging/review trajectory lives directly inside Hermes `state.db` (eliminating subprocess memory blindness) while enforcing real live-artifact verification at `$0` SaaS cost |
| **9** | **No remote async surface, supply-chain audit, or emergency kill switch** | **Hermes `v1.0.2+` Gateway (CLI/TUI + optional Telegram/Signal/Web), `hermes security` (OSV.dev audit), `hermes approvals`, `hermes pause`/`resume`** | Safe remote supervision, allowlist hardening, and instant kill-switch control |

### 1.3 System Boundaries

- **Inside System Boundary (Prototype Phase):** Five-layer blueprint ([ARCHITECTURE.md](ARCHITECTURE.md)), native `pstack`-in-Hermes operational specification ([docs/WORKFLOW_BLUEPRINT.md](docs/WORKFLOW_BLUEPRINT.md)), verified provider/OAuth/ToS matrix ([docs/PROVIDER_AUTH_MATRIX.md](docs/PROVIDER_AUTH_MATRIX.md)), `@interrogator` structured output contract ([contracts/review.schema.json](contracts/review.schema.json)), portable Hermes `v1.0.2+` `pstack` profile config ([config/config.prototype.yaml](config/config.prototype.yaml)), `pstack` coordinator/builder persona ([config/SOUL.prototype.md](config/SOUL.prototype.md)), and deterministic static hygiene gate ([scripts/verify-hygiene.sh](scripts/verify-hygiene.sh)).
- **Outside System Boundary (Prototype Phase):** Runtime installation scripts (`install.sh`), vendored `pstack/` directory copy, live `~/.hermes/` edits, external `agy` runtime wrappers, runtime secrets/databases (`.env`, `auth.json`, `state.db`, `kanban.db`), and active Gen 2 `agent-stack` files.

---

## 2. Five-Layer Architecture (`ASPIRING`)

Full component contracts, trust boundaries, token-budget risks, and failure modes live in [ARCHITECTURE.md](ARCHITECTURE.md).

| Layer | Name | Origin Heritage | Prototype Artifacts | Target Runtime Responsibility |
|---|---|---|---|---|
| **L0** | **Runtime, Sandbox & Safety** | `hermes-coder` + Hermes `v1.0.2+` | [config/config.prototype.yaml](config/config.prototype.yaml) | Headless Hermes `v1.0.2+` (`dashboard.sessions: gateway`, no Desktop GUI), hardened Docker sandbox (`3584 MB` RAM, `2` CPU, `1g` `/dev/shm`, `--pids-limit=256`, `docker_forward_env: []`), `hermes worktree`, `hermes security`, `hermes pause`/`resume` |
| **L1** | **Global Identity & Cacheable Prefix** | `agent-stack` + `hermes-coder` | [config/SOUL.prototype.md](config/SOUL.prototype.md) | Dedicated `pstack` sticky profile (`<= 60`-line static prefix for `prompt_caching.cache_ttl: auto`), Lauren Tan zero-sycophancy discipline, bounded Hermes `MEMORY.md` (~2,200 chars) + `USER.md` (~1,375 chars) |
| **L2** | **Unmodified `pstack` Skills & Multi-Vendor Subagents** | `agent-stack` (`backnotprop/pstack`) + Hermes `delegate_task` | [contracts/review.schema.json](contracts/review.schema.json), [docs/PROVIDER_AUTH_MATRIX.md](docs/PROVIDER_AUTH_MATRIX.md) | `60` unmodified `pstack` skills (`agentskills.io` native, copied cleanly via `cp -a` for Docker safe-mount) + `custom-skills/` + `comment-sicko` + fresh-context cross-vendor `@interrogator` via `delegate_task` + `fallback` provider chain |
| **L3** | **Gap-Filler MCPs, Kanban & Native Telemetry** | `hermes-coder` + `second-brain-engine` + `graphify` | [config/config.prototype.yaml](config/config.prototype.yaml), [docs/WORKFLOW_BLUEPRINT.md](docs/WORKFLOW_BLUEPRINT.md) | Reconfigured `second-brain-engine` stdio MCP (`9` tools, strategic SSoT), `graphify` stdio MCP (`12` tools, blast-radius/impact graph), Hermes Kanban (`~/.hermes/kanban.db`, `--max 1`), native SQLite `FTS5` `state.db` reflection (explicitly disabling duplicate `memory-wiki`) |
| **L4** | **Project Contract, Local 4-Layer E2E & Hard Hooks** | `agent-stack` + `hermes-coder` | [scripts/verify-hygiene.sh](scripts/verify-hygiene.sh), [docs/WORKFLOW_BLUEPRINT.md](docs/WORKFLOW_BLUEPRINT.md) | `AGENTS.md`, `BRIEF.md`, `FEATURE_MAP.md`, `GARDENING_QUEUE.md`, Human Merge Gate PR template, `hermes hooks` + Git `pre-commit` hygiene gate, `hermes verify` + 4-layer local zero-billing E2E (`static -> unit -> live API -> headless Playwright`) + PR Actions CI |

---

## 3. End-to-End Native `pstack`-in-Hermes Workflow (`ASPIRING`)

```text
[Stage 0: Strategic Recall & Task Intake (second-brain MCP + Kanban)]
  second-brain MCP (`get_context_pack`, `search_notes`) -> Trust Ladder & One-Way Door check
  -> `handoff/BRIEF.md` + `docs/FEATURE_MAP.md` + Hermes Kanban card (`ready`, `--max 1`)
                                |
                                v
[Stage 1: Continuous Builder Session (Hermes `pstack` Profile - `/poteto-mode`)]
  - Understand & map impact: `/how`, `/why`, `/blast-radius` supercharged by `graphify` MCP (`affected`, `god_nodes`)
  - Implement inside hardened Docker / `hermes worktree`: `/tdd`, `/correct`, `/statechart`
  - Clean & verify live artifact: `/no-comments` (`comment-sicko` via `delegate_task`)
    -> `hermes verify` + 4-layer local E2E (static/hygiene -> unit -> live API -> headless Playwright)
    -> Deterministic `scripts/verify-hygiene.sh` + Git `pre-commit` hook (HARD GATE before review)
                                |
                                v  Fresh disposable context (Hermes "Subagents Know Nothing")
[Stage 2: Cross-Vendor Adversarial Review (Hermes `delegate_task` -> `@interrogator`)]
  - Different model family from builder (e.g., Gemini 4 Neon via Google AI Ultra OAuth/API vs Claude/GPT builder)
  - Runs `/interrogate` + `graphify` (`get_pr_impact`) + `comment-sicko` + `/unslop`
  - Returns strict JSON matching `contracts/review.schema.json` (`PASS` | `NEEDS_FIX`, `MAX_RETRIES=3`)
                                |
                                v
[Stage 3: Persist, Reflect & Human Merge Gate]
  - Durable strategic lessons -> `second-brain` MCP (`write_memory`)
  - Systemic anti-patterns -> `handoff/GARDENING_QUEUE.md` (promoted to lint/CI rules)
  - Periodic reflection over native Hermes SQLite `state.db` -> `custom-skills/`
  - Kanban card -> `review`; Human executes active bounded PR review & final merge
```

---

## 4. Repository Structure

```text
hermes-stack/
├── AGENTS.md                        # Prototype repository contract and anti-vaporware invariants
├── ARCHITECTURE.md                  # Five-layer hermes-stack blueprint, gap closure, and trust boundaries
├── CHANGELOG.md                     # Evolution history (v1.0.0 -> v1.0.1-legacy -> v2.0.0-prototype)
├── LICENSE                          # MIT License
├── README.md                        # System overview, prototype caution, gap matrix, workflow, and graduation gate
├── config/
│   ├── SOUL.prototype.md            # Native pstack-in-Hermes builder/coordinator persona prototype
│   └── config.prototype.yaml        # Portable Hermes v1.0.2+ config (Docker sandbox, second-brain + graphify MCP, Kanban, caching)
├── contracts/
│   └── review.schema.json           # JSON Schema (Draft 2020-12) for fresh-context @interrogator delegate_task output
├── docs/
│   ├── PROVIDER_AUTH_MATRIX.md      # Verified multi-vendor auth matrix, Dec 9 Google AI Ultra OAuth pilot, and data boundaries
│   └── WORKFLOW_BLUEPRINT.md        # Complete Cursor-to-Hermes pstack mapping, second-brain reconfiguration, RAM budget, and graduation checklist
└── scripts/
    └── verify-hygiene.sh            # Deterministic static validator (hygiene, privacy, dashes, JSON & YAML syntax)
```

---

## 5. Validation and Graduation Gate

### 5.1 What Is Verified Today (Static Only)

Run `bash scripts/verify-hygiene.sh` to verify every prototype artifact deterministically:

| Check | Scope | Status |
|---|---|---|
| **Git & Secret Hygiene** | Whitespace, conflict markers, zero `.env`/`auth.json`/`*.db` files, zero raw secret patterns | **VERIFIED (`verify-hygiene.sh`)** |
| **Privacy & Style Hygiene** | Zero hardcoded personal home paths, zero em/en dashes in Markdown | **VERIFIED (`verify-hygiene.sh`)** |
| **Contract & Config Syntax** | Valid JSON (`contracts/review.schema.json`) and valid YAML (`config/config.prototype.yaml`) | **VERIFIED (`verify-hygiene.sh`)** |
| **Live Hermes `v1.0.2+` + `pstack` Runtime** | Real `/context` token budget (`60` skills + `21` MCP tools), Docker MCP stdio bridging, cross-vendor `delegate_task` E2E | **`UNVERIFIED / ASPIRING`** |

### 5.2 Graduation Criteria (`PROTOTYPE` -> `ACTIVE`)

Do **not** write live installers, vendor `pstack/`, or migrate daily work off `agent-stack` until **all 5 gates** are empirically verified (`PASS`):

1. **Provider Stability Post-Pilot (After Jan 9, 2027):** Google's post-pilot policy for the Google AI Ultra Hermes OAuth integration (continuation, pricing, non-Ultra eligibility, and privacy terms) is clear, and a reliable second vendor slot exists for true cross-family `@poteto` vs `@interrogator` review.
2. **Hermes `v1.0.2+` `/context` Token Budget Audit:** Local Hermes is upgraded from `v0.23.6` to `v1.0.2+` and real Turn-1 `/context` input token overhead with `60` `pstack` skill metadata entries + `second-brain` (`9` tools) + `graphify` (`12` tools) is measured empirically (`~20k-26k` estimated prefix) with verified `prompt_caching.cache_ttl: auto` hit rates.
3. **Cross-Vendor `delegate_task` Proof:** Verified that Hermes `delegate_task` cleanly isolates `@interrogator` in fresh context on a different model family and reliably returns JSON valid against [contracts/review.schema.json](contracts/review.schema.json).
4. **Reconfigured Companion MCP Proof:** `second-brain-engine` and `graphify` stdio MCP servers boot cleanly inside the Hermes `pstack` profile alongside hardened Docker terminal execution without host path leaks or container startup timeouts.
5. **Net Subtraction Rule:** Activating `hermes-stack` retires OpenBot and freezes `agent-stack` so total active daily engineering stacks remains `1`.

---

## 6. Documentation Reading Order

1. [README.md](README.md) - Prototype status, Gen 1-3 lineage, gap-closure matrix, 5-layer overview, and graduation criteria.
2. [ARCHITECTURE.md](ARCHITECTURE.md) - Five-layer decomposition, component contracts, memory boundaries, token-budget honesty, and failure modes.
3. [docs/WORKFLOW_BLUEPRINT.md](docs/WORKFLOW_BLUEPRINT.md) - Cursor-to-Hermes `pstack` mapping, `second-brain` & `graphify` integration, Kanban + 4-layer local E2E flow, RAM budget, and pre-graduation verification checklist.
4. [docs/PROVIDER_AUTH_MATRIX.md](docs/PROVIDER_AUTH_MATRIX.md) - Verified native Hermes authentication matrix (Google AI Ultra OAuth pilot, Unpaid Services data boundary, multi-vendor pairing, and zero-billing fallbacks).
5. [contracts/review.schema.json](contracts/review.schema.json) - Machine-readable JSON Schema contract for fresh-context `@interrogator` `delegate_task` output.
6. [config/config.prototype.yaml](config/config.prototype.yaml) and [config/SOUL.prototype.md](config/SOUL.prototype.md) - Portable Hermes `v1.0.2+` `pstack` profile config and persona prototypes.
7. [CHANGELOG.md](CHANGELOG.md) - Evolution log including `v1.0.1-legacy` archival pointer.

---

## 7. References and Provenance

| Component | Upstream Reference | Notes |
|---|---|---|
| **Hermes Agent (`v1.0.0` - `v1.0.2` Olympus Release)** | [NousResearch/hermes-agent](https://github.com/NousResearch/hermes-agent) | Open-source autonomous agent harness (MIT) |
| **pstack Methodology & Skills** | [backnotprop/pstack](https://github.com/backnotprop/pstack) / Lauren Tan (`@poteto`) | `60` skills, `24` principles, `comment-sicko`, Inverse Pyramid (MIT) |
| **Google AI Ultra Eligible Coding Agents Pilot** | [Google Blog (Dec 9, 2026)](https://blog.google/innovation-and-ai/technology/developers-tools/google-ai-ultra-eligible-coding-agents/) & [Google AI Studio Docs](https://aistudio.google.com/docs/google-ai-plan-in-other-apps) | 30-day pilot (Dec 9, 2026 - Jan 9, 2027) for 7 agents including Hermes Agent |
| **Agent Skills Specification** | [agentskills.io](https://agentskills.io) | Portable `SKILL.md` discovery format supported natively by Hermes |
| **Companion MCP Engines** | `npcmaul/second-brain-engine` & `graphify` | Local Obsidian SQLite FTS5 MCP (`9` tools) + structural code-graph MCP (`12` tools) |
