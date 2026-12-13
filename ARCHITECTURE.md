# System Architecture Blueprint (`hermes-stack` - `PROTOTYPE / ASPIRING`)

> [!CAUTION]
> This document defines the **target architecture (`ASPIRING`)** for **`hermes-stack`**: native `backnotprop/pstack` execution inside **Hermes Agent `v1.0.2+`**, with residual workflow gaps filled by `hermes-coder` infrastructure (`kanban`, `graphify` MCP, reconfigured `second-brain-engine` MCP, hardened Docker containment, and 4-layer local E2E verification).
> No live installer, vendored `pstack/` copy, or `agy` runtime binding is implemented in this prototype phase.
> Active daily engineering remains on `npcmaul/agent-stack` (`v2.2.1`).

---

## 1. Architectural Principles

1. **Native `pstack` Inside Hermes (Zero Wrapper Layer):** Unlike Gen 2 (`agent-stack`), which wrapped `agy` inside OpenBot Desktop GUI, `hermes-stack` runs unmodified `backnotprop/pstack` (`60` skills, `24` principles, `comment-sicko`) **natively inside Hermes Agent `v1.0.2+`**.
   Because all execution happens inside Hermes, Hermes's native SQLite `FTS5` `state.db`, hardened Docker terminal sandbox, Kanban board, and `delegate_task` subagents operate on the **real** coding trajectory with zero subprocess blindness.
2. **Gap Closure by Subtraction & Composition:** Rather than inventing a rival methodology, `hermes-stack` keeps `pstack` verbatim for engineering discipline (`/how`, `/tdd`, `/correct`, `/no-comments`, `/interrogate`, Inverse Pyramid) and fills every real gap of `pstack` and `agent-stack` using proven `hermes-coder` components:
   - Persistent multi-task queuing -> **Hermes Kanban** (`~/.hermes/kanban.db`, `--max 1`)
   - Structural code-graph blast-radius -> **`graphify` MCP** (`12` tools)
   - Cross-project strategic memory -> **Reconfigured `second-brain-engine` MCP** (`9` tools)
   - True container isolation on `15 GiB` RAM -> **Hardened Docker sandbox** (`3584 MB` RAM, zero Electron GUI) + `hermes worktree`
   - Zero-billing live artifact verification -> **`hermes verify` + 4-layer local E2E verification** + GitHub Actions PR gate
   - Native cross-vendor adversarial review -> **Hermes fresh-context `delegate_task`** (different vendor model for `@interrogator` vs `@poteto` builder)
3. **Single Memory Hierarchy (Zero Duplication):** Cross-project strategic decisions live exclusively in `second-brain-engine` MCP.
   Structural dependency topology lives in `graphify` MCP.
   Per-repo behavioral truth lives in the codebase (`docs/FEATURE_MAP.md`, strict types, lints, automated tests).
   Hermes's bounded `MEMORY.md` (~2,200 chars), `USER.md` (~1,375 chars), and SQLite `FTS5` `state.db` hold workflow taste and searchable session history; Hermes's optional `memory-wiki` plugin and duplicate per-repo `docs/wiki/INDEX.md` are explicitly disabled.
4. **Hard Gates > Soft Rules:** Prose instructions never substitute for deterministic enforcement.
   Git `pre-commit` hooks, `hermes hooks`, `scripts/verify-hygiene.sh`, `hermes verify`, strict linters/typecheckers, and JSON Schema validation ([contracts/review.schema.json](contracts/review.schema.json)) enforce quality mechanically.
