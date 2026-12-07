---
name: ops-deploy
description: >
  Use when the user needs to deploy code to any environment — staging, production,
  or canary. Also use when the user says "ship it", "deploy to production",
  "push to staging", or "roll out the release".
  Triggers on /acit:ops-deploy <environment>.
disable-model-invocation: true
allowed-tools: Read, Grep, Glob, Bash
argument-hint: "<environment>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: ops
  acit-tier: balanced
  acit-side-effects: deploys
effort: medium
---

# ops-deploy — Deployment Orchestration

## Overview

Orchestrates a complete deployment pipeline from pre-flight checks through post-deploy monitoring. The skill adapts its strategy based on the target environment, risk level, and infrastructure context.

```
/acit:ops-deploy <environment>
```

Where `<environment>` is the deployment target (e.g., `staging`, `production`, `canary`, or a custom environment name).


## When NOT to Use

- **Infrastructure setup** → use `/acit:ops-setup`
- **Monitoring** → use `/acit:ops-monitor`
- **Code review** → use `/acit:de-review`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Pre-Deploy Checks** | Autonomous | Validate branch state, test results, build artifacts, and environment config |
| 2 | **Strategy Selection** | Interactive | Choose deployment strategy based on risk profile and environment |
| 3 | **Execution** | Autonomous | Run the deployment using the selected strategy |
| 4 | **Health Verification** | Autonomous | Confirm the deployment is healthy via endpoint checks and log analysis |
| 5 | **Rollout Monitoring** | Interactive | Watch metrics, confirm stability, and decide to proceed or roll back |

---

## Phase 1: Pre-Deploy Checks

Validate that the codebase and environment are ready for deployment. Failures here block the pipeline before anything risky happens.

**Checks to run:**

