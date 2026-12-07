# Serena — LSP symbol navigation and editing

Serena (MCP, pinned to v2.1.0 in the plugin) wraps language servers for 40+ languages. It needs no
index; the first call per language starts the server. The plugin starts it with `--project-from-cwd`, which creates a `.serena/` cache in the project on first start;
add `.serena/` to the project's `.gitignore` (see INSTALL.md).

Use it for edits and for the reference lookups an edit needs (rename, signature change, "find all
references"), not for exploring code: Grep and Read answer "where/how" questions as well and cost less.
In Claude Code the native LSP tool (installed through an LSP plugin) covers the same lookups.

## Lookups for an edit

| Tool | Use |
|---|---|
| `find_symbol` | Locate a class/function/method by name path (`Class/method`); `substring_matching=true` when unsure; `include_body=true` returns just that symbol's source |
| `get_symbols_overview` | Top-level symbols of a file — a cheap map before reading |
| `find_referencing_symbols` | Every reference to a symbol, with the referencing symbol and a snippet — "who calls this", pre-refactor impact |
| `find_declaration` / `find_implementations` | Jump from a usage to its declaration, or from an interface to its implementations |

For plain text search use Grep (in the `claude-code` context Serena leaves text search to the host).

## Editing

| Tool | Use |
|---|---|
| `replace_symbol_body` | Replace a whole function/method/class definition |
| `insert_after_symbol` / `insert_before_symbol` | Add a method, function or import next to an existing symbol |
| `rename_symbol` | Rename across the codebase via the language server |
| `replace_content` | Regex/literal replacement inside a file when the change is not symbol-shaped |

Check references with `find_referencing_symbols` before changing a widely used symbol, and confirm
large renames with the user: Serena edits files directly.

## Memories

`write_memory` / `read_memory` / `list_memories` persist findings per project (in `.serena/memories/`).
Write one after a significant analysis so the next session starts from it.

## Evidence

Our pilots measured questions, not edits: with a "start with find_symbol" instruction Opus used Serena in
38-57% of runs at roughly Grep's cost. Using it for edits is an assumption based on LSP resolving
references that text search can miss.