5. **Honest Token & Prompt-Cache Budgeting:** Loading `60` `pstack` skill metadata entries (even with Hermes's tiered on-demand loading) plus `21` MCP tool schemas (`9` `second-brain` + `12` `graphify`) on top of Hermes's ~14k-18k base prompt yields an estimated **`~20k-26k` Turn-1 input prefix** (`UNKNOWN` exact figure until measured via `/context` on `v1.0.2+`).
   Therefore, `prompt_caching.cache_ttl: auto`, a static `<= 60`-line `SOUL.md` prefix, and providers with high context/caching support are **hard architectural requirements** (excluding ChatGPT Free `openai-codex`).
6. **15 GiB Solo Workstation Discipline:** Headless CLI/TUI + optional lightweight gateway only (no Hermes Desktop Electron GUI), hardened Docker container capped at `3584 MB` RAM / `2` CPUs / `1g` `/dev/shm` / `--pids-limit=256`, `delegation.max_concurrent_children: 1`, and Kanban `--max 1` sequential dispatch.

---

## 2. Five-Layer Decomposition (`ASPIRING`)

| Layer | Name | Source Heritage | Prototype Artifacts | Key Invariants |
|---|---|---|---|---|
| **L0** | **Runtime, Containment & Safety** | `hermes-coder` + Hermes `v1.0.2+` | [config/config.prototype.yaml](config/config.prototype.yaml) | `dashboard.sessions: gateway`, no Desktop GUI, hardened Docker backend (`3584 MB` RAM, `2` CPU, `1g` `/dev/shm`, `docker_mount_cwd_to_workspace: false`, `docker_forward_env: []`, `--pids-limit=256`), `hermes worktree`, `hermes security` (OSV audit), `hermes pause`/`resume` |
| **L1** | **Profile Identity & Static Prefix** | `agent-stack` + `hermes-coder` | [config/SOUL.prototype.md](config/SOUL.prototype.md) | Sticky `pstack` profile (`<= 60`-line static append-only prefix for prompt cache warmth), zero sycophancy, bounded `MEMORY.md` / `USER.md` |
| **L2** | **Unmodified `pstack` Skills & Multi-Vendor Subagents** | `agent-stack` (`backnotprop/pstack`) + Hermes `delegate_task` | [contracts/review.schema.json](contracts/review.schema.json), [docs/PROVIDER_AUTH_MATRIX.md](docs/PROVIDER_AUTH_MATRIX.md) | `60` unmodified `pstack` skills copied cleanly (`cp -a`, never symlinked, for Docker `hermes-skills-safe` compatibility) + `custom-skills/` (`0` collisions) + `comment-sicko` + fresh-context cross-vendor `@interrogator` (`delegate_task`, `max_concurrent_children: 1`) |
| **L3** | **Gap-Filler MCPs, Kanban & Native Telemetry** | `hermes-coder` + `second-brain-engine` + `graphify` | [config/config.prototype.yaml](config/config.prototype.yaml), [docs/WORKFLOW_BLUEPRINT.md](docs/WORKFLOW_BLUEPRINT.md) | Reconfigured `second-brain` stdio MCP (`9` tools, decoupled from OpenBot/`agy`), `graphify` stdio MCP (`12` tools), shared Hermes Kanban (`~/.hermes/kanban.db`, `--max 1`), native SQLite `FTS5` `state.db` reflection (`memory_wiki` disabled) |
| **L4** | **Project Contract, 4-Layer Local E2E & Hard Hooks** | `agent-stack` + `hermes-coder` | [scripts/verify-hygiene.sh](scripts/verify-hygiene.sh), [docs/WORKFLOW_BLUEPRINT.md](docs/WORKFLOW_BLUEPRINT.md) | `AGENTS.md`, `BRIEF.md`, `FEATURE_MAP.md`, `GARDENING_QUEUE.md`, Human Merge Gate PR template, `hermes hooks` + Git `pre-commit` hygiene gate, `hermes verify` + 4-layer local zero-billing verification (`static -> unit -> live API -> Playwright E2E`) + PR Actions CI |

---

## 3. Component Contracts

| Component | Path | Purpose | Validation Mechanism | Implementation State |
|---|---|---|---|---|
| **Profile Config Prototype** | [config/config.prototype.yaml](config/config.prototype.yaml) | Portable Hermes `v1.0.2+` `pstack` profile wiring Docker sandbox, `prompt_caching`, `second-brain` MCP, `graphify` MCP, Kanban, and cross-vendor slots | YAML syntax validation in [scripts/verify-hygiene.sh](scripts/verify-hygiene.sh) | `PROTOTYPE` (not deployed) |
| **Builder/Coordinator Persona** | [config/SOUL.prototype.md](config/SOUL.prototype.md) | Static `<= 60`-line persona binding `/poteto-mode`, `second-brain` recall, `graphify` impact checks, Kanban tracking, hygiene gates, and fresh-context `@interrogator` delegation | Markdown hygiene check in [scripts/verify-hygiene.sh](scripts/verify-hygiene.sh) | `PROTOTYPE` (not deployed) |
| **Interrogator Output Schema** | [contracts/review.schema.json](contracts/review.schema.json) | Machine-readable JSON Schema (Draft 2020-12) enforced on fresh-context `@interrogator` `delegate_task` responses (`PASS`/`NEEDS_FIX`, `blocking_issues`, `lessons_learned`) | JSON syntax validation in [scripts/verify-hygiene.sh](scripts/verify-hygiene.sh) | `PROTOTYPE` (schema valid) |
| **Static Hygiene Gate** | [scripts/verify-hygiene.sh](scripts/verify-hygiene.sh) | Enforces whitespace hygiene, secret/env/db blocking, anti-cheating diff checks, zero `/home/<user>` leaks, zero non-plain dashes, and valid JSON/YAML | Executed directly (`bash scripts/verify-hygiene.sh`) | **ACTIVE & VERIFIED** |
| **Symmetrical Installer & Vendored `pstack/`** | Deferred until Graduation Gate | Syncs `pstack/` (`cp -a` for Docker safe-mount), `custom-skills/`, `SOUL.md`, `config.yaml`, hooks, and workspace templates into `~/.hermes/profiles/pstack/` | Pending Graduation Gate (`v1.0.2+` live tests) | `ASPIRING` (intentionally omitted) |

---

## 4. Trust Boundaries and Failure Modes

### 4.1 Trust Boundaries

- **Public Repository (`hermes-stack`):** Portable specs, schemas, and templates with zero secrets, zero hardcoded `/home/<user>` paths, and zero runtime state.
- **Host Hermes State (`~/.hermes/`, `ASPIRING`):** Holds provider credentials (`.env`, `auth.json`), `state.db`, `kanban.db`, and isolated `profiles/pstack/`; strictly outside Git.
- **Hardened Docker Execution Container (`L0`):** Isolates shell execution (`3584 MB` RAM, zero forwarded host env vars, `--pids-limit=256`); host-side MCP servers (`second-brain`, `graphify`) run under Hermes's host process with guarded path boundaries, never mounting raw credentials into the container.
- **Data-Privacy Boundary:** Google's Dec 9, 2026 - Jan 9, 2027 Google AI Ultra third-party OAuth pilot falls under **Unpaid Services** terms (prompts and code may be logged for product/model improvement).
  Confidential, client, or proprietary repositories MUST route exclusively through paid zero-retention API keys.
- **Cron & Unattended Automation Boundary:** Scheduled `hermes cron` jobs may run ONLY deterministic scripts (`verify-hygiene.sh`, `hermes security`, `git status` digests) or metered paid API keys, never consumer OAuth coding loops.

### 4.2 Failure Modes and Mitigations

| Failure Mode | Root Cause | Mitigation in `hermes-stack` |
|---|---|---|
| **Turn-1 Context Bloat (`~20k-26k` tokens)** | `60` `pstack` skill metadata entries + `21` MCP tool schemas (`second-brain` + `graphify`) + Hermes base prompt | Static `<= 60`-line `SOUL.md`, mandatory `prompt_caching.cache_ttl: auto`, tiered on-demand skill loading, and mandatory pre-graduation `/context` audit on `v1.0.2+` |
| **Docker Safe-Mount Skips Symlinked Skills** | Proven in `v1.0.1-legacy`: Hermes `hermes-skills-safe` intentionally skips symlinked skill directories when mounting `/root/.hermes/skills:ro` | Future installer MUST copy `pstack/skills/` and `custom-skills/` via `cp -a`, never symlinks |
| **Cold Docker Image Pull Timeouts** | Proven in `v1.0.1-legacy`: pulling `nousresearch/hermes-sandbox:desktop` cold exceeds Hermes's `60s` cgroup probe / `120s` run timeout | Mandatory explicit `docker pull` preflight step before first session |
| **Same-Vendor Review Blindspots** | Builder and reviewer sharing one model family miss shared biases | Configure `@poteto` builder and `@interrogator` `delegate_task` on **distinct model families** (see [docs/PROVIDER_AUTH_MATRIX.md](docs/PROVIDER_AUTH_MATRIX.md)) |
| **OAuth Pilot Expiry or 7-Day Token Drop** | Google AI Ultra pilot expires Jan 9, 2027 or 7-day OAuth token expires mid-workflow | Explicit `hermes fallback` chain + provider-agnostic profile config so swapping models never breaks skills, MCPs, or Kanban |
| **RAM Saturation on `15 GiB` Host** | Concurrent subagents + Playwright + Docker container + Desktop GUI | No Hermes Desktop GUI, `delegation.max_concurrent_children: 1`, Kanban `--max 1`, and `3584 MB` container memory cap |
