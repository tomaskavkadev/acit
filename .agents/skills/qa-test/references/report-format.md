# QA Report Format — qa-test

### Report Format

```
QA Report — <feature>
Date: <ISO 8601>

Release Recommendation: SHIP | FIX | BLOCK

--- Functional Testing ---
Total: N | Passed: N | Failed: N | Skipped: N
Pass Rate: N%
P0 Failures: [list or "none"]

[Functional results table]

--- Non-Functional Testing ---
Performance: PASS | WARN | FAIL
Accessibility: PASS | WARN | FAIL
Security: PASS | WARN | FAIL

[Non-functional findings table]

--- Blocking Issues ---
[Numbered list of issues that prevent release]

--- Recommendations ---
[Prioritized list of fixes needed]

--- Release Decision ---
Recommendation: SHIP | FIX | BLOCK
Confidence: HIGH | MEDIUM | LOW
Rationale: <1-2 sentences>
```

