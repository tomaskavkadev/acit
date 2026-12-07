#!/bin/bash
# Stop hook: keep an unattended run going while an active outcome still has
# tasks that were started but not finished.
#
# A reply without a tool call is a report, not proof that the work is done.
# When the model stops while tasks.md of an active outcome lists rows with
# status `in-progress`, the hook blocks the stop once and names those tasks.
# `todo` rows are left alone: they may be waiting at an approval gate.
# The same set of open tasks is pushed at most 3 times per session, so a task
# that cannot move does not loop; the model is told to mark it blocked instead.
set -u

command -v jq >/dev/null 2>&1 || exit 0
INPUT=$(cat)
PROJECT_DIR=$(printf '%s' "$INPUT" | jq -r '.cwd // empty')
SESSION_ID=$(printf '%s' "$INPUT" | jq -r '.session_id // .conversationId // "nosession"')
HOST=claude
printf '%s' "$INPUT" | jq -e 'has("hookEventName")' >/dev/null 2>&1 && HOST=antigravity
[ -n "$PROJECT_DIR" ] && [ -d "$PROJECT_DIR/.acit/outcomes" ] || exit 0
[ "${ACIT_AUTO_CONTINUE:-on}" = "off" ] && exit 0

OPEN=""
for state in "$PROJECT_DIR"/.acit/outcomes/*/orchestrator-state.md; do
  [ -f "$state" ] || continue
  grep -q "Status: active" "$state" 2>/dev/null || continue
  dir=$(dirname "$state")
  tasks="$dir/tasks.md"
  [ -f "$tasks" ] || continue
  # Table rows: | ID | Task | Status | ... ; keep rows whose status cell is exactly in-progress.
  rows=$(awk -F'|' 'NF>4 { s=$4; gsub(/^[ \t]+|[ \t]+$/, "", s); if (s=="in-progress") { id=$2; t=$3; gsub(/^[ \t]+|[ \t]+$/, "", id); gsub(/^[ \t]+|[ \t]+$/, "", t); print "- " id " " t } }' "$tasks")
  [ -n "$rows" ] && OPEN="${OPEN}$(basename "$dir"):
${rows}
"
done
[ -n "$OPEN" ] || exit 0

KEY=$(printf '%s|%s' "$SESSION_ID" "$OPEN" | cksum | cut -d' ' -f1)
COUNTER="${TMPDIR:-/tmp}/acit-continue-${KEY}"
COUNT=$(cat "$COUNTER" 2>/dev/null || echo 0)
[ "$COUNT" -ge 3 ] && exit 0
echo $((COUNT + 1)) > "$COUNTER" 2>/dev/null || exit 0

REASON="These tasks are still in-progress in tasks.md:
${OPEN}
Continue with them now. If one cannot move without the AC (scope change, a concrete blocker, an owner decision or an irreversible action), set its status to blocked:<reason> in tasks.md and say so, then stop."

if [ "$HOST" = antigravity ]; then
  jq -n --arg r "$REASON" '{decision: "continue", reason: $r}'
else
  jq -n --arg r "$REASON" '{decision: "block", reason: $r}'
fi
exit 0
