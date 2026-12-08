# Installing ACIT

One source, three hosts. The Claude Code layout in this repo is the source of truth;
`scripts/build-hosts.py` generates the Codex and Antigravity packaging
into `.codex-plugin/`, `dist/codex/` and `dist/antigravity/`.

| | Claude Code CLI | Codex CLI | Antigravity CLI (`agy`) |
|---|---|---|---|
| Manifest | `.claude-plugin/plugin.json` | `.codex-plugin/plugin.json` | `dist/antigravity/.antigravity-plugin/plugin.json` |
| Skills | `skills/` (invoke `/<plugin>:<skill>`) | `skills/` (invoke `$acit:<skill>` or `/skills`) | copied into `dist/antigravity/skills/` (invoke `/<skill>`) |
| Subagents | `agents/*.md` | `dist/codex/agents/*.toml`, copied to `~/.codex/agents/` | `dist/antigravity/agents/*.md` (native format) |
| MCP | `.mcp.json` | `dist/codex/mcp.json` (Serena `codex` context) | `dist/antigravity/mcp_config.json` (Serena `ide` context) |
| Hooks | `hooks/hooks.json` | `hooks/hooks.json` (untrusted until approved in `/hooks`) | `dist/antigravity/hooks.json` (no UserPromptSubmit) |
| Side-effect skills | `disable-model-invocation: true` | `skills/<s>/agents/openai.yaml` (`allow_implicit_invocation: false`) | `disable-model-invocation: true` |

Model tiers: agents use the Claude aliases as tier names and are translated per host.

| Tier | Claude Code | Codex | Antigravity |
|---|---|---|---|
| fast | `haiku` (Haiku 5.5) | `gpt-6.2-sol`, effort low | `flash` |
| balanced | `sonnet` (Sonnet 5.5) | `gpt-6.2-sol`, effort medium | `inherit` (session model, typically Gemini 4 Neon) |
| frontier | `opus` (Opus 5.5) | `gpt-6.2-astra`, effort high | `pro` |

## Prerequisites

- `git`, `jq` (hooks), `rg` (ripgrep; Claude Code bundles it, Codex does not), Node.js 20+ with `npx` (Context7), `uv`/`uvx` (Serena).
- Optional: codegraph and semble for the `code-search` subagent, enabled per user; see
  `skills/code-intel/references/optional-tools.md`. Nothing is indexed automatically.

## Upgrading from 0.0.x

0.1.0 changes names and defaults that existing installs rely on (full list in [CHANGELOG.md](CHANGELOG.md)).

- **`.agents/` is gone.** The old `bash install.sh <project-dir>` copied `.agents/agents/`, `.agents/skills/`
  and `.mcp.json` into a project for Codex, OpenCode and Kilo Code. Those copies are no longer updated:
  delete the ACIT files from `<project>/.agents/` and the ACIT servers from that project's `.mcp.json`, then
  install per host as below. `install.sh` now takes host names, not a directory.
- **Skill names changed.** Skills dropped the `acit:` prefix, so `acit:acit:de-verify` is now
  `acit:de-verify`; `tool-agent-browser` is now `agent-browser`. Update prompts, CLAUDE.md/AGENTS.md, `Skill(...)` permission rules and scripts that
  use the old names.
- **sequential-thinking is removed.** Drop permission rules and custom agents that reference
  `mcp__plugin_acit_mcp-sequentialthinking-tools__*` or `mcp__mcp-sequentialthinking-tools__*`.
- **osgrep and tldr are removed.** Nothing starts or refreshes them any more. Stop leftover `osgrep serve` and
  tldr daemon processes, and delete `.osgrep/`, `.tldr/` and `.tldrignore` in projects where you no longer
  use them.
- **codegraph is off by default.** 0.0.x hooks installed the codegraph CLI globally and registered its MCP
  server for your user, with telemetry on. 0.1.0 installs nothing and leaves that registration in place.
  To keep it, re-add it with telemetry off as in `skills/code-intel/references/optional-tools.md`; to drop
  it, run `claude mcp remove codegraph -s user` (and `codex mcp remove codegraph`, `agy mcp remove codegraph`).
  Existing `.codegraph/` indexes are still synced after git operations.
