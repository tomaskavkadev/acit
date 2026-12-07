---
name: yq
description: >
  Use when reading, filtering, transforming, or updating YAML, JSON, XML, TOML,
  or CSV files. Also use when the user says "edit this YAML", "convert JSON to YAML",
  "update docker-compose", "modify k8s manifest", or "parse config file".
  Use whenever working with structured config files, even if the user doesn't
  explicitly mention yq. Do NOT use for plain text processing or binary files.
  Triggers on /acit:yq.
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# yq — Portable YAML/JSON/XML/TOML/CSV Processor

## Overview

Requires `yq` binary in PATH (install via `brew install yq` or `go install github.com/mikefarah/yq/v4@latest`). This is mikefarah/yq (Go), not the Python wrapper. Version 4.52+.

## When NOT to Use

- **Plain text processing** → use `sed`, `awk`, or standard text tools
- **Binary files** → use format-specific tools
- **Shell script linting** → use `/acit:shellcheck`

## Reading

```bash
yq '.key' file.yaml
yq '.a.b.c' file.yaml
yq '.array[0]' file.yaml
yq '.array[-1]' file.yaml            # last element
yq '.services[].name' compose.yml
yq 'keys' map.yaml
yq '.items | length' data.yaml
```

## Writing (In-Place)

```bash
yq -i '.version = "2.0"' file.yaml
yq -i '.a = 1 | .b = 2' config.yaml
yq -i 'del(.unwanted)' file.yaml
yq -i '.list += ["new"]' file.yaml

# Conditional update
yq -i '(.items[] | select(.name == "foo")).value = "bar"' data.yaml

# Environment variable
VERSION=1.2.3 yq -i '.version = strenv(VERSION)' Chart.yaml
```

## Format Conversion

```bash
yq -o json file.yaml           # YAML -> JSON
yq -p json -o yaml file.json   # JSON -> YAML
yq -p xml -o json file.xml     # XML -> JSON
yq -p csv -o yaml data.csv     # CSV -> YAML
```

## Key Flags

| Flag | Purpose |
|---|---|
| `-i` | Modify file in place |
| `-p <fmt>` | Input format: yaml, json, xml, csv, tsv, toml, properties |
| `-o <fmt>` | Output format (same options) |
| `-P` | Pretty-print |
| `-r` | Unwrap scalar (raw string output) |
| `-n` | Null input (build from scratch) |
| `-e` | Exit 1 if result is null/false |
| `-M` | No colors |
| `-I <N>` | Indent width (default: 2) |

## Multi-File Merge

```bash
# Deep merge (last wins)
yq ea '. as $item ireduce ({}; . * $item)' base.yaml override.yaml
```

`ea` / `eval-all` loads all files into one context. Default `eval` processes independently.

## Useful Expressions

```bash
yq 'sort_keys(.)' file.yaml                 # sort keys
yq '.items[] | select(.status == "active")' data.yaml  # filter
yq 'to_entries[] | .key + "=" + .value' config.yaml    # key=value
yq -n '.name = "app" | .version = "1.0"'    # create from scratch
yq '.' file.yaml > /dev/null                 # validate YAML
```

## Tips

- This is **mikefarah/yq** (Go), not the Python yq wrapper. Verify: `yq --version`
- Defaults to YAML output; use `-o json` for JSON
- `strenv(VAR)` reads env vars as strings; `env(VAR)` as typed values
- `del()` silently no-ops on missing paths
- Comments are preserved on in-place updates
- `ea` required to merge/combine multiple files

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `de-implement`, `ops-setup`, `cms-config` (when working with config files) |
| **Calls** | None |
| **Consumes** | YAML, JSON, XML, TOML, CSV files |
| **Produces** | Transformed/converted config files |
