# Handoff Protocol

Standardized handoff templates for agent-to-agent and stage-to-stage transitions. Extends the Agent Report format from [context-protocol.md](context-protocol.md) with transition-specific fields.

## Handoff Report Base Format

Every handoff report inherits the Agent Report fields from [context-protocol.md](context-protocol.md) and adds transition-specific metadata. All 7 handoff types share this base structure:

```
HANDOFF REPORT

Handoff Type: Standard | QA Pass | QA Fail | Escalation | Phase Gate | Sprint/Session | Incident
Source: <agent name or skill that produced this handoff>
Target: <agent name or skill that will receive this handoff>

Verdict: PASS | WARN | FAIL | BLOCKED | ESCALATED
Confidence: <percentage>

Findings:
<Structured output per the agent's output_contract — inherited from Agent Report>

Handoff-Specific Fields:
<Varies by handoff type — see templates below>

Downstream Context:
<2-3 sentence summary of what the receiving agent needs to know — inherited from Agent Report>

Timestamp: <ISO 8601 timestamp of handoff creation>
```

### Base Format Rules

- **Every handoff includes Verdict and Confidence** — these are inherited from the Agent Report and are never optional
- **Handoff-Specific Fields vary by template** — each of the 7 types adds its own fields in this section
- **Source and Target are explicit** — never leave the receiver implicit; name the exact agent or skill
- **Timestamp is mandatory** — handoffs cross boundaries where timing matters for debugging and audit

## Template 1: Standard Handoff

Normal agent-to-agent transition within a skill. Used when one agent completes its work and passes results to the next agent in the pipeline.

```
HANDOFF REPORT

Handoff Type: Standard
Source: <source agent name>
Target: <target agent name>

Verdict: <PASS | WARN | FAIL | BLOCKED | ESCALATED>
Confidence: <percentage>

Findings:
<Structured findings from the source agent's work>

Task Completed:
<1-2 sentence summary of what the source agent accomplished>

Output Artifacts:
| Name | Path | Summary |
|------|------|---------|
| <artifact name> | <file path or location> | <1-2 sentence summary of contents and relevance> |

Remaining Work Items:
- <item 1: what still needs to be done>
- <item 2>
(or "None — task fully complete")

Suggested Next Steps:
- <step 1: recommended action for the target agent>
- <step 2>

Downstream Context:
<2-3 sentence summary for the receiving agent>

Timestamp: <ISO 8601>
```

### Example

```
HANDOFF REPORT

Handoff Type: Standard
Source: code-quality-auditor
Target: fix-implementer

Verdict: WARN
Confidence: 88%

Findings:
| Severity | File:Line | Description | Suggestion |
|----------|-----------|-------------|------------|
| HIGH | src/auth/login.ts:47 | SQL query built via string concatenation | Use parameterized query |
| MEDIUM | src/auth/login.ts:82 | Error message leaks stack trace to client | Return generic error, log details server-side |
| LOW | src/auth/session.ts:15 | Unused import of `crypto` module | Remove unused import |

Task Completed:
Security and quality audit of the authentication module completed. Three findings identified, one HIGH severity.

Output Artifacts:
| Name | Path | Summary |
|------|------|---------|
| Audit report | .acit/reports/auth-audit-2026-03-21.md | Full findings table with severity classifications and fix suggestions |

Remaining Work Items:
- None — audit scope fully covered

Suggested Next Steps:
- Fix HIGH severity SQL injection issue first (src/auth/login.ts:47)
- Address MEDIUM error-leaking issue before merge
- LOW item can be deferred to a cleanup pass

Downstream Context:
Auth module audit found one HIGH (SQL injection via string concat), one MEDIUM (stack trace leak), and one LOW (unused import). The HIGH issue is blocking — it must be fixed before the PR can merge. No systemic patterns detected; issues are localized to login.ts.

Timestamp: 2026-03-21T14:32:00Z
```

## Template 2: QA Pass

Quality check passed. The producer's work meets all acceptance criteria and can proceed downstream.