- **New hooks change behaviour.** An action guard asks before payments, outgoing messages and production
  deploys (`ACIT_GUARD=off` disables it, e.g. in CI); a Stop hook continues a run while tasks are in progress.

### Coming from acit-ultimate or acit-dev

Both are retired; `acit` now contains everything acit-ultimate had (72 skills, 53 agents).

- Uninstall the old plugin (`claude plugin uninstall acit-ultimate@<marketplace>` or `acit-dev@…`,
  `codex plugin remove acit-ultimate@<marketplace>`, `agy plugin uninstall …`, and delete its
  `~/.codex/agents/acit-ultimate-*.toml` or `acit-dev-*.toml`), then install `acit` as above. Claude Code
  installs with project scope are removed separately: run `claude plugin uninstall … --scope local` (or
  `--scope project`) inside each such project; `claude plugin list` shows the scope of each install.
- Commands change prefix: `/acit-ultimate:<skill>` and `/acit-dev:<skill>` become `/acit:<skill>`.
- MCP tool names change: `mcp__plugin_acit-ultimate_*` and `mcp__plugin_acit-dev_*` become
  `mcp__plugin_acit_*`; update permission rules and custom agents that list them.
- acit-dev users get the full skill set, including the side-effect skills (`fn-billing`, `mk-distribute`,
  `mk-email`, `sl-outreach`) that the action guard and `disable-model-invocation` cover.

## Quick install from a checkout

```bash
git clone https://github.com/tomaskavkadev/acit.git && cd acit
bash install.sh                 # every CLI found on PATH
bash install.sh claude codex    # or pick hosts: claude | codex | antigravity
```

`install.sh` registers the checkout as a local marketplace (`~/.acit/marketplace`, name `acit-local`)
for Claude Code and Codex, copies the Codex subagents into `~/.codex/agents/`, and installs
`dist/antigravity` with `agy`. Re-run it after `git pull` to update.

## Claude Code CLI

From the public marketplace:

```bash
claude plugin marketplace add tomaskavkadev/cc-marketplace
claude plugin install acit@tomaskavkadev
claude plugin marketplace update tomaskavkadev   # later: pull a new version
claude plugin update acit@tomaskavkadev
```

For one session without installing: `claude --plugin-dir /path/to/acit`.
Check: `claude plugin validate /path/to/acit` and `claude plugin details acit`.

## Codex CLI

```bash
codex plugin marketplace add tomaskavkadev/cc-marketplace   # Codex reads .claude-plugin/marketplace.json
codex plugin add acit@tomaskavkadev
mkdir -p ~/.codex/agents && cp dist/codex/agents/*.toml ~/.codex/agents/   # from a checkout of the plugin
codex plugin marketplace upgrade tomaskavkadev   # later: update, then `codex plugin add` again
```

- Codex plugins cannot ship subagents, hence the copy step (`install.sh codex` does it for you).
- **Required: trust the hooks once.** Codex loads plugin hooks untrusted and does not run them, so the action
  guard and the Stop hook are off until you open an interactive `codex` session, run `/hooks`, and trust each
  ACIT hook. Repeat after an update that changes a hook. `codex exec` runs only trusted hooks.
- Check what the model sees: `codex debug prompt-input "hi" | grep -oE 'acit:[a-z0-9-]+' | sort -u` lists the
  skills (67; the 5 side-effect skills are hidden, and a stray short name can appear because Codex truncates long
  descriptions), `ls ~/.codex/agents/acit-*.toml | wc -l` counts the subagents (53), and `codex mcp list` shows MCP.

## Antigravity CLI (`agy`)

```bash
agy plugin install /path/to/acit/dist/antigravity
# public repos can be installed straight from GitHub:
agy plugin install https://github.com/tomaskavkadev/acit/tree/main/dist/antigravity
agy plugin list
agy plugin validate /path/to/acit/dist/antigravity --strict
```

