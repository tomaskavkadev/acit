# Error Recovery and Edge Cases — de-review

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No requirements spec found | Phase 0 cannot locate spec | Skip Phase 1 (spec compliance); proceed with quality-only review | Inform user: "No spec found; reviewing code quality only" |
| Agent fails after 3 attempts | Sub-agent returns errors 3 times | Mark that review stage as SKIPPED with reason | Include skip in report; don't block overall verdict |
| Code is generated/vendored | Files detected as auto-generated | Skip generated files; note in report | N/A — valid exclusion |
| Finding confidence below 70% | Agent uncertain about a finding | Mark as "Needs Discussion" instead of asserting PASS/FAIL | User reviews uncertain findings |
| Very large changeset (>50 files) | File count exceeds threshold | Prioritize by risk: security-sensitive files first, then business logic, then UI | Warn user that review may be less thorough on lower-priority files |

## Edge Cases

| Scenario | Handling |
|----------|----------|
| Review of a single config file | Skip Phase 1, 3, 4c; focus on Phase 2 quality only |
| PR has merge conflicts | Report: "Cannot review — resolve merge conflicts first" |
| No git changes detected (no argument, clean working tree) | Report: "Nothing to review" and exit |
| Review of test files only | Phase 2 focuses on test quality; skip Phase 3 overengineering for tests |
| User requests "quality only" review | Skip Phase 1 spec compliance; run Phases 2-4 only |