```
HANDOFF REPORT

Handoff Type: QA Pass
Source: <QA agent name>
Target: <next stage agent or orchestrator>

Verdict: PASS
Confidence: <percentage>

Findings:
<Structured test/check results>

Test Results Summary:
| Category | Passed | Failed | Skipped | Total |
|----------|--------|--------|---------|-------|
| <category> | <n> | <n> | <n> | <n> |

Pass Criteria Met:
- <criterion 1>: MET — <evidence>
- <criterion 2>: MET — <evidence>
- <criterion N>: MET — <evidence>

Metrics Snapshot:
| Metric | Value | Threshold | Status |
|--------|-------|-----------|--------|
| <metric name> | <measured value> | <required threshold> | PASS |

Coverage Stats:
| Scope | Line Coverage | Branch Coverage |
|-------|--------------|-----------------|
| <module or area> | <percentage> | <percentage> |

Release Readiness:
<1-2 sentence statement on whether the work is ready for the next stage, with any caveats>

Downstream Context:
<2-3 sentence summary for the receiving agent>

Timestamp: <ISO 8601>
```

### Example

```
HANDOFF REPORT

Handoff Type: QA Pass
Source: test-runner
Target: deployment-orchestrator

Verdict: PASS
Confidence: 95%

Findings:
All 142 tests pass. No regressions detected against the baseline. Performance benchmarks within acceptable range.

Test Results Summary:
| Category | Passed | Failed | Skipped | Total |
|----------|--------|--------|---------|-------|
| Unit tests | 98 | 0 | 2 | 100 |
| Integration tests | 34 | 0 | 0 | 34 |
| E2E tests | 8 | 0 | 0 | 8 |

Pass Criteria Met:
- Zero failing tests: MET — 140/142 pass, 2 skipped (platform-specific, not applicable)
- No regressions from baseline: MET — diff against main shows no removed or broken tests
- Performance within 10% of baseline: MET — p95 latency 142ms vs 138ms baseline (+2.9%)

Metrics Snapshot:
| Metric | Value | Threshold | Status |
|--------|-------|-----------|--------|
| p95 latency | 142ms | <150ms | PASS |
| Memory usage peak | 128MB | <256MB | PASS |
| Build time | 47s | <120s | PASS |

Coverage Stats:
| Scope | Line Coverage | Branch Coverage |
|-------|--------------|-----------------|
| src/auth/ | 94% | 87% |
| src/api/ | 91% | 83% |
| Overall | 89% | 81% |

Release Readiness:
All pass criteria met. The 2 skipped tests are Windows-specific (CI runs Linux) and are tracked in issue #412. No blockers for deployment.

Downstream Context:
QA gate passed with 95% confidence. All 140 applicable tests pass, performance is within thresholds, and coverage exceeds minimums. Two platform-specific tests were skipped (tracked). Safe to proceed to deployment.

Timestamp: 2026-03-21T15:10:00Z
```

## Template 3: QA Fail

Quality check failed. Work must return to the producer for fixes before it can proceed.

```
HANDOFF REPORT

Handoff Type: QA Fail
Source: <QA agent name>
Target: <return-to agent — the original producer>

Verdict: FAIL
Confidence: <percentage>

Findings:
<Full structured findings>

Blocking Findings:
| # | Severity | File:Line | Description | Pass Criterion Violated |
|---|----------|-----------|-------------|------------------------|
| 1 | <CRITICAL/HIGH> | <file:line> | <description> | <which criterion failed> |

Non-Blocking Findings:
| # | Severity | File:Line | Description |
|---|----------|-----------|-------------|
| 1 | <MEDIUM/LOW> | <file:line> | <description> |
(or "None")

Fix Priority Order:
1. <blocking finding #> — <reason this should be fixed first>
2. <blocking finding #> — <reason>

Estimated Effort:
<rough estimate — e.g., "30 minutes for the blocking issues, 1 hour including non-blocking">

Suggested Fix Approach:
- Finding #1: <specific fix suggestion>
- Finding #2: <specific fix suggestion>

Return-To: <agent name or skill that should receive this for rework>

Downstream Context:
<2-3 sentence summary explaining what failed and what the producer needs to do>

Timestamp: <ISO 8601>
```

### Example