- There is no update command: reinstall after a version bump (`agy plugin uninstall acit` first).
- Custom marketplaces cannot be added to `agy`; install from a directory or a GitHub URL.
- Do not install the Claude layout (repo root) directly: `agy` converts it, but the Claude agents and
  `.mcp.json` do not load there. Use `dist/antigravity`.

## Recommended .gitignore for your projects

ACIT's tools write local caches into the project you work on. Add these to that project's `.gitignore`:

```gitignore
# Serena (bundled MCP server) creates this on first start in a project
.serena/
# codegraph index, only if you enabled the optional codegraph and ran `codegraph init`
.codegraph/
```

## Hooks by host

| Hook | Claude Code | Codex CLI | Antigravity CLI |
|---|---|---|---|
| Action guard (`guard-side-effects`, PreToolUse) | Runs for shell commands and MCP tools. Asks you before the action; in an unattended run it denies it (see below). | Runs after you trust it. Codex cannot ask (PreToolUse `ask` is unsupported), so the guard **denies** the action with a reason; run it yourself or set `ACIT_GUARD=off` for that session. **Until you trust the hooks, nothing is guarded.** | Runs for shell commands (`run_command`) and asks you. **MCP tool calls are not guarded.** |
| Stop hook (`continue-open-tasks`) | Runs | Runs after you trust it (`block` becomes a continuation prompt) | Runs (`continue`) |
| codegraph sync (SessionStart, PostToolUse) | Runs | Runs after you trust it | Runs |
| brain-sync reminder and metronome check (UserPromptSubmit) | Runs | Runs after you trust them | **Do not run**: Antigravity has no UserPromptSubmit event |
| Trust needed | None | Review and trust every hook once in `/hooks` in an interactive session, and again after it changes. `codex exec` skips untrusted hooks unless run with `--dangerously-bypass-hook-trust`. | None. Per the Antigravity docs, a hook that fails lets the action through. |

The Claude Code column was checked in a clean install on 2026-12-07 (Claude Code 2.1.337); the Codex and
Antigravity columns follow their hook documentation and were not run with a model.

**Unattended runs.** In `claude -p` or CI nobody can answer the guard's question, so Claude Code denies the
call at once: the command does not run, the run does not wait, and the model gets the guard's reason (the call
is listed under `permission_denials` in the result). This holds even when the command is in `--allowedTools`.
To let an unattended run deploy, set `ACIT_GUARD=off` for that run only.

## Code intelligence

Grep and Read are the default; Serena handles symbol edits; graph (codegraph) and semantic search (semble)
are optional and are called only from the `code-search` subagent, when the rules in
`skills/code-intel/SKILL.md` say so: codegraph when Grep has not found the target after a few rounds, semble
when the request describes behaviour without any identifier from the code. Change impact and find-all lists
stay with Grep, which listed them completely in our tests.

| Layer | Tool | Shipped |
|---|---|---|
| Base | Grep / ripgrep, Read | built into each CLI (`rg` must be installed for Codex) |
| Symbol edits | Serena v2.1.0 | `.mcp.json` |
| Graph | codegraph 1.6.7, `--no-telemetry` | optional, see `optional-tools.md` |
| Meaning | semble 0.9.0 | optional, see `optional-tools.md` |
| Library docs | Context7 | `.mcp.json` |

## For maintainers

This repo is the only source; there are no variants to sync. In the marketplace entry, keep
`"source": {"source": "url", "url": "https://github.com/tomaskavkadev/acit.git"}`: Codex reads the same
`.claude-plugin/marketplace.json` but does not support the `"github"` source type.

```bash
python3 scripts/build-hosts.py .            # regenerate .codex-plugin/, dist/ and openai.yaml after changes
python3 scripts/build-hosts.py . --check    # CI: fails if generated files are stale
claude plugin validate . && agy plugin validate dist/antigravity --strict
claude plugin eval . --runs 3 --trust-plugin   # outcome evals, with/without plugin
```
