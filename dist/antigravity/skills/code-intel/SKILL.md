---
name: code-intel
description: >
  How to find and change code efficiently: Grep and Read first with frugal search habits, Serena for
  symbol edits, and the code-search subagent (optional codegraph and semble) only when a rule below
  says so. Use for code navigation, "where/how is X done", tracing a flow, finding every usage,
  change impact, renames and signature changes. Not for plain text editing, git or non-code tasks.
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Needs ripgrep (rg); codegraph and semble are optional.
metadata:
  acit-domain: core
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# Code Intelligence

Grep and Read are the default path for every code question. Stronger tools are switched on by the
situation, not by habit: in our pilots ripgrep-based Grep answered as well as any graph or semantic tool,
up to a private 574k-line repository and the hard tasks of a published apache/superset study. Frugal search habits
matter more for cost than the choice of tool.

## Thresholds

All tunable numbers live here so they can be adjusted after measurement.

| Setting | Default | Used by |
|---|---|---|
| `GREP_ROUNDS` | 3 | Escalate to code-search after this many search rounds without locating the target |
| `RESULT_CAP` | 30 files / 50 lines per search | Frugal search, rule 3 |
| `READ_WINDOW` | about 60 lines around a match | Frugal search, rule 4 |

A search round is one batch of Grep/Glob calls followed by reading what they returned.

## Layers

| Layer | Tool | When | Why |
|---|---|---|---|
| Base, always | **Grep, Glob, Read** | Every search starts here and follows the frugal search rules | Exact, cheap, needs no index, and matched every other tool on correctness in our pilots |
| Symbol edits | **Serena** (`rename_symbol`, `replace_symbol_body`, `find_referencing_symbols`); in Claude Code the native LSP tool works too | Renaming, changing a signature, "find all references" before an edit | The language server resolves imports and aliases that a text search can miss, so edits stay complete |
| Graph, optional, off by default | **codegraph** via the `code-search` subagent | Grep found no target after `GREP_ROUNDS` rounds | A call graph follows re-exports and dynamic dispatch that text search can miss; change-impact and find-all tasks stay with Grep, because in our tests Grep listed them completely and codegraph cost 13-29% more without better answers |
| Meaning, optional | **semble** via the `code-search` subagent | The request names behaviour but contains no identifier from the code, and Grep returned nothing useful | Semantic search helps when you don't know the words the code uses; with a known name Grep is faster |

Don't use Serena for exploring code; Grep/Read answer "where/how" questions as well and cost less.
Call codegraph and semble only from the `code-search` subagent, so their large outputs stay out of the
main context; the subagent returns only `file:lines` with a one-line reason. If codegraph or semble is
not installed, the subagent falls back to Grep, which is still the right tool most of the time.
Run `code-search` in the foreground and wait for its report before the next step, because that step
depends on it. Claude Code has no per-subagent foreground switch: in `claude -p` and the Agent SDK ask
it to wait; an interactive session can wait only with fork mode off (`CLAUDE_CODE_FORK_SUBAGENT=0`, see
the optional-tools reference). Don't act on a guess while the report is still running.
Enabling the optional servers: [references/optional-tools.md](references/optional-tools.md).

## Frugal search

1. **List files before content.** Search with `output_mode: "files_with_matches"` (`rg -l`), then open only
   the files that look right. A content search across a large repo returns thousands of lines you won't use.
2. **Narrow by type and path.** Add `type` or `glob` (`rg -t ts`, `rg -g 'src/api/**'`) and leave out
   tests unless the question is about tests. Most noise comes from directories the answer can't be in.
3. **Cap exploratory searches, never exhaustive ones.** For a search that only orients you, use `head_limit`
   (`rg -m`, `| head -n`) at `RESULT_CAP`. If the output is cut off at the cap, narrow the query (type, path, a
   more specific pattern) and search again; don't continue with the truncated list, because what was cut off
   may be the part you need. Don't cap at all when the task is "find all" (every caller, usage or override) or
   when you trace a flow from step to step: those answers are only correct if they are complete.
4. **Read a window, not the file.** Use content search with `-n` and `-C 3`, or Read with `offset`/`limit` around
   the match (`READ_WINDOW`); read a whole file only when it is short or the question is about the whole file.
   Large files cost the most and usually contain one relevant function.