```
HANDOFF REPORT

Handoff Type: QA Fail
Source: test-runner
Target: fix-implementer

Verdict: FAIL
Confidence: 92%

Findings:
3 test failures detected. 2 are blocking (regression and security), 1 is non-blocking (style).

Blocking Findings:
| # | Severity | File:Line | Description | Pass Criterion Violated |
|---|----------|-----------|-------------|------------------------|
| 1 | CRITICAL | src/auth/login.ts:47 | SQL injection via string concatenation — test `auth.injection.01` fails | Zero security vulnerabilities |
| 2 | HIGH | src/api/users.ts:112 | GET /users returns 500 after refactor — test `api.users.list` fails | Zero regression failures |

Non-Blocking Findings:
| # | Severity | File:Line | Description |
|---|----------|-----------|-------------|
| 1 | LOW | src/auth/session.ts:15 | Unused import flagged by linter |

Fix Priority Order:
1. Finding #1 (CRITICAL) — security vulnerability, must be resolved before any merge
2. Finding #2 (HIGH) — regression breaks existing functionality

Estimated Effort:
20 minutes for the blocking issues. The SQL injection fix is a parameterized query swap. The regression is likely a missing null check after the refactor.

Suggested Fix Approach:
- Finding #1: Replace string concatenation at login.ts:47 with `db.query("SELECT * FROM users WHERE email = $1", [email])`
- Finding #2: Check for null return from `userRepository.findAll()` at users.ts:112 — the refactor removed the default empty array

Return-To: fix-implementer

Downstream Context:
QA failed with 2 blocking issues: a SQL injection vulnerability in login.ts and a regression in the users API endpoint. The fix-implementer should address the CRITICAL injection issue first (parameterized query swap), then the HIGH regression (null check). Re-run QA after fixes.

Timestamp: 2026-03-21T15:45:00Z
```

## Template 4: Escalation Handoff

Handing off an issue to the AC or a peer specialist because the current agent cannot resolve it. Cross-references the escalation report format from [escalation-protocol.md](escalation-protocol.md).

```
HANDOFF REPORT

Handoff Type: Escalation
Source: <escalating agent name>
Target: <peer specialist agent name | "AC">

Verdict: ESCALATED
Confidence: <percentage — typically below 70%>

Findings:
<Partial findings completed before escalation>

Escalation Tier: 2 (Peer) | 3 (AC)
Trigger Reason: <which mandatory escalation trigger was hit — per escalation-protocol.md>

Partial Results:
<What the agent accomplished before getting stuck — structured output so far>

Hypotheses Tried:
1. <hypothesis> — Result: <confirmed/refuted/inconclusive> — Evidence: <summary>
2. <hypothesis> — Result: <confirmed/refuted/inconclusive> — Evidence: <summary>

Specific Question:
<The precise question that needs answering to unblock this work>

Recommended Next Step:
<What the escalating agent believes should happen, if it has an opinion>

Downstream Context:
<2-3 sentence summary of the situation for the receiving agent or AC>

Timestamp: <ISO 8601>
```

This template aligns with the Escalation Report format in [escalation-protocol.md](escalation-protocol.md). The key difference is that this template wraps the escalation in the standard Handoff Report structure, making it compatible with automated handoff pipelines.

### Example

```
HANDOFF REPORT

Handoff Type: Escalation
Source: code-quality-auditor
Target: AC

Verdict: ESCALATED
Confidence: 55%

Findings:
| Severity | File:Line | Description | Confidence |
|----------|-----------|-------------|------------|
| CRITICAL? | src/payments/stripe.ts:89 | Possible race condition in payment capture — concurrent requests may double-charge | 55% |

Escalation Tier: 3 (AC)
Trigger Reason: Confidence below 70% on a CRITICAL finding

Partial Results:
Identified a suspicious pattern where `capturePayment()` reads balance, then writes updated balance without a transaction lock. Under concurrent load this could result in double-charges. However, the Stripe SDK may handle idempotency internally — the agent lacks domain knowledge to confirm.

Hypotheses Tried:
1. Stripe SDK handles idempotency via idempotency keys — Result: inconclusive — Evidence: idempotency key is set on line 85 but only for the initial charge, not the capture call
2. Database transaction wraps the full flow — Result: refuted — Evidence: no transaction boundary found in the call chain from controller to service

Specific Question:
Does the Stripe SDK's capture endpoint guarantee idempotency even without an explicit idempotency key, or do we need to add a database-level lock around the capture flow?

Recommended Next Step:
Consult Stripe documentation or a payments domain specialist. If the SDK does not guarantee capture idempotency, add a database advisory lock around the capture flow.

Downstream Context:
Audit found a potential race condition in payment capture that could cause double-charges. Confidence is 55% because the Stripe SDK may handle this internally. The AC needs to determine whether Stripe's capture endpoint is inherently idempotent before this can be classified as a real vulnerability or a false positive.

Timestamp: 2026-03-21T16:00:00Z
```

