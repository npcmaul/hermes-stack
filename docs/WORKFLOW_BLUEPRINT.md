# `hermes-stack` End-to-End Workflow Blueprint (`PROTOTYPE / ASPIRING`)

> [!CAUTION]
> **ASPIRING BLUEPRINT - NOT YET DEPLOYED OR RUNTIME-VERIFIED.**
> Active daily execution currently stays on `npcmaul/agent-stack` (`v2.2.1`) + `npcmaul/second-brain-engine`.
> This blueprint specifies how unmodified `backnotprop/pstack` integrates natively inside **Hermes Agent `v1.0.2+`** while `hermes-coder` subsystems close every residual gap of `pstack` and Gen 2 `agent-stack`.

---

## 1. Cursor-to-Hermes `pstack` Harness Mapping

Just as `agent-stack` mapped Cursor's `pstack` idioms onto Antigravity (`agy`), `hermes-stack` maps unmodified `pstack` directly onto native Hermes Agent `v1.0.2+` primitives - eliminating the OpenBot Desktop wrapper and recovering native cross-vendor subagents:

| `pstack` Concept (Cursor Upstream) | Gen 2 (`agent-stack` on `agy` + OpenBot) | Gen 3 (`hermes-stack` Native in Hermes `v1.0.2+`) |
|---|---|---|
| **Global Rules & Persona** | `~/.gemini/AGENTS.md` + OpenBot GUI prompt | `~/.hermes/profiles/pstack/SOUL.md` (`<= 60` lines, static append-only, synced declaratively from Git) |
| **60 Unmodified `pstack` Skills + `custom-skills/`** | Symlinked to `~/.agents/skills/` + per-agent OpenBot dirs | Copied via `cp -a` (never symlinked, for Docker `hermes-skills-safe`) into `~/.hermes/profiles/pstack/skills/` using Hermes's native `agentskills.io` tiered loader |
| **Continuous Builder (`/poteto-mode`)** | OpenBot `@poteto` bot on Claude | Main Hermes `pstack` profile session (continuous context + `hermes worktree` feature branch) |
| **`comment-sicko` (`/no-comments`)** | Registered at `~/.gemini/config/agents/comment-sicko.md` | Isolated Hermes `delegate_task` subagent seeded with `comment-sicko.md` prompt |
| **Fresh-Context Cross-Vendor `/interrogate`** | Separate OpenBot `@interrogator` bot (`gemini-4-neon-xhigh`) because `agy` `invoke_subagent` lacked vendor slugs | Native Hermes `delegate_task` child (zero inherited parent history: *"Subagents Know Nothing"*) pinned to a **different vendor model** returning JSON matching [contracts/review.schema.json](../contracts/review.schema.json) |
| **Sandbox Containment** | `openbot-sandbox` (`HOME` override + `systemd-run`, no OS namespace) | Hardened persistent Docker container (`3584 MB` RAM, `2` CPU, `1g` `/dev/shm`, `--pids-limit=256`, `docker_forward_env: []`) + `hermes egress` firewall |
| **Transcript Failure Mining** | External `scripts/mine-transcripts.py` parsing `agy` `transcript.jsonl` | Native Hermes SQLite `FTS5` `state.db` session search + periodic reflection (Hermes sees 100% of the coding trajectory natively) |
| **Hard Hygiene Gates** | `scripts/verify-hygiene.sh` + Git `pre-commit` hook + GitHub CI | Same deterministic `scripts/verify-hygiene.sh` + Git `pre-commit` + `hermes hooks` + `hermes verify` + 4-layer local E2E + PR Actions gate |

---

## 2. How `hermes-coder` Subsystems Fill `pstack`'s Gaps

`pstack` defines rigorous engineering discipline inside a single coding task, but intentionally leaves multi-task operations, cross-project memory, dependency graphs, and local E2E verification outside its scope.
`hermes-stack` closes those gaps systematically:

### 2.1 Persistent Multi-Task Orchestration: Hermes Kanban
- Stored locally at `~/.hermes/kanban.db` with strict sequential dispatch (`--max 1`) to respect the `15 GiB` RAM ceiling.
- Lifecycle: `triage -> todo -> ready -> running -> review -> done`.
- A card cannot move from `running` to `review` without a valid [contracts/review.schema.json](../contracts/review.schema.json) payload showing `hygiene_gate: "PASS"`, `review_verdict: "PASS"`, and live verification commands.

### 2.2 Reconfigured `second-brain-engine` MCP (Cross-Project Strategic Memory)
- In Gen 2, `second-brain-engine` was wired around Antigravity SessionStart hooks and OpenBot `agy` configs.
- In `hermes-stack`, `second-brain-engine` is reconfigured as a clean, harness-agnostic stdio MCP server (`9` guarded FastMCP tools) directly inside `~/.hermes/profiles/pstack/config.yaml`:
  - **Pre-Code Recall:** Always call `list_context_packs`, `get_context_pack`, and `search_notes` before `/how` or major refactors.
  - **Post-Merge Persistence:** Persist only verified, durable strategic decisions and root-cause lessons via `write_memory` / `update_memory` (`expected_hash`).
  - **Zero Duplication Rule:** Disable Hermes's optional `memory-wiki` plugin and do **not** create separate `docs/wiki/INDEX.md` layers; `second-brain` owns cross-project strategic memory while each repo's codebase + `docs/FEATURE_MAP.md` owns technical truth.

### 2.3 Structural Code Intelligence: `graphify` MCP
- Registered natively in `~/.hermes/profiles/pstack/config.yaml` (`12` tools: `query_graph`, `affected`, `get_node`, `get_section`, `get_neighbors`, `get_community`, `god_nodes`, `graph_stats`, `shortest_path`, `list_prs`, `get_pr_impact`, `triage_prs`).
- Directly upgrades three core `pstack` workflows:
  1. `/how` and `/architect`: Inspect `god_nodes`, `get_community`, and `shortest_path` before reading hundreds of files.
  2. `/blast-radius`: Run `affected` and `get_neighbors` for exact structural impact before modifying shared abstractions.
  3. `/interrogate` (`@interrogator` subagent): Run `get_pr_impact` alongside diff review to expose missed downstream callers.

### 2.4 Zero-Billing 4-Layer Local Verification + `hermes verify`
- Replaces credit-capped SaaS testing services with a deterministic local pipeline matching Lauren Tan's V5 verification philosophy:
  1. **Layer 1 (Static & Hygiene):** `scripts/verify-hygiene.sh`, `hermes verify`, strict linter/typechecker (`ruff`/`mypy` or ESLint/TypeScript).
  2. **Layer 2 (Unit & Property):** Unit suite + property-based tests (`Hypothesis` / `fast-check`) + `pstack` `/statechart` where state machines exist.
  3. **Layer 3 (Live API / Runtime):** Exercise real running server endpoints or CLI outputs (`principle-prove-it-works`).
  4. **Layer 4 (Headless E2E & PR Gate):** Headless Playwright Chromium E2E locally + zero-billing GitHub Actions PR gate uploading failure traces.

### 2.5 Operational Guardrails Native to Hermes `v1.0.2+`
- **`hermes worktree`:** Clean branch/worktree isolation and automatic cleanup of merged branches.
- **`hermes security`:** Supply-chain vulnerability scanning (OSV.dev) for venvs, plugins, and MCP servers.
- **`hermes approvals`:** Mine approval history into explicit allowlist rules instead of running blind `--yolo`.
- **`hermes pause` / `hermes resume`:** Instant emergency kill switch halting cron/Kanban dispatch and gateway turns.
- **Gateway (CLI/TUI + Optional Mobile Chat):** Async status notifications and Human Merge Gate alerts via Telegram/Signal/Web (`dashboard.sessions: gateway`) without running Hermes Desktop Electron GUI.

---

## 3. Honest Token Budget & Performance Risk Disclosure

Integrating `60` unmodified `pstack` skills + `21` MCP tools (`9` `second-brain` + `12` `graphify`) natively inside Hermes carries a **real, non-trivial Turn-1 context cost**:

- Hermes baseline prompt + built-in tool schemas: `~14,000-18,000` input tokens.
- `60` `pstack` skill metadata headers (even under tiered on-demand loading) + `21` MCP tool JSON schemas: estimated `+6,000-8,000` input tokens.
- **Estimated Turn-1 Fixed Prefix:** **`~20,000-26,000` input tokens** (`UNKNOWN` exact number until measured empirically via `/context` on Hermes `v1.0.2+`).

**Required Architectural Mitigations:**
1. `prompt_caching.cache_ttl: auto` is **mandatory** so the fixed `<= 60`-line `SOUL.md` + skill metadata + MCP schema prefix stays cache-warm across turns.
2. Providers with tiny free-tier windows (such as ChatGPT Free `openai-codex`) are **explicitly disqualified**; see [PROVIDER_AUTH_MATRIX.md](PROVIDER_AUTH_MATRIX.md).
3. If empirical `/context` measurement exceeds acceptable cache/cost ceilings, non-core MCPs (`graphify`) or skill packs must be profile-scoped or lazy-enabled per project.

---

## 4. Resource Budget (`15 GiB` RAM Solo Workstation)

| Component | Target Mode | Hard Budget / Invariant |
|---|---|---|
| **Hermes `v1.0.2+` Core + Gateway** | Headless CLI/TUI + optional messaging gateway | **No Hermes Desktop Electron GUI** |
| **Hardened Docker Execution Container** | Persistent sandbox (`terminal.backend: docker`) | `3584 MB` RAM, `2` CPU, `1g` `/dev/shm`, `--pids-limit=256`, pre-pulled image |
| **Companion MCP Servers (`second-brain`, `graphify`)** | Host-side stdio FastMCP | Lightweight Python + SQLite FTS5 / graph index (`< 300 MiB` combined) |
| **Subagent & Kanban Concurrency** | Strict sequential turn-taking | `delegation.max_concurrent_children: 1`, Kanban `--max 1` |

---

## 5. ToS-Safe Cron & Background Automation Policy

- **Allowed in Unattended `hermes cron`:** Deterministic scripts (`verify-hygiene.sh`, `hermes security`, `git status` digests, `state.db` failure summaries) and LLM routines explicitly routed through a **metered paid API key**.
- **Forbidden in Unattended `hermes cron`:** Consumer OAuth coding loops (including consumer Google AI Ultra pilot OAuth or consumer Codex OAuth) running unattended 24/7.

---

## 6. Pre-Graduation Empirical Verification Checklist (`UNKNOWN` Items)

Every item below MUST produce an empirical `PASS` before writing `scripts/install.sh`, vendoring `pstack/`, or retiring `agent-stack`:

1. **Hermes `v1.0.2+` Upgrade:** Upgrade local Hermes from `v0.23.6` to `v1.0.2+` and verify `dashboard.sessions: gateway` and `X-Webhook-Signature-V2` compatibility.
2. **Real `/context` Measurement:** Load `60` `pstack` skills + `second-brain` MCP + `graphify` MCP in a test profile, run `/context`, and confirm Turn-1 token size and prompt-cache hit rates.
3. **Post-Jan 9, 2027 Google OAuth Pilot Verdict:** Confirm Google's post-pilot permanence, pricing, eligibility, and privacy terms for Hermes Agent, and verify a second vendor slot for cross-family `@interrogator` review.
4. **Docker Safe-Mount + Host MCP Interop:** Verify `cp -a` skill copying passes `hermes-skills-safe` inside Docker while host-side `second-brain` and `graphify` MCPs serve cleanly without credential leaks.
5. **Cross-Vendor `delegate_task` Contract Proof:** Execute one real feature build + fresh-context cross-vendor `@interrogator` review validating [contracts/review.schema.json](../contracts/review.schema.json) and `MAX_RETRIES=3` circuit breaking.
6. **Net Subtraction Execution:** Archive OpenBot and freeze `agent-stack` upon graduation so maintained active stacks stays strictly at `1`.
