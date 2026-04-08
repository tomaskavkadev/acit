# Error Recovery — de-debug

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Bug cannot be reproduced | 3 failed reproduction attempts | Check environment-specific factors; ask user for more context | Report unreproducible with all attempted steps documented |
| All hypotheses refuted | 5 hypotheses tested, all wrong | Expand investigation scope; look at upstream callers and downstream effects | Present full evidence report to user; ask for domain-specific hints |
| Fix introduces new failures | Regression check finds new test failures | Revert fix; reassess hypothesis — may be treating symptom not cause | If 3 fix attempts cause regressions, fundamental approach may be wrong |
| Test environment differs from production | Bug only appears in specific environment | Document environment differences; reproduce in matching environment | If environment can't be replicated, add targeted logging and deploy |
| Root cause is in third-party code | Investigation leads to external dependency | Verify with library docs/issues; check for known bugs | If confirmed library bug, recommend: pin version, patch, or replace |
| Intermittent bug with low reproduction rate | Less than 50% reproduction | Add strategic assertions/logging; increase reproduction attempts to 10 | If still intermittent, investigate race conditions or timing issues |
