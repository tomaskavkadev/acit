# Review Report Format — de-review

### Report Format

```
Review Report — <target>
Date: <ISO 8601>

Overall: PASS | WARN | FAIL

--- Stage 1: Spec Compliance ---
Verdict: PASS | PARTIAL | FAIL | SKIPPED
Items checked: N
Passed: N | Failed: N | Partial: N

[Compliance matrix table]

--- Stage 2: Code Quality ---
Verdict: PASS | WARN | FAIL
Findings: N total (H high, M medium, L low)

[Findings table]

--- Stage 3: Overengineering Check ---
Verdict: PASS | WARN | FAIL
Findings: N total (H high, M medium, L low)

[Overengineering findings table]

--- Stage 4a: Dependency Audit ---
Verdict: PASS | WARN | FAIL | SKIPPED
New dependencies: N reviewed

[Dependency audit table]

--- Stage 4b: Error Handling ---
Verdict: PASS | WARN | FAIL
Findings: N total (H high, M medium, L low)

[Error handling findings table]

--- Stage 4c: UX Consistency ---
Verdict: PASS | WARN | FAIL | SKIPPED
Components reviewed: N

[UX findings table]

--- Stage 4d: Design Quality ---
Verdict: PASS | WARN | FAIL | SKIPPED
Visual quality, anti-AI-slop, web guidelines: N findings

[Design quality findings table]

--- Summary ---
Blocking issues: [list or "none"]
Recommended fixes: [prioritized list]
```
