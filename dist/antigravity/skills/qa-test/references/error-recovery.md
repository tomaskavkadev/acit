# Error Recovery — qa-test

## Rationalization Resistance

### Core rules

1. **Issue a PASS only after both functional and non-functional tests have run**, because a feature that works but is slow, inaccessible, or insecure still fails users.
2. **Pass every test through the evidence gate**, because a result without evidence can't be reviewed or reproduced.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Functional tests passed, ship it" | Non-functional tests (perf, a11y, security) are required too. |
| "The tests passed, trust me" | Show evidence. Screenshots, logs, or metrics. |

### Red Flags

- "If you find yourself issuing PASS without non-functional tests, stop." → Run all test types.
- "If you find yourself reporting without evidence, stop." → Every claim needs proof.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 3.11) |
| **Calls** | `functional-tester` (agent), `non-functional-tester` (agent) |
| **Consumes** | Feature spec from `pm-spec`, changed files |
| **Produces** | QA report with PASS/WARN/FAIL verdict |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Dev server fails to start | Non-zero exit code or timeout after 30s | Check logs, retry with clean install (`npm ci`), try alternate start command | Report to AC with error logs; skip browser tests, continue code-level tests |
| Test suite crashes mid-run | Non-zero exit, partial output | Isolate failing test, run remainder individually | Report partial results + crash details to AC |
| agent-browser cannot connect | Connection refused or timeout | Verify dev server is running, retry with correct port | Skip browser tests with documented reason; fall back to code inspection |
| Dependency install fails | `npm install` / `pip install` errors | Try `npm ci`, clear cache, check Node/Python version | Report to AC; test only what can run without missing deps |
| Flaky test (inconsistent results) | Different PASS/FAIL across 3 runs | Record all 3 results, note variance pattern | Escalate to AC with all outputs and a root-cause hypothesis |
| Missing test framework | No test runner config found | Verify via `package.json` scripts or config files | Use code inspection + manual Bash verification; note absence in report |
| Database unavailable for integration tests | Connection refused or auth failure | Check if containerized DB is configured, try docker compose up | Skip DB-dependent tests; note in report as BLOCKED |
| Out of memory during load test | OOM kill or process crash | Reduce concurrent users, shorten test duration | Report max achieved load level; note environment limitation |
| Accessibility tool not installed | Command not found | Try `npx axe` or `npx pa11y` (no install needed) | Fall back to manual code inspection for ARIA, labels, contrast |
| Security scan finds critical vulnerability | HIGH/CRITICAL CVE in npm audit | Stop remaining tests, document finding immediately | Escalate to AC immediately — do not wait for full suite |