## Template 5: Phase Gate Handoff

Stage boundary transition in a multi-phase workflow. Used when one workflow stage completes and control passes to the next stage through a formal gate.

```
HANDOFF REPORT

Handoff Type: Phase Gate
Source: <completing stage name or orchestrator>
Target: <next stage name or orchestrator>

Verdict: <PASS | WARN | FAIL | BLOCKED>
Confidence: <percentage>

Findings:
<Summary of stage outputs and gate evaluation>

Stage Completed: <name of the stage that just finished — e.g., "Design", "Implementation", "QA">

Gate Summary:
  Key Findings:
  - <finding 1 — most important outcome of this stage>
  - <finding 2>
  - <finding N>

  Risks:
  - <risk 1 — unresolved risk carried forward>
  - <risk 2>
  (or "None identified")

  Metrics:
  | Metric | Value | Target | Status |
  |--------|-------|--------|--------|
  | <metric> | <value> | <target> | <MET/NOT MET> |

Gate Verdict: APPROVED | REVISED | PIVOTED | STOPPED
  APPROVED — stage objectives met, proceed as planned
  REVISED — stage objectives partially met, proceed with adjustments noted below
  PIVOTED — stage revealed the need for a different approach, proceed with new direction
  STOPPED — stage objectives not met, do not proceed until blockers are resolved

Artifacts Produced:
| Name | Path | Summary |
|------|------|---------|
| <artifact> | <path> | <what it contains and why it matters for downstream> |

Artifacts Expected by Next Stage:
| Name | Expected Path | Description |
|------|---------------|-------------|
| <artifact> | <path> | <what the next stage needs to produce or consume> |

Open Items Carried Forward:
- <item 1: unresolved item and its current status>
- <item 2>
(or "None")

Decisions Log Snapshot:
| Decision | Rationale | Made By | Date |
|----------|-----------|---------|------|
| <decision> | <why> | <who — agent name or AC> | <date> |

Downstream Context:
<2-3 sentence summary for the next stage>

Timestamp: <ISO 8601>
```

### Example

