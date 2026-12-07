# ast-grep -- AST-Based Code Search & Rewrite

Binary: `sg`. AST-based structural search and rewrite using tree-sitter.

## Pattern Syntax

Patterns are **valid code** in the target language with metavariables:

- `$NAME` -- matches one AST node; same name enforces equality
- `$$$ARGS` -- matches zero or more nodes (argument lists, statements)
- `$_` -- non-capturing wildcard

## Search

```bash
sg run -p 'console.log($$$)' -l js
sg run -p 'await $FN($$$ARGS)' -l ts
sg run -p 'useState($INIT)' -l tsx --json
```

## Rewrite

```bash
# Dry run (prints replacements, no -U)
sg run -p 'var $N = $V' -r 'let $N = $V' -l js

# Apply all rewrites
sg run -p 'assertEquals($A, $B)' -r 'assertEqual($A, $B)' -l py -U

# Interactive review
sg run -p 'console.log($M)' -r 'logger.debug($M)' -l js -i
```

## Scan (Rule-Based Linting)

```bash
sg scan                          # All rules in sgconfig.yml
sg scan -r rules/no-console.yml  # Single rule file
sg scan --inline-rules 'id: test
language: JavaScript
rule:
  pattern: console.log($$$)
message: no console'
```

### YAML Rule Structure

```yaml
id: no-console-log
language: JavaScript
rule:
  pattern: console.log($$$)
message: "Avoid console.log in production"
fix: "// removed console.log"
```

Composite rules: `all`, `any`, `not`, `has`, `inside`, `follows`, `precedes`.

## Key Flags

| Flag | Purpose |
|---|---|
| `-p <PAT>` | AST pattern to match |
| `-r <FIX>` | Replacement (uses `$VAR` refs from pattern) |
| `-l <LANG>` | Target language (**always specify**) |
| `-U` | Apply all rewrites without confirmation |
| `-i` | Interactive review per match |
| `--json` | JSON output |
| `-j <N>` | Thread count |
| `--strictness <L>` | cst/smart(default)/ast/relaxed/signature/template |
| `--selector <KIND>` | Extract sub-part of pattern match |
| `--globs <G>` | Include/exclude file paths |
| `--debug-query=pattern` | Inspect how a pattern is parsed |

## Common Recipes

### JavaScript / TypeScript

```bash
# console.log --> logger
sg run -p 'console.log($$$ARGS)' -r 'logger.debug($$$ARGS)' -l js

# require --> import
sg run -p 'const $N = require($M)' -r 'import $N from $M' -l js

# var --> const
sg run -p 'var $N = $V' -r 'const $N = $V' -l js

# Optional chaining
sg run -p '$A && $A.$B' -r '$A?.$B' -l ts

# Rename a React prop
sg run -p '<$C onClick={$H} $$$REST />' -r '<$C onPress={$H} $$$REST />' -l tsx

# Replace deprecated API
sg run -p '$S.substr($A, $B)' -r '$S.substring($A, $A + $B)' -l ts
```

### Python

```bash
# Type hint modernization (3.10+)
sg run -p 'Optional[$T]' -r '$T | None' -l py
sg run -p 'List[$T]' -r 'list[$T]' -l py

# print --> logging
sg run -p 'print($$$ARGS)' -r 'logger.info($$$ARGS)' -l py
```

## Tips

- `-l` required when reading from stdin or ambiguous extensions
- Patterns must be syntactically valid in the target language
- `$$$` is greedy; prefer `$_` for single-node wildcards
- Test with dry run first (omit `-U`), scope with `--globs`
- Use `--json` and pipe to `jq` for programmatic post-processing
- For complex conditions (has/inside/follows), use `sg scan --inline-rules`
