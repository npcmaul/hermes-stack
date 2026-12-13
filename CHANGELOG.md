# Changelog

All notable changes to `hermes-stack` (formerly `hermes-coder`) are documented in this file.

## [2.0.0-prototype] - 2026-12-13

### Changed
- Renamed target project identity from `hermes-coder` to **`hermes-stack`** to reflect the true Gen 3 objective: integrating unmodified `backnotprop/pstack` natively inside **Hermes Agent `v1.0.2+` ("The Olympus Release")**, while filling the residual gaps of `pstack` and Gen 2 `agent-stack` with proven `hermes-coder` subsystems.
- Pivoted the repository from the legacy `v0.23.6` standalone coding assistant (preserved intact at local Git tag `v1.0.1-legacy`) into an honest, pre-implementation **Gen 3 Blueprint (`PROTOTYPE / ASPIRING`)** while active daily execution remains on `npcmaul/agent-stack` (`v2.2.1`) + `npcmaul/second-brain-engine`.
- Replaced active-runtime claims and `100/100 PASS` benchmark badges with explicit `PROTOTYPE / ASPIRING` banners, honest Turn-1 `/context` overhead disclosure (`60` `pstack` skills + `21` MCP tools), and a 5-point Graduation Gate.
- Retained hardened Docker sandbox isolation (`3584 MB` RAM, `2` CPU, `1g` `/dev/shm`, `--pids-limit=256`, `docker_forward_env: []`) and removed all `agy` delegation bindings because `hermes-stack` targets native multi-vendor execution inside Hermes rather than wrapping host `agy`.

### Added
- Full 5-layer Gen 3 blueprint across [README.md](README.md) and [ARCHITECTURE.md](ARCHITECTURE.md), including the 9-row Gap Closure Matrix mapping `agent-stack`/`pstack` gaps to Hermes Kanban, `graphify` MCP (`12` tools), reconfigured `second-brain-engine` MCP (`9` tools), local 4-layer zero-billing E2E verification, and native cross-vendor `delegate_task`.
- [docs/WORKFLOW_BLUEPRINT.md](docs/WORKFLOW_BLUEPRINT.md) containing the complete Cursor-to-Hermes `pstack` idiom mapping, `second-brain-engine` reconfiguration plan, `graphify`-assisted `/blast-radius` flow, `15 GiB` RAM budget, ToS-safe cron policy, and pre-graduation verification checklist.
- [docs/PROVIDER_AUTH_MATRIX.md](docs/PROVIDER_AUTH_MATRIX.md) documenting native multi-vendor builder/reviewer pairing inside Hermes, Google's Dec 9, 2026 - Jan 9, 2027 Google AI Ultra 30-day OAuth pilot, Unpaid Services data boundaries, and zero-billing fallback chains.
- [contracts/review.schema.json](contracts/review.schema.json) (JSON Schema Draft 2020-12) for structured fresh-context `@interrogator` `delegate_task` handoffs (`PASS`/`NEEDS_FIX`, `blocking_issues`, `lessons_learned`).
- [config/config.prototype.yaml](config/config.prototype.yaml) and [config/SOUL.prototype.md](config/SOUL.prototype.md) targeting Hermes `v1.0.2+` (`pstack` profile, Docker sandbox, `prompt_caching.cache_ttl: auto`, `dashboard.sessions: gateway`, `second-brain` + `graphify` MCPs, `memory_wiki` disabled).
- Upgraded [scripts/verify-hygiene.sh](scripts/verify-hygiene.sh) to deterministically validate JSON contract syntax and YAML prototype syntax alongside git, secret, privacy, and Markdown dash checks.

### Removed
- Removed legacy `v0.23.6` runtime scripts (`scripts/install.sh`, `scripts/smoke-test-benchmark.sh`), legacy Docker profile files, `agy`-delegation skills, and templates from the active tree to avoid shipping stale or hollow scripts alongside a prototype blueprint (all `v1.0.1` files remain accessible via Git tag `v1.0.1-legacy`).

## [1.0.1] - 2026-12-08 (Archived at tag `v1.0.1-legacy`)

### Fixed
- Changed `scripts/install.sh` to copy custom skill directories (`cp -a`) instead of symlinking them for Docker `hermes-skills-safe` compatibility.
- Updated `scripts/smoke-test-benchmark.sh` and Docker cold-pull documentation for Omarchy Linux.

## [1.0.0] - 2026-12-08 (Archived at tag `v1.0.1-legacy`)

### Added
- Initial isolated Hermes `v0.23.6` `coder` profile with hardened Docker sandbox, `second-brain` MCP integration, coding CLI delegation skills, local 4-layer verification skill, and 100-point smoke benchmark.
