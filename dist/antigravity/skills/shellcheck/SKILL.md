---
name: shellcheck
description: >
  Use when writing, reviewing, or linting shell scripts (.sh, .bash files),
  fixing quoting issues, word splitting bugs, or portability problems.
  Also use when the user says "lint this script", "fix shell bugs",
  "check my bash", or "shellcheck". Use whenever working with .sh or .bash
  files, even if the user doesn't explicitly ask for linting.
  Do NOT use for non-shell languages or runtime debugging.
  Triggers on /acit:shellcheck.
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# shellcheck — Static Analysis for Shell Scripts

## Overview

Requires `shellcheck` binary in PATH (install via `brew install shellcheck` or `apt install shellcheck`). Version 0.11+.

## When NOT to Use

- **Non-shell languages** → use language-specific linters
- **Runtime debugging** → use `/acit:de-debug`
- **YAML/JSON/XML processing** → use `/acit:yq`

## Core Usage

```bash
shellcheck script.sh
shellcheck -s bash deploy.sh          # force bash dialect
shellcheck -S warning script.sh       # min severity: error|warning|info|style
shellcheck -e SC2034,SC2086 script.sh # exclude specific checks
shellcheck -x script.sh               # follow sourced files
shellcheck -f json script.sh          # output: json|gcc|checkstyle|diff|tty
```

## Key Flags

| Flag | Purpose |
|---|---|
| `-s bash\|sh\|ksh\|dash` | Shell dialect (overrides shebang) |
| `-S <level>` | Min severity: error, warning, info, style |
| `-e <codes>` | Exclude specific warning codes |
| `-f <format>` | Output: json, gcc, checkstyle, diff, tty |
| `-x` | Follow `source`/`.` statements |
| `--color=always\|never\|auto` | Color output |

## Auto-Fix

```bash
shellcheck -f diff script.sh | patch -p1
```

## Inline Directives

```bash
# Disable for next line
# shellcheck disable=SC2059
printf "\\x$1"

# Disable multiple
# shellcheck disable=SC2034,SC2086
eval $CMD

# Set shell when no shebang
# shellcheck shell=bash

# Point to sourced file
# shellcheck source=lib/utils.sh
. "$(get_path)"

# Enable optional check
# shellcheck enable=require-variable-braces
```

## Check Code Ranges

- **SC1xxx** — parser/syntax errors
- **SC2xxx** — common bugs and best practices
- **SC3xxx** — non-POSIX features

## Configuration (.shellcheckrc)

Place in project root or `$HOME`:

```
disable=SC2034
shell=bash
```

## Tips

- Checks shell from the shebang: `#!/bin/sh` enforces POSIX
- `-x` needed to follow `source`/`.` statements
- `# shellcheck disable=` applies to **next line only** unless at file top (then global)
- SC2086 (word splitting) is most commonly disabled — understand before suppressing
- `-f diff | patch -p1` for automated fixes

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `de-implement`, `de-review`, `qa-test` (when working with shell scripts) |
| **Calls** | None |
| **Consumes** | `.sh`, `.bash` files |
| **Produces** | Lint findings, auto-fix diffs |
