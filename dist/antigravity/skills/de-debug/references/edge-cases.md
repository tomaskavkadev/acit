# Edge Cases — de-debug

| Scenario | Handling |
|----------|----------|
| Bug is in production only, not reproducible locally | Add logging, deploy, collect evidence from production logs |
| Bug is a performance regression, not a functional failure | Use profiling tools; compare before/after for the suspected commit |
| "Bug" is actually a misunderstanding of expected behavior | Compare behavior to spec; if behavior matches spec, report "working as designed" |
| Bug involves multiple interacting systems | Trace the request across system boundaries; identify which system is at fault |
| Bug report is a feature request in disguise | Clarify with user; redirect to de-brainstorm if it's a new requirement |
