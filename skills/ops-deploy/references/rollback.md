# Rollback Procedures

Procedures for reverting a deployment when things go wrong. Speed matters — every minute of a broken deployment affects users.

<deployment_strategy type="rollback">

## Rollback Decision Criteria

Roll back when any of the following conditions are observed:

| Signal | Threshold | Action |
|--------|-----------|--------|
| Error rate spike | >2x baseline for 3+ minutes | Immediate rollback |
| Latency degradation | p99 >3x baseline for 5+ minutes | Immediate rollback |
| Health check failures | >50% of instances failing | Immediate rollback |
| Crash loops | Any instance restarting >3 times in 5 minutes | Immediate rollback |
| Data corruption | Any evidence of incorrect writes | Immediate rollback + incident |
| Business metric drop | Revenue/conversion >10% below baseline | Investigate, then rollback if confirmed |

When in doubt, roll back. A premature rollback costs minutes; a delayed rollback costs users.

---

## Application Rollback

### Direct / Rolling Deployments

Redeploy the previous known-good version.

**Steps:**
1. Identify the last stable version tag or commit hash
2. Trigger a deployment of that version using the same deployment mechanism
3. Verify health checks pass on the rolled-back version
4. Confirm error rates return to baseline

**Commands pattern:**
```bash
# Identify previous version
git log --oneline --tags -5

# Redeploy previous version (use your project's deploy command with the previous tag)
deploy --version <previous-tag> --environment <environment>
```

### Blue/Green Deployments

Switch traffic back to the previous environment.

**Steps:**
1. Point the load balancer or DNS back to the blue (previous) environment
2. Verify traffic is flowing to the correct environment
3. Keep the failed green environment running for investigation
4. Do not decommission green until the root cause is understood

This is the fastest rollback path — traffic switches in seconds with no redeployment needed.

### Canary Deployments

Route all traffic back to the stable version.

**Steps:**
1. Set canary traffic weight to 0%
2. Verify all traffic routes to the stable version
3. Scale down or remove the canary instances
4. Investigate the canary failure before retrying

---

## Database Migration Rollback

Database rollbacks are the most dangerous part of any deployment reversal because data changes may not be cleanly reversible.

### Reversible Migrations

Migrations that add columns, tables, or indexes can usually be reversed by running the corresponding "down" migration.

**Steps:**
1. Run the down migration: `<migration-tool> rollback` or `<migration-tool> down`
2. Verify the schema matches the previous version
3. Proceed with application rollback

### Irreversible Migrations

Migrations that drop columns, change data types, or transform data in place may not have a clean reverse path.

**Prevention strategies:**
- Use expand/contract pattern: add the new column first, migrate data, then remove the old column in a later deploy
- Keep dropped columns for one release cycle before actually removing them
- Back up affected tables before running destructive migrations

**If already applied:**
1. Restore from the pre-migration backup (if available and recent enough)
2. If no backup: write a forward migration that recreates the dropped structure
3. Accept partial data loss and document what was lost
4. Escalate to the team — this is an incident

### Migration Rollback Decision Tree

```
Migration failed or app rollback needed?
  |
  +-- Is the migration reversible?
  |     |
  |     +-- YES: Run down migration, then roll back the app
  |     +-- NO: Is there a pre-migration backup?
  |           |
  |           +-- YES: Restore backup, then roll back the app
  |           +-- NO: Can the app run against the new schema?
  |                 |
  |                 +-- YES: Roll back the app only, fix forward later
  |                 +-- NO: Incident — escalate immediately
```

---

## Monitoring-Triggered Rollback

Automated rollback based on monitoring alerts. Useful for canary and rolling deployments where the system can detect problems faster than a human can.

### Setting Up Auto-Rollback

Define metric thresholds that trigger automatic rollback when breached:

| Metric | Source | Threshold | Window |
|--------|--------|-----------|--------|
| HTTP 5xx rate | Load balancer / APM | >5% of requests | 2 min rolling |
| Container restarts | Orchestrator | >3 restarts per pod | 5 min |
| Response time p99 | APM | >3x baseline | 3 min rolling |
| Memory usage | Infrastructure | >90% and rising | 1 min |
| Custom health endpoint | Application | Non-200 response | 3 consecutive checks |

### Auto-Rollback Execution

When thresholds are breached:

1. **Alert** — Notify the team via configured channels (Slack, PagerDuty)
2. **Pause** — Halt any in-progress rollout (stop increasing canary traffic)
3. **Evaluate** — Check if the condition persists for the configured window
4. **Rollback** — If condition persists, execute the rollback procedure for the deployment strategy in use
5. **Confirm** — Verify metrics return to baseline after rollback
6. **Report** — Create an incident record with timeline, metrics, and root cause hypothesis

### False Positive Handling

Not every metric spike requires rollback. Before acting on automated triggers:

- Check if the spike correlates with the deployment timeline (started after deploy)
- Check for external factors (upstream service outage, traffic spike, scheduled job)
- If the spike predates the deployment, it is likely unrelated — investigate separately

---

## Feature Flag Kill Switches

The fastest rollback mechanism: disable the feature without redeploying.

### Immediate Kill Switch

Turn off the feature flag to instantly revert all users to the previous behavior.

**Steps:**
1. Set the feature flag to `off` (or 0% rollout)
2. Verify the feature is no longer active for any users
3. Monitor metrics to confirm the issue resolves

**Advantages:**
- No redeployment needed
- Takes effect within seconds (depending on flag evaluation caching)
- Surgical — only disables the specific feature, not the entire deployment

### Graduated Rollback

If the issue only affects some users, reduce the flag percentage rather than killing it entirely.

**Steps:**
1. Reduce the flag from current percentage to 0% in steps (e.g., 50% to 10% to 0%)
2. At each step, check if the problematic behavior decreases proportionally
3. This confirms the feature flag is the actual cause (not a coincidental issue)

### Flag Hygiene for Rollback Readiness

Feature flags only work as kill switches if they are properly implemented:

- The flag must gate all new behavior, not just part of it
- The "off" path must match the previous production behavior exactly
- Flag evaluation must not have side effects (e.g., creating database records before checking the flag)
- Test both the "on" and "off" paths before deploying

---

## Post-Rollback Checklist

After any rollback, complete these steps:

1. **Confirm stability** — All health checks pass, error rates at baseline, no degraded metrics
2. **Notify stakeholders** — Inform the team that a rollback occurred and the service is stable
3. **Preserve evidence** — Save logs, metrics screenshots, and deployment output from the failed deploy
4. **Document timeline** — When the deploy started, when the issue was detected, when rollback completed
5. **Root cause investigation** — Identify why the deployment failed before attempting to redeploy
6. **Update runbook** — If this failure mode was not previously documented, add it

</deployment_strategy>
