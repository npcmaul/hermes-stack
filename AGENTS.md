# Repository Contract (`hermes-stack` - Gen 3 Prototype Blueprint)

This repository is an `ASPIRING` / `PROTOTYPE` architecture blueprint for **`hermes-stack`**, the Gen 3 evolution of `dotfiles` (Gen 1) and `agent-stack` (Gen 2).
`hermes-stack` integrates unmodified `backnotprop/pstack` (`60` skills, `24` principles, `comment-sicko`, hard hygiene gates) natively inside **Hermes Agent `v1.0.2+`**, while filling the residual gaps of both `pstack` and `agent-stack` using proven `hermes-coder` components (Hermes Kanban, `graphify` MCP, reconfigured `second-brain-engine` MCP, hardened Docker/worktree isolation, local 4-layer E2E verification, and native cross-vendor `delegate_task`).
Daily production execution currently remains on `agent-stack` + `second-brain-engine`; this repository holds architecture blueprints, machine-readable contracts, and portable prototype configs ahead of implementation.

## Invariants
- Keep every document, badge, and status claim explicitly labeled `PROTOTYPE` or `ASPIRING` until live runtime verification passes on host.
- Do not add hollow or unverified installer scripts (`install.sh` stubs), external `agy` runtime bindings, or fake `100/100 PASS` runtime badges.
- Keep upstream `pstack` methodology unmodified when later vendored; isolate personal skills under `custom-skills/` and fill gaps through Hermes-native subsystems (`kanban`, `graphify`, `second-brain`, `hooks`, `verify`, `delegate_task`).
- Never commit `.env`, `auth.json`, `state.db`, `kanban.db`, API tokens, private keys, or hardcoded local user paths.
- Use `~` or `$HOME` in every committed template, contract, script, and doc.
- Use plain dashes (`-`, never em or en dashes) and put one sentence per line in long Markdown files.
- Keep commits clean with zero agent attribution or `Co-Authored-By` trailers.
- Run `bash scripts/verify-hygiene.sh` before committing or pushing.
