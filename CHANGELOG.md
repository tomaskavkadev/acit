# Changelog

## 0.1.0 — 2026-12-07

### Breaking changes

Existing installs need the steps in [INSTALL.md, "Upgrading from 0.0.x"](INSTALL.md#upgrading-from-00x).

- **One plugin.** acit-ultimate and acit-dev are retired; `acit` now contains everything acit-ultimate had
  (72 skills, 53 agents). Users of the retired plugins switch to `acit`: commands become `/acit:<skill>` and
  MCP tool names `mcp__plugin_acit_*` (see INSTALL.md, "Coming from acit-ultimate or acit-dev").

- **`.agents/` removed.** The plugin no longer ships the `.agents/agents` and `.agents/skills` mirror, and
  `install.sh` no longer copies it into a project; it now takes host names (`claude`, `codex`,
  `antigravity`) instead of a project directory. Copies made by the old installer stop receiving updates.
- **Skills renamed.** Every skill dropped the `acit:` prefix from its name (`acit:de-verify` → `de-verify`),
  and `tool-agent-browser` was renamed to `agent-browser` to match the Agent Skills spec.
- **sequential-thinking removed.** `mcp-sequentialthinking-tools` is no longer in `.mcp.json`, and no agent
  lists its tools.
- **osgrep and tldr removed.** The code-intel hooks no longer start or refresh osgrep and tldr, and the
  code-intel skill no longer uses them (nor cx).
- **codegraph off by default.** The hooks no longer install the codegraph CLI or register its MCP server,
  and agents no longer call it. It is optional and used only by the `code-search` subagent; see
  `skills/code-intel/references/optional-tools.md`.

### Added

- Hooks: an action guard that asks before payments, outgoing messages and production deploys
  (`ACIT_GUARD=off` disables it, e.g. in CI; on Codex, which cannot ask, it denies with a reason), and a Stop hook that continues a run while an active outcome
  has tasks in progress (at most 3 times for the same tasks).
- Packaging for Codex CLI and Antigravity CLI (`dist/`, `.codex-plugin/`), and a multi-host `install.sh`.
- `code-search` subagent; optional codegraph and semble behind it.
- Plugin evals in `evals/`.
- `shellcheck` and `yq` skills (previously only in acit-ultimate, as `tool-shellcheck` and `tool-yq`).

### Changed

- Code intelligence is Grep-first with frugal search rules; Serena (pinned to v2.1.0) is for symbol edits.
- `disable-model-invocation`: 67 of the 72 skills had it. It stays on the five side-effect skills
  (`fn-billing`, `mk-distribute`, `mk-email`, `ops-deploy`, `sl-outreach`) and was removed from the other 62,
  which the model can now invoke; the action guard asks before the risky command itself. `agent-browser`,
  `code-intel`, `de-verify`, `shellcheck` and `yq` never had it.
- Instructions use plain rules with reasons instead of capitalised MUST/NEVER; the longest skills were split
  into references; every skill carries `license`, `compatibility`, `metadata` and `effort`.
- Prompt templates moved from `agents/templates/` to `skills/shared-references/agent-templates/`, so they
  are no longer loaded as agents.
