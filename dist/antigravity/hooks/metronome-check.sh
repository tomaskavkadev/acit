#!/bin/bash
# Metronome Check Hook
# Fires on UserPromptSubmit — detects workflow shortcuts, skipped gates,
# missing task decomposition, stale brain files, and unlogged decisions.
# Designed for speed: pure shell + grep, no network calls, target < 50ms.

set -e

# Read cwd from the JSON stdin provided by Claude Code
INPUT=$(cat)
PROJECT_DIR=$(echo "$INPUT" | jq -r '.cwd // empty')
if [ -z "$PROJECT_DIR" ]; then
  exit 0
fi
AC_DIR="$PROJECT_DIR/.acit/outcomes"

# If no .acit/outcomes directory, nothing to check
if [ ! -d "$AC_DIR" ]; then
  exit 0
fi

WARNINGS=""

for state_file in "$AC_DIR"/*/orchestrator-state.md; do
  [ -f "$state_file" ] || continue

  # Only check active outcomes
  if ! grep -q "Status: active" "$state_file" 2>/dev/null; then
    continue
  fi

  outcome_dir=$(dirname "$state_file")
  outcome_name=$(basename "$outcome_dir")
  tasks_file="$outcome_dir/tasks.md"

  # Get current stage
  current_stage=$(grep "^Current stage:" "$state_file" 2>/dev/null | head -1 | sed 's/Current stage: //')
  stage_num=""
  if [ -n "$current_stage" ]; then
    stage_num=$(echo "$current_stage" | grep -o '^[0-9]' || true)
  fi

  # Skip checks for very early stages (Stage 0 or Stage 1 before gate)
  # to avoid false positives on projects just starting out
  if [ "$stage_num" = "0" ]; then
    continue
  fi

  # --- Check 1: Skipped AC Gates ---
  # Look for gates that are checked off but don't have APPROVED or skipped marker
  gate_warnings=""
  while IFS= read -r gate_line; do
    if echo "$gate_line" | grep -q '\[x\].*GATE:' 2>/dev/null; then
      if ! echo "$gate_line" | grep -qi 'APPROVED\|skipped\|PIVOT\|GO\b' 2>/dev/null; then
        gate_name=$(echo "$gate_line" | sed 's/.*GATE: //' | sed 's/ —.*//')
        gate_warnings="$gate_warnings\n  - Gate '$gate_name' marked complete without APPROVED/skipped marker"
      fi
    fi
  done < "$state_file"
  if [ -n "$gate_warnings" ]; then
    WARNINGS="$WARNINGS\n[METRONOME] $outcome_name: Possible skipped AC gate(s):$gate_warnings"
  fi

  # --- Check 2: Missing Task Decomposition ---
  # If we're in Stage 3+ (Build) and implementation is active, tasks.md should have tasks
  if [ "$stage_num" -ge 3 ] 2>/dev/null; then
    if grep -q 'de-implement.*next\|de-implement.*in.progress' "$state_file" 2>/dev/null; then
      if [ ! -f "$tasks_file" ]; then
        WARNINGS="$WARNINGS\n[METRONOME] $outcome_name: Implementation active but tasks.md is missing"
      elif ! grep -q '^| T[0-9]' "$tasks_file" 2>/dev/null; then
        WARNINGS="$WARNINGS\n[METRONOME] $outcome_name: Implementation active but tasks.md has no task entries"
      fi
    fi
  fi

  # --- Check 3: Stale Brain Files ---
  # Check if orchestrator-state.md is older than tasks.md (if both exist)
  if [ -f "$tasks_file" ]; then
    state_updated=$(grep "^Last updated:" "$state_file" 2>/dev/null | head -1 | sed 's/Last updated: //')
    tasks_updated=$(grep "^Last updated:" "$tasks_file" 2>/dev/null | head -1 | sed 's/Last updated: //')
    if [ -n "$state_updated" ] && [ -n "$tasks_updated" ]; then
      # Compare dates (works with ISO 8601 format since they sort lexicographically)
      if [ "$state_updated" \< "$tasks_updated" ]; then
        WARNINGS="$WARNINGS\n[METRONOME] $outcome_name: orchestrator-state.md (updated $state_updated) is older than tasks.md (updated $tasks_updated) — sync needed"
      fi
    fi
  fi

  # --- Check 4: Decisions Without Logging ---
  # Check for skills marked as skipped without a matching decisions log entry
  while IFS= read -r skip_line; do
    if echo "$skip_line" | grep -q '\[x\].*skipped' 2>/dev/null; then
      skill_name=$(echo "$skip_line" | sed 's/.*\] //' | sed 's/ —.*//')
      if ! grep -qi "skip.*$skill_name\|$skill_name.*skip" "$state_file" 2>/dev/null | grep -q "^- D[0-9]" 2>/dev/null; then
        # Simplified check: look for the skill name in the Decisions Log section
        in_decisions=$(sed -n '/^## Decisions Log/,/^## /p' "$state_file" 2>/dev/null | grep -ci "$skill_name" || true)
        if [ "$in_decisions" = "0" ]; then
          WARNINGS="$WARNINGS\n[METRONOME] $outcome_name: '$skill_name' was skipped but no matching entry found in Decisions Log"
        fi
      fi
    fi
  done < "$state_file"

  # --- Check 9: Missing Execution Plan ---
  # If any stage step (0.1+) is active or completed, EP.3 must be approved
  if [ "$stage_num" -ge 1 ] 2>/dev/null || grep -q '0\.[12].*completed\|0\.[12].*in.progress' "$state_file" 2>/dev/null; then
    ep_section=$(sed -n '/^### Execution Plan/,/^### /p' "$state_file" 2>/dev/null || true)
    if [ -z "$ep_section" ]; then
      WARNINGS="$WARNINGS\n[METRONOME] $outcome_name: Execution started but no Execution Plan section found in orchestrator-state.md"
    elif ! echo "$ep_section" | grep -q '\[x\].*EP\.3' 2>/dev/null; then
      WARNINGS="$WARNINGS\n[METRONOME] $outcome_name: Execution started but Execution Plan not approved (EP.3 not checked)"
    fi
  fi

  # --- Check 5: Scale Classification Missing ---
  # If past de-brainstorm (Stage 3+), features should have T-shirt size markers
  if [ "$stage_num" -ge 3 ] 2>/dev/null; then
    features_section=$(sed -n '/^## Features List/,/^## /p' "$state_file" 2>/dev/null || true)
    if [ -n "$features_section" ]; then
      # Check if any feature line exists without a size marker
      feature_lines=$(echo "$features_section" | grep '^[0-9]\.' || true)
      if [ -n "$feature_lines" ]; then
        missing_size=$(echo "$feature_lines" | grep -cv '(XS)\|(S)\|(M)\|(L)\|(XL)' || true)
        if [ "$missing_size" -gt 0 ] 2>/dev/null; then
          WARNINGS="$WARNINGS\n[METRONOME] $outcome_name: $missing_size feature(s) in Features List missing T-shirt size classification (XS/S/M/L/XL)"
        fi
      fi
    fi
  fi