```
HANDOFF REPORT

Handoff Type: Phase Gate
Source: design-stage
Target: implementation-stage

Verdict: PASS
Confidence: 90%

Findings:
Design stage completed. API contract, database schema, and component architecture all reviewed and approved. One design risk (caching strategy) deferred to implementation for prototyping.

Stage Completed: Design

Gate Summary:
  Key Findings:
  - API contract covers all 12 endpoints required by the product spec
  - Database schema supports multi-tenancy without breaking changes to existing tables
  - Component architecture follows the established hexagonal pattern

  Risks:
  - Caching strategy for the dashboard endpoint is unresolved — two approaches proposed, needs prototyping during implementation to decide
  - Third-party rate limits on the geocoding API may require a queue-based fallback

  Metrics:
  | Metric | Value | Target | Status |
  |--------|-------|--------|--------|
  | API endpoints specified | 12/12 | 12/12 | MET |
  | Schema migration reversibility | 100% | 100% | MET |
  | Design review coverage | 100% | 100% | MET |

Gate Verdict: APPROVED

Artifacts Produced:
| Name | Path | Summary |
|------|------|---------|
| API contract | docs/api-contract-v2.yaml | OpenAPI 3.1 spec with all 12 endpoints, request/response schemas, error codes |
| DB migration plan | docs/migration-plan.md | 4-step migration with rollback scripts for each step |
| Component diagram | docs/architecture.mmd | Mermaid diagram showing service boundaries and data flow |

Artifacts Expected by Next Stage:
| Name | Expected Path | Description |
|------|---------------|-------------|
| Implementation branch | feature/dashboard-v2 | Working code implementing the API contract |
| Test suite | tests/dashboard-v2/ | Unit and integration tests covering all 12 endpoints |
| Cache prototype | docs/cache-prototype-results.md | Benchmark results comparing the two caching approaches |

Open Items Carried Forward:
- Caching strategy: two approaches proposed (Redis TTL vs. stale-while-revalidate). Implementation stage should prototype both and benchmark before committing.
- Geocoding rate limit: fallback queue design deferred to implementation. Current estimate: 50 req/s limit, expected peak: 30 req/s (safe margin but monitor).

Decisions Log Snapshot:
| Decision | Rationale | Made By | Date |
|----------|-----------|---------|------|
| Use PostgreSQL row-level security for multi-tenancy | Avoids application-level tenant filtering bugs; enforced at DB layer | AC | 2026-03-18 |
| Hexagonal architecture for dashboard service | Consistent with existing services; enables swapping cache layer during prototyping | design-architect | 2026-03-19 |

Downstream Context:
Design stage approved. All 12 API endpoints are specified, the DB migration plan has rollback support, and the component architecture follows the existing hexagonal pattern. The implementation stage should prioritize the cache strategy prototype early (two approaches need benchmarking) and monitor geocoding rate limits against the 50 req/s cap.

Timestamp: 2026-03-21T10:00:00Z
```

## Template 6: Sprint/Session Handoff

Session was interrupted or a time boundary was hit. This template captures WIP state so a future agent (or the same agent in a new session) can resume without context loss.

```
HANDOFF REPORT

Handoff Type: Sprint/Session
Source: <agent or session identifier>
Target: <resuming agent or "next session">

Verdict: <WARN | BLOCKED>
Confidence: <percentage — confidence in the WIP state accuracy>

Findings:
<What was accomplished during this session>

WIP State:
<Description of work in progress — what is partially done and its current state>

Last Completed Action:
<The last fully completed step before the session ended>

Next Planned Action:
<What the agent was about to do when the session ended>

Open Questions:
- <question 1: unresolved question that may affect the next action>
- <question 2>
(or "None")

Environment State:
  Branch: <current git branch>
  Uncommitted Changes: <yes/no — if yes, list affected files>
  Running Services: <any services or processes left running>
  Dependencies: <any pending installs or environment setup needed>

Resume Instructions:
1. <step 1: what the resuming agent should do first>
2. <step 2: next action>
3. <step N>

Downstream Context:
<2-3 sentence summary of where things stand for the resuming agent>

Timestamp: <ISO 8601>
```

### Example

```
HANDOFF REPORT

Handoff Type: Sprint/Session
Source: fix-implementer (session 2026-03-21-pm)
Target: next session

Verdict: WARN
Confidence: 85%

Findings:
Fixed 2 of 3 blocking issues from the QA Fail handoff. SQL injection fix is complete and tested. Users API regression fix is complete and tested. Linter cleanup (non-blocking) not yet started.

WIP State:
The two blocking fixes (SQL injection in login.ts and null check in users.ts) are implemented and pass their respective tests locally. The non-blocking linter issue (unused import in session.ts) has not been addressed. All changes are staged but not committed — the agent was preparing a commit message when the session ended.

Last Completed Action:
Ran `npm test -- --filter auth` — all 34 auth tests pass including the new parameterized query test.

Next Planned Action:
Commit the two blocking fixes, then address the unused import in session.ts, then run the full test suite.

Open Questions:
- Should the unused import fix (session.ts:15) be included in the same commit or a separate one?
- The parameterized query fix changed the query interface — should the migration guide be updated?

Environment State:
  Branch: fix/auth-security-audit
  Uncommitted Changes: yes — src/auth/login.ts, src/api/users.ts, tests/auth/login.test.ts, tests/api/users.test.ts
  Running Services: none
  Dependencies: all installed, no pending setup

Resume Instructions:
1. Review staged changes in login.ts and users.ts to confirm they match the fix suggestions
2. Commit the two blocking fixes with message referencing the QA Fail handoff
3. Remove unused import in src/auth/session.ts:15
4. Run full test suite (`npm test`) to confirm no regressions
5. Create QA Pass handoff if all tests pass

Downstream Context:
Two of three QA issues are fixed and locally tested. Changes are staged but uncommitted on branch fix/auth-security-audit. The resuming agent should commit, fix the remaining linter issue, run the full suite, and hand off back to QA.

Timestamp: 2026-03-21T17:30:00Z
```

