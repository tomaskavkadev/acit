# Optional code-intel tools: codegraph and semble

Both are off by default and are meant to be called only by the `code-search` subagent. Enable them per
user (they then apply to every project) and give them the server names `codegraph` and `semble`, because
the subagent's tool list refers to `mcp__codegraph__*` and `mcp__semble__*`.

## codegraph (graph: targets Grep could not find)

Needs an index per repository: run `codegraph init` in the repo root (seconds to a minute; ~13 s for a
private 574k-line repository). The plugin's hooks keep an existing index in sync after git checkout/pull/merge/rebase.

Telemetry is on by default. The server entries below turn it off with `--no-telemetry`, which works like
`CODEGRAPH_TELEMETRY=0`; `DO_NOT_TRACK=1` and `codegraph telemetry off` work too
(source: codegraph TELEMETRY.md). The server also sends its own usage guidance on connect, which cannot be
switched off; the code-intel skill tells the main agent to delegate anyway.

```bash
# Claude Code
claude mcp add codegraph -s user -e CODEGRAPH_NO_UPDATE_CHECK=1 -- npx -y @colbymchenry/codegraph@1.6.7 serve --mcp --no-telemetry
# Codex CLI
codex mcp add codegraph --env CODEGRAPH_NO_UPDATE_CHECK=1 -- npx -y @colbymchenry/codegraph@1.6.7 serve --mcp --no-telemetry
# Antigravity CLI
agy mcp add -e CODEGRAPH_NO_UPDATE_CHECK=1 codegraph -- npx -y @colbymchenry/codegraph@1.6.7 serve --mcp --no-telemetry
```

## semble (meaning: queries without identifiers)

Runs on CPU, no API key; downloads its embedding model from Hugging Face on first use and indexes a repo on
its first search.

```bash
# Claude Code
claude mcp add semble -s user -- uvx --from "semble[mcp]==0.9.0" semble
# Codex CLI
codex mcp add semble -- uvx --from "semble[mcp]==0.9.0" semble
# Antigravity CLI
agy mcp add semble -- uvx --from "semble[mcp]==0.9.0" semble
```

Tools: `search` (pass `repo` as the absolute repository path) and `find_related` (file and line).

## Waiting for code-search

The calling agent's next step depends on the subagent's report, so it should run in the foreground. Claude
Code starts custom subagents in the background by default and has no per-subagent setting to change that.
In `claude -p` and the Agent SDK Claude waits when asked to. In interactive sessions it can wait only with
fork mode off; set it in `~/.claude/settings.json`:

```json
{ "env": { "CLAUDE_CODE_FORK_SUBAGENT": "0" } }
```

The variable turns fork mode off for the whole session, not only for `code-search`: Claude then can't start
forks of the conversation either. The plugin doesn't set it; add it yourself if you want the wait.

`CLAUDE_CODE_DISABLE_BACKGROUND_TASKS=1` also makes Claude wait, but turns off background commands too.
(Source: Claude Code docs, "Run subagents in foreground or background".)

## What to expect

One trial run, a single run and not a measurement: an apache/superset "find all callers" task with both
servers enabled. The subagent called `codegraph_explore` three times and semble `search` once, and returned
about 24 `file:line` ranges with a "Not found" line, so it did not guarantee a complete list. The run cost
$0.23, against a $0.013 average for Grep alone on the superset tasks (Sonnet). Enable these servers only for
a repository where Grep demonstrably falls short.

## Turning them off again

`claude mcp remove codegraph -s user`, `codex mcp remove codegraph`, `agy mcp remove codegraph` (same for semble).
Delete an index with `codegraph uninit` in the repo.
