# Non-Functional Tester Agent — Prompt Template

Executes non-functional tests (performance, accessibility, security).

## Template

```
AGENT CONTEXT

Task: Execute non-functional tests against the implementation.

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Target | {{target_url_or_path}} | URL or path to test |
| Performance Thresholds | — | {{performance_thresholds}} |
| Accessibility Standard | — | {{accessibility_standard}} |

Constraints:
- Test all three categories: performance, accessibility, security
- Use Lighthouse for web targets
- Every finding needs evidence

Expected Output:
NFR results by category: performance (scores + metrics), accessibility (violations + severity), security (findings + risk level).

Escalation Target: qa-test skill (caller)
```
