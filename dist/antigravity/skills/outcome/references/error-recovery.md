# Error Recovery — outcome

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Company Brain is empty/missing | No files in `.acit/company-brain/` | Proceed without strategic alignment; warn AC that outcome is unanchored | Log skip in output; recommend creating Company Brain before next outcome |
| Strategy Alignment Agent detects red-line violation | Agent returns `RED-LINE VIOLATION` | Immediately surface to AC with specific red line and conflict | Halt outcome definition until AC resolves |
| AC provides contradictory answers in Phase 2 | Answer N conflicts with Answer M | Surface contradiction, ask AC to clarify which takes priority | After 2 clarification attempts, use most recent answer |
| Risk Assessment Agent finds critical unmitigable risk | Agent returns Critical risk with no viable mitigation | Present risk prominently in proposal; recommend AC reconsider scope | AC must explicitly accept the risk or revise the outcome |
| AC rejects proposal 3 times | 3 revision cycles in Phase 4 | Escalate: summarize all feedback, ask AC what fundamental change is needed | Suggest breaking the outcome into smaller, more agreeable pieces |
| No measurable metric can be identified | Phase 2 answers don't yield a quantifiable metric | Suggest proxy metrics from metrics-frameworks.md; present options to AC | If no metric works, warn AC that this outcome may be an "output" not an "outcome" |