## Template 7: Incident Handoff

Emergency or hotfix context. Used when an urgent issue requires immediate attention and context must be transferred quickly and completely.

```
HANDOFF REPORT

Handoff Type: Incident
Source: <detecting agent or operator>
Target: <incident responder agent or AC>

Verdict: FAIL
Confidence: <percentage>

Findings:
<What has been observed so far>

Severity: P0 | P1 | P2 | P3
  P0 — Service down, data loss, or security breach in progress
  P1 — Major feature broken, significant user impact, no workaround
  P2 — Feature degraded, workaround available, moderate user impact
  P3 — Minor issue, low impact, can wait for next scheduled release

Symptoms Observed:
- <symptom 1: what is happening, when it started, frequency>
- <symptom 2>

Impact Scope:
<Who/what is affected — number of users, services, data, revenue>

Time-Critical Constraints:
- <constraint 1 — e.g., "SLA breach in 2 hours", "data retention window closes at midnight">
- <constraint 2>
(or "No time constraints beyond standard resolution targets")

Initial Diagnosis:
<What the detecting agent believes is the root cause, with evidence and confidence level>

What Has Been Tried:
1. <action 1> — Result: <what happened>
2. <action 2> — Result: <what happened>
(or "Nothing yet — this is the initial detection report")

What Needs to Happen Next:
1. <immediate action 1 — highest priority>
2. <immediate action 2>

Rollback Option:
  Available: yes | no
  Instructions: <how to rollback if available — e.g., "revert commit abc123 and redeploy", "restore database snapshot from 2026-03-21T14:00:00Z">
  Risk: <any risk associated with the rollback — e.g., "loses 2 hours of user data", "none">

Downstream Context:
<2-3 sentence summary of the incident for the responder>

Timestamp: <ISO 8601>
```

### Example

```
HANDOFF REPORT

Handoff Type: Incident
Source: monitoring-agent
Target: AC

Verdict: FAIL
Confidence: 78%

Findings:
Payment processing failures spiking. 23% of checkout attempts returning 500 errors since 14:15 UTC. Correlates with deployment of commit e4f2a1b (payment service refactor) at 14:10 UTC.

Severity: P1

Symptoms Observed:
- 500 errors on POST /api/payments/capture since 14:15 UTC
- Error rate: 23% of requests (baseline: <0.1%)
- Stripe webhook delivery succeeding but capture callback failing
- No errors in other services — isolated to payment-service

Impact Scope:
Approximately 23% of checkout attempts are failing. Estimated 340 affected users in the last 45 minutes. Revenue impact estimated at $12,000/hour if unresolved.

Time-Critical Constraints:
- Revenue impact is ongoing — every hour of delay costs approximately $12,000
- Stripe holds uncaptured charges for 7 days — affected charges can be recovered if fixed within that window

Initial Diagnosis:
The payment capture endpoint is failing because commit e4f2a1b changed the Stripe API version from 2024-12-18 to 2025-01-15. The new API version returns a different response shape for capture calls, and the response parser throws on the unexpected field `payment_method_details.card.network_transaction_id`. Confidence: 78% — this matches the error logs but the 23% failure rate (not 100%) suggests there may be an additional factor.

What Has Been Tried:
1. Confirmed error correlates with deployment timestamp — Result: strong correlation (14:10 deploy, 14:15 first errors, 5-minute warm-up matches pod rollout)
2. Checked Stripe status page — Result: no ongoing incidents on Stripe's side
3. Reviewed error logs — Result: TypeError at stripe-client.ts:142, `Cannot read property 'brand' of undefined` on the new response shape

What Needs to Happen Next:
1. Decide: rollback to previous deployment or hotfix the response parser
2. If hotfix: update stripe-client.ts:142 to handle both old and new Stripe response shapes
3. Monitor error rate after fix to confirm resolution
4. Investigate why only 23% of requests fail (hypothesis: A/B pod rollout, some pods still on old code)

Rollback Option:
  Available: yes
  Instructions: Run `kubectl rollout undo deployment/payment-service -n production` to revert to the previous deployment (commit a1b2c3d). Alternatively, revert commit e4f2a1b and push to trigger a new deployment.
  Risk: None — the previous version was stable. Uncaptured charges from the incident window will need manual reconciliation regardless of fix approach.

Downstream Context:
Payment capture is failing for ~23% of requests since the 14:10 UTC deployment. Root cause is likely a Stripe API version upgrade that changed the capture response shape. Rollback is available and safe. The AC needs to decide between rollback (immediate, zero risk) or hotfix (15-minute fix, resolves the version issue permanently).

Timestamp: 2026-03-21T15:00:00Z
```