1. **Branch state** — Working tree clean, on expected branch, up to date with remote
2. **Test suite** — All tests pass (run the project's test command)
3. **Build artifacts** — Build succeeds and produces expected output
4. **Environment config** — Required environment variables and secrets are set for the target
5. **Dependency audit** — No known critical vulnerabilities in dependencies
6. **Migration status** — Pending database migrations identified and flagged

Present a summary table of all checks with pass/fail status. If any critical check fails, stop and report the failure — do not proceed to Phase 2.

**Check summary format:**

```
| Check | Status | Detail |
|-------|--------|--------|
| Branch state | PASS | main @ abc1234, clean |
| Test suite | PASS | 142 passed, 0 failed |
| Build | PASS | dist/ generated (2.1 MB) |
| Env config | WARN | SENTRY_DSN not set (optional) |
| Dependencies | PASS | 0 critical vulnerabilities |
| Migrations | INFO | 1 pending migration |
```

## Phase 2: Strategy Selection

<deployment_strategy type="selection">

Present deployment strategy options to the user based on the target environment and risk profile. Each option includes trade-offs so the user can make an informed choice.

**Decision factors:**
- Target environment (staging vs. production)
- Change scope (small patch vs. large feature)
- Rollback complexity (stateless service vs. database migration involved)
- Traffic volume and time sensitivity
- Feature flag availability (allows instant rollback without redeployment)
- Database migration presence (constrains rollback options)

For staging environments, default to a direct deployment unless the user specifies otherwise. For production, recommend a progressive strategy (canary or rolling) and require explicit confirmation.

For detailed strategy descriptions, decision criteria, and configuration examples, read [references/deployment-strategies.md](references/deployment-strategies.md).

</deployment_strategy>

**User confirmation required before proceeding:**

```
Deploy to <environment> using <strategy>?
- Artifact: <build hash/tag>
- Changes: <commit count> commits since last deploy
- Strategy: <selected strategy with brief description>

Confirm? (yes/no/change strategy)
```

## Phase 3: Execution

Execute the deployment using the confirmed strategy. This phase runs the actual deployment commands specific to the project's infrastructure.

**Execution steps:**

1. Tag the release (e.g., `v1.2.3` or `deploy-<timestamp>`)
2. Run any pre-deploy hooks (database migrations, cache warming)
3. Execute the deployment command for the selected strategy
4. Capture deployment output and artifact identifiers

Production deploy commands (for example `vercel --prod`, `fly deploy`, `kubectl apply`, `terraform apply`) are also gated by the plugin's PreToolUse guard (`hooks/guard-side-effects.sh`), which asks the user before running them.

Log every command and its output. If any step fails, halt immediately — do not attempt to continue a partially failed deployment. Report the failure and suggest remediation steps.

## Phase 4: Health Verification

Verify that the newly deployed version is healthy before declaring success.

**Verification checks:**

1. **Process health** — Application process is running, no crash loops
2. **Endpoint checks** — Key HTTP endpoints return expected status codes
3. **Log analysis** — No error spikes in the first 2-5 minutes post-deploy
4. **Smoke tests** — Run the project's smoke test suite if one exists
5. **Dependency connectivity** — Database, cache, and external service connections healthy

Run checks in sequence with a brief wait between each (services need time to stabilize). Present results as they complete rather than waiting for all checks to finish.

**Health check format:**

```
| Check | Status | Detail |
|-------|--------|--------|
| Process health | PASS | 3/3 instances running |
| GET /health | PASS | 200 OK (45ms) |
| GET /api/status | PASS | 200 OK (120ms) |
| Error rate | PASS | 0.02% (baseline: 0.03%) |
| Smoke tests | PASS | 8/8 passed |
| DB connection | PASS | Pool active, 12ms latency |
```

If health checks fail, immediately present rollback options. For rollback procedures and decision criteria, read [references/rollback.md](references/rollback.md).

## Phase 5: Rollout Monitoring

For progressive deployments (canary, rolling), monitor metrics during the rollout and decide whether to proceed or roll back.

**Monitoring loop:**

1. Report current rollout percentage and traffic split
2. Present key metrics: error rate, latency (p50/p95/p99), throughput
3. Compare metrics against the baseline (pre-deploy values)
4. Ask user: **proceed** (increase traffic), **hold** (wait and observe), or **rollback**

For direct deployments, this phase is a 5-minute observation window with a final stability confirmation.

**Rollout progress format:**

```
Canary: 10% traffic | 5 min elapsed

| Metric | Canary | Baseline | Status |
|--------|--------|----------|--------|
| Error rate | 0.12% | 0.10% | OK |
| p50 latency | 45ms | 42ms | OK |
| p99 latency | 220ms | 195ms | WATCH |
| Throughput | 1.2k rps | 12k rps | OK (proportional) |

Action? [proceed to 25% / hold / rollback]
```

If metrics degrade beyond acceptable thresholds, recommend rollback and explain the evidence. For rollback procedures, read [references/rollback.md](references/rollback.md).

---

## Completion

When the deployment is fully rolled out and stable, produce a deployment summary:

```
Deployment Complete

| Field | Value |
|-------|-------|
| Environment | production |
| Strategy | canary (10% -> 25% -> 50% -> 100%) |
| Version | v1.2.3 (abc1234) |
| Duration | 23 minutes |
| Status | healthy |
| Rollback tag | deploy-previous-20260310-1400 |
```

Tag the deployment in git and record the deployment metadata for future reference.

- Pre-deploy checks must all pass before proceeding (warnings are acceptable, failures are not)
- Production deployments require explicit user confirmation at Phase 2 and again before Phase 3 execution
- Every deployment command and its output is logged for audit purposes
- Rollback capability must be confirmed before starting any production deployment
- Progressive rollouts pause at each traffic increment for user decision
- Health check failures trigger automatic rollback recommendation (user confirms)
- Zero-downtime database migrations must use expand/contract pattern
- Feature flag state must be verified before and after deployment
| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Pre-deploy check failure | Any critical check returns FAIL in Phase 1 | Halt pipeline, report failing check with remediation steps | Immediately — do not proceed to Phase 2 |
| Build artifact missing | Build output directory empty or expected files not found | Re-run build step; if still fails, report build configuration issue | After 2 build attempts |
| Deployment command fails | Non-zero exit code from deploy command in Phase 3 | Halt deployment, capture error output, recommend rollback | Immediately — do not attempt partial recovery |
| Health checks fail post-deploy | >50% of health checks return non-200 or timeout in Phase 4 | Recommend immediate rollback with evidence | Immediately — present rollback options |
| Canary metrics degrade | Error rate >2x baseline or p99 latency >3x baseline during Phase 5 | Recommend rollback, present metric comparison | Immediately — user decides |
| Database migration fails | Migration command returns error or schema mismatch detected | Halt deployment, present migration rollback options (down migration vs backup restore) | Immediately — this is an incident |
| Rollback itself fails | Rollback command returns error | This is a SEV-1 incident. Capture all state and escalate with full context | Immediately — all-hands incident |
- **No previous deployment exists:** Skip rollback verification in Phase 1. Use direct deployment strategy regardless of environment. Document that this is the first deployment.
- **Environment not recognized:** If the target environment is not `staging` or `production`, treat it as a custom environment. Ask the user for the deployment mechanism and risk level.
- **No test suite:** Warn that the test suite check is skipped. Require explicit user confirmation to proceed without tests.
- **Database migration with no down migration:** Warn that rollback will not revert the database. Require explicit user confirmation. Recommend expand/contract pattern for future migrations.
- **Feature flags not available:** Skip feature flag verification steps. Note in deployment summary that instant rollback via flags is not available.
- **Partial rollout interrupted:** If the user abandons a canary at 25%, document the current state (traffic split, running versions) so the next operator can resume or complete the rollback.
## Rationalization Resistance

### Core rules

1. **Deploy only after the pre-deploy checks pass**, because a failure caught before deployment costs nothing to fix, while one caught after it needs a rollback.
2. **Run health verification after every deployment**, because a successful deploy command doesn't prove the service works.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "It's just staging, skip checks" | Staging catches production issues. Run all checks. |
| "The deploy succeeded, we're done" | Health verification confirms the deploy actually works. |

### Red Flags

- "If you find yourself deploying without pre-deploy checks, stop." → Checks first.
- "If you find yourself skipping health verification, stop." → Verify after every deploy.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Steps 3.13, 3.16) |
| **Calls** | — |
| **Consumes** | Built artifacts, ops config from `ops-setup` |
| **Produces** | Deployment record, health check results |

## Session Artifacts

| Artifact | Created By | Location | Consumed By |
|----------|-----------|----------|-------------|
| Pre-deploy check report | Phase 1 | stdout | User decision in Phase 2 |
| Strategy selection + confirmation | Phase 2 | stdout | Phase 3 execution |
| Deployment log | Phase 3 | stdout + deployment system logs | Phase 4 verification, post-mortem |
| Health check report | Phase 4 | stdout | User decision in Phase 5 |
| Rollout metrics snapshot | Phase 5 | stdout | Rollback decision, deployment summary |
| Deployment summary | Completion | stdout | Team notification, audit log |
| Git release tag | Completion | git tags | Future rollback reference |

## References

- **[Deployment Strategies](references/deployment-strategies.md)** — Blue/green, canary, rolling update, and feature flag strategies with decision criteria
- **[Rollback](references/rollback.md)** — Application rollback, DB migration rollback, monitoring-triggered rollback, feature flag kill switches
