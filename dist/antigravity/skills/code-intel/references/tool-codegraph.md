# codegraph — pre-indexed code graph (optional)

`codegraph` (npm `@colbymchenry/codegraph`) builds a local SQLite graph of a repository's symbols and
call edges in `.codegraph/`. It is not part of the plugin's default MCP set: enable it per user as shown
in [optional-tools.md](optional-tools.md), create the index with `codegraph init` in the repo root, and
call it from the `code-search` subagent, so its large output stays out of the main context. Without an
index the tool answers with a hint to use built-in tools.

## MCP tool

The server lists one tool by default:

| Tool | Use |
|---|---|
| `codegraph_explore` | "How does X work", a flow ("how does A reach B"), or surveying an area. Returns the relevant symbols' verbatim source grouped by file, the call paths between them (including callbacks and interface→implementation hops), and a blast-radius summary. Name a file or symbol in the query to read its current line-numbered source. Pass `projectPath` to query another indexed repo or a service inside a monorepo. |

The older tools (`codegraph_node`, `_search`, `_callers`, `_callees`, `_impact`, `_files`, `_status`) are
hidden by default because `codegraph_explore` returns the same information inline. Re-enable them with
`CODEGRAPH_MCP_TOOLS=explore,node,search,callers` in the server env if a workflow needs them, or use the
CLI equivalents below.

Treat returned source as already read; check the staleness banner after edits.

## CLI

```
codegraph init [path]               create .codegraph/ and build the index (user's decision)
codegraph sync [path]               incremental update (the plugin hook runs it after git checkout/pull/merge/rebase)
codegraph status [path]             index health and counts
codegraph explore "<query>"         same output as the MCP tool
codegraph node <name>               one symbol's source + callers/callees
codegraph callers|callees <symbol>
codegraph impact <symbol>           blast radius
codegraph affected [files...]       test files affected by changed files (--stdin)
codegraph telemetry off             telemetry is on by default for the CLI
```

```bash
git diff --name-only HEAD~1 | codegraph affected --stdin
```

## When it pays off

Use it only when Grep has not found the target after a few rounds (see the thresholds in the code-intel
skill). Change impact and exhaustive usage lists stay with Grep, which listed them completely in our tests. In our pilots on repos up to 574k LOC it did not beat Grep on
correctness and cost 13-29% more on the largest repo; a third-party study on apache/superset (~400k LOC)
reports 0.93 vs Grep 0.71 on hard tasks.
