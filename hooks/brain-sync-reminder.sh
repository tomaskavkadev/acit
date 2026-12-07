#!/bin/bash
# Brain Sync Reminder Hook
# Fires on UserPromptSubmit — checks for active .ac outcomes and reminds
# Claude to keep brain files up-to-date.

set -e

# Read cwd from the JSON stdin provided by Claude Code
INPUT=$(cat)
PROJECT_DIR=$(echo "$INPUT" | jq -r '.cwd // empty')
if [ -z "$PROJECT_DIR" ]; then
  exit 0
fi
AC_DIR="$PROJECT_DIR/.acit/outcomes"

# If no .acit/outcomes directory, nothing to track
if [ ! -d "$AC_DIR" ]; then
  exit 0
fi

# Find active outcomes (those with orchestrator-state.md containing "Status: active")
ACTIVE_OUTCOMES=""
for state_file in "$AC_DIR"/*/orchestrator-state.md; do
  [ -f "$state_file" ] || continue
  if grep -q "Status: active" "$state_file" 2>/dev/null; then
    outcome_dir=$(dirname "$state_file")
    outcome_name=$(basename "$outcome_dir")
    current_stage=$(grep "^Current stage:" "$state_file" 2>/dev/null | head -1 | sed 's/Current stage: //')
    current_step=$(grep "^Current step:" "$state_file" 2>/dev/null | head -1 | sed 's/Current step: //')
    ACTIVE_OUTCOMES="$ACTIVE_OUTCOMES\n- $outcome_name (Stage: $current_stage, Next: $current_step)"
  fi
done

if [ -n "$ACTIVE_OUTCOMES" ]; then
  echo "<brain-sync-context>"
  echo "Active .ac outcomes detected:$ACTIVE_OUTCOMES"
  echo ""
  echo "Keep the .acit/ brain files current so the next session can resume: after a task completes, a decision is made, or something meaningful changes, update"
  echo "- tasks.md (task status)"
  echo "- orchestrator-state.md (stage progress, decisions log)"
  echo "- metadata.json (if status or metrics change)"
  echo "Stop for the AC only at a gate, a scope change, a concrete blocker, an owner decision or an irreversible action. Otherwise state your assumption in the decisions log and continue."
  echo "</brain-sync-context>"
fi

exit 0
