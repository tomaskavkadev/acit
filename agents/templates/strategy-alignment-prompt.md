# Strategy Alignment Agent — Prompt Template

Validates an outcome or idea against the Company Brain's strategic direction.

## Template

```
AGENT CONTEXT

Task: Evaluate strategic alignment of the proposed outcome against the Company Brain.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Outcome Description | — | {{outcome_description}} |
| Company Brain | {{company_brain_path}} | Strategic context: vision, mission, personas, priorities, red lines |
| Outcome File | {{outcome_file_path}} | Structured outcome definition (if exists) |

Constraints:
- Read-only — do not modify any files
- Check ALL Company Brain dimensions: vision alignment, mission fit, persona relevance, priority alignment, red-line violations
- Red-line violations are blocking — flag immediately

Expected Output:
Alignment verdict (ALIGNED / PARTIAL / MISALIGNED / UNKNOWN) with confidence percentage, rationale per dimension, and any red-line violations.

Escalation Target: AC (via the calling skill)
```

## Placeholders

| Placeholder | Description | Example |
|---|---|---|
| `{{outcome_description}}` | 1-2 sentence outcome description | "Increase developer onboarding completion from 40% to 75% in 90 days" |
| `{{company_brain_path}}` | Path to Company Brain directory | `.acit/company-brain/` |
| `{{outcome_file_path}}` | Path to outcome.md (or "N/A" if not yet created) | `.acit/outcomes/20260310-dev-onboarding/outcome.md` |