## When to Use Which Template

| Transition Scenario | Template | Key Signal |
|---------------------|----------|------------|
| Agent finishes its task, passes results to the next agent in the pipeline | **Standard** | Normal completion, work continues forward |
| QA/validation agent confirms work meets acceptance criteria | **QA Pass** | All checks pass, proceed downstream |
| QA/validation agent finds blocking issues | **QA Fail** | Work must return to producer for fixes |
| Agent hits an escalation trigger (low confidence, scope expansion, ambiguity) | **Escalation** | Agent cannot resolve the issue alone |
| Workflow moves from one stage to the next (e.g., Design to Implementation) | **Phase Gate** | Formal stage boundary with gate criteria |
| Session ends before work is complete (timeout, token limit, interruption) | **Sprint/Session** | Work in progress, needs resume |
| Production issue, security incident, or urgent hotfix required | **Incident** | Time-sensitive, high-impact problem |
| Agent fails and returns work to a previous agent | **QA Fail** | Use QA Fail even for non-QA rejections — the structure fits any "return to sender" scenario |
| Multiple issues found, some blocking and some not | **QA Fail** | Separate blocking from non-blocking; let the producer prioritize |
| Stage completed but with significant caveats or direction change | **Phase Gate** with REVISED or PIVOTED verdict | Gate passed but the plan changed |

## Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| **Missing output artifacts** | Receiving agent cannot find or verify the source agent's work products | Always list artifacts with paths and summaries in the handoff |
| **Vague downstream context** | Receiving agent must re-derive context from raw findings, wasting turns | Write a specific 2-3 sentence summary tailored to what the receiver needs to know |
| **Losing escalation items across handoffs** | Issues flagged by one agent silently disappear when crossing an agent boundary | Carry escalation items forward explicitly; never drop them without resolution |
| **Using Standard when QA Fail is needed** | Blocking issues get buried in a generic handoff, producer does not know to fix them | If the verdict is FAIL, use the QA Fail template with blocking/non-blocking separation |
| **Skipping Phase Gate at stage boundaries** | Stage transitions happen without formal evaluation, risks and decisions are not recorded | Always use Phase Gate at stage boundaries — the gate summary and decisions log prevent context loss |
| **No resume instructions in Sprint/Session** | Resuming agent wastes turns reconstructing what to do next | Include explicit numbered steps for resumption, starting from the current state |
| **Incident without rollback assessment** | Responder wastes critical time evaluating rollback feasibility during an outage | Always assess rollback availability upfront, even if the answer is "not available" |
| **Omitting timestamp** | Handoff ordering becomes ambiguous, incident timelines cannot be reconstructed | Every handoff must include an ISO 8601 timestamp |
| **Implicit target** | Handoff goes to "whoever picks it up" — no clear ownership | Always name the specific target agent or skill; if unknown, escalate to the orchestrator |
| **Mixing handoff types** | A single report tries to be both a QA Fail and an Escalation, muddying the routing | Choose the primary handoff type. If both apply, create the primary handoff and reference the other (e.g., QA Fail with an escalation item) |