done

# --- Check 10: Company Brain Completeness ---
# If outcomes exist, Company Brain should be at least Good (5 core files)
BRAIN_DIR="$PROJECT_DIR/.acit/company-brain"
if [ -d "$AC_DIR" ]; then
  if [ ! -d "$BRAIN_DIR" ]; then
    WARNINGS="$WARNINGS\n[METRONOME] Company Brain directory missing — run /acit:context before continuing"
  else
    brain_files=0
    for f in vision.md mission.md personas.md priorities.md red-lines.md; do
      if [ -f "$BRAIN_DIR/$f" ] && [ -s "$BRAIN_DIR/$f" ]; then
        brain_files=$((brain_files + 1))
      fi
    done
    if [ "$brain_files" -lt 5 ]; then
      WARNINGS="$WARNINGS\n[METRONOME] Company Brain incomplete ($brain_files/5 core files) — run /acit:context to fill gaps"
    fi
  fi
fi

# Output warnings if any were found
if [ -n "$WARNINGS" ]; then
  echo "<metronome-check>"
  echo -e "Workflow shortcut detection:$WARNINGS"
  echo ""
  echo "Resolve these before continuing, or record why they are intentional. See hooks/metronome-rules.md for details."
  echo "</metronome-check>"
fi

exit 0
