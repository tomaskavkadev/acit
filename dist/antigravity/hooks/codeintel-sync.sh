#!/bin/bash
# Keep existing code-intel indexes fresh. Never installs tools and never creates
# an index: indexing a repository is the user's decision (`codegraph init`).
#
# SessionStart: incremental `codegraph sync` when .codegraph/ exists, to catch
#   changes made while no MCP watcher was running.
# PostToolUse (Bash): after git checkout/switch/pull/merge/rebase, the same sync,
#   debounced to once per 10 s. Edits inside a session are picked up by the
#   codegraph MCP server's own watcher.
set +e

command -v jq >/dev/null 2>&1 || exit 0
command -v codegraph >/dev/null 2>&1 || exit 0
INPUT=$(cat)
. "$(dirname "$0")/codeintel-lib.sh"

EVENT=$(printf '%s' "$INPUT" | jq -r '.hook_event_name // .hookEventName // empty')
ROOT=$(codeintel_project_root "$(printf '%s' "$INPUT" | jq -r '.cwd // empty')") || exit 0
[ -d "$ROOT/.codegraph" ] || exit 0

if [ "$EVENT" = "PostToolUse" ]; then
  CMD=$(printf '%s' "$INPUT" | jq -r '(.tool_input.command // .toolCall.args.CommandLine // .toolCall.args.command // "") | if type == "array" then join(" ") else . end')
  case "$CMD" in
    *"git checkout"*|*"git switch"*|*"git pull"*|*"git merge"*|*"git rebase"*) ;;
    *) exit 0 ;;
  esac
  LOCK="${TMPDIR:-/tmp}/acit-codegraph-$(printf '%s' "$ROOT" | cksum | cut -d' ' -f1)"
  NOW=$(date +%s)
  LAST=$(cat "$LOCK" 2>/dev/null || echo 0)
  [ $((NOW - LAST)) -lt 10 ] && exit 0
  echo "$NOW" > "$LOCK" 2>/dev/null
fi

(cd "$ROOT" && CODEGRAPH_TELEMETRY=0 codegraph sync >/dev/null 2>&1 &)
exit 0