5. **Try candidate names in parallel.** When unsure what the code calls something, send several Grep calls in one
   turn (`retry|backoff`, `timeout|deadline|expires`, the error text the user saw). One parallel round beats several
   sequential guesses.

## Before you start

- Check that `rg` is installed (`rg --version`). Claude Code bundles it for its Grep tool, but Codex does
  not, and without it searches there fall back to slower tools that ignore `.gitignore` and `.ignore`.
- If the repository has generated or vendored code that `.gitignore` doesn't exclude (for example `dist/`,
  `build/`, `vendor/`, `generated/`, `*.min.js`, large fixtures or snapshots), suggest a `.ignore` file to
  the user and show the proposed content. ripgrep reads `.ignore`, so searches stop wading through those
  files. Create it only after the user agrees, because it changes what every tool in the repo sees.

## When a search comes back empty

| Symptom | Next step |
|---|---|
| No match for a name | Try spelling variants and related words in one parallel round; then check `.ignore`/`.gitignore` didn't hide the file |
| Too many matches | Narrow by `type`/`glob`, add a word that must appear on the same line, or search for the definition form (`function name`, `def name`, `class Name`) |
| Still nothing after `GREP_ROUNDS` rounds | Hand the question to `code-search` (graph or semantics if installed) |
| Serena `find_symbol` finds nothing | `substring_matching=true`, or Grep for the name |

## Evidence

**Measured** (Dec 2026 pilots, about 900 runs; hono 96k LOC, sentry-python 161k LOC, a private repository of 574k
lines and apache/superset 6.0.0; Claude Haiku, Sonnet and Opus 5.5; scored against verified answers):

- **Grep is enough on its own.** ripgrep-based Grep with the 5.5 models answered every question on the
  private 574k-line repository and the 6 hard tasks published by the apache/superset study (0.99-1.00, set F1 for
  "find all" tasks). That study reported Grep at 0.71 because its baseline was the MCP filesystem server
  with the built-in tools switched off, run on older models (Opus 4.8, Sonnet 4.6); it was not ripgrep.
- **Frugal search rules** (this skill, placed next to the task): Haiku -31% cost and -35% context at the end
  of a run, Sonnet -12% cost (within noise), no change on tasks solved in 1-2 calls. The benefit depends on
  how much searching a task needs, not on repo size.
- **Risk, and the fix:** with the first version of rule 3 (always cap results) Haiku averaged 0.974 vs 1.000
  without rules, 0.80 on one flow-tracing task. After rule 3 was changed to "narrow and search again when
  cut off; never cap find-all or flow tracing", the two affected tasks scored 1.00 in 3 of 3 runs each.
- **Tools without instructions** were almost never called; instructions next to the task raised adoption far
  more than the same text in AGENTS.md (Serena 44% vs 6% on hard tasks). No graph or semantic tool improved
  correctness; codegraph cost 13-29% more on the large repo.

**Not measured:**

- Opus with the frugal rules on the private 574k-line repository.
- Editing tasks, so Serena for renames and signature changes rests on LSP resolving references that text
  search can miss.
- The triggers for the graph and semantic search (`GREP_ROUNDS`, queries without identifiers): neither
  triggered in any test.
- The optional path itself: one trial run (a single run, not a measurement) on an apache/superset "find
  all callers" task, with codegraph and semble enabled and `code-search` called, cost $0.23 against a
  $0.013 average for Grep alone on the superset tasks (Sonnet), and its list came back with a "Not found"
  line instead of a guaranteed complete set.

**Graph and semantic search** (codegraph, semble) are purely optional and off by default. Enable them only for
a repository where Grep demonstrably falls short; see [references/optional-tools.md](references/optional-tools.md).

## References

- [Optional tools](references/optional-tools.md) — enabling codegraph and semble per host, telemetry off
- [codegraph](references/tool-codegraph.md) — `codegraph_explore`, index commands
- [Serena](references/tool-serena.md) — symbol navigation and editing
- [ast-grep](references/tool-ast-grep.md) — pattern search and codemods, if `sg` is installed
