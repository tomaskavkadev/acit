# Deployment Strategies

Decision criteria and execution patterns for each deployment strategy.

<deployment_strategy type="comparison">

## Strategy Selection Matrix

| Strategy | Best For | Risk Level | Rollback Speed | Downtime | Infra Cost | Complexity |
|----------|----------|------------|----------------|----------|------------|------------|
| **Direct** | Staging, low-risk patches | Low | Minutes | Brief (restart) | None | Lowest |
| **Blue/Green** | Stateless services, zero-downtime requirement | Medium | Seconds | None | 2x during deploy | Medium |
| **Canary** | Production, high-traffic services | Low | Seconds | None | +1 instance | High |
| **Rolling Update** | Clustered services, container orchestration | Medium | Minutes | None | +25% surge | Medium |
| **Feature Flag** | Gradual feature exposure, A/B testing | Lowest | Instant | None | None | Medium |

### Decision Criteria

Choose your strategy based on these questions:

1. **Can you afford downtime?** No -> Blue/Green, Canary, or Rolling
2. **Do you have meaningful traffic for statistical analysis?** Yes -> Canary
3. **Is the change user-facing and you want gradual exposure?** Yes -> Feature Flag
4. **Are you running on Kubernetes/ECS with multiple replicas?** Yes -> Rolling Update
5. **Is this a staging/dev environment?** Yes -> Direct Deployment
6. **Do you need instant rollback without redeployment?** Yes -> Feature Flag + any strategy

</deployment_strategy>

---

## Direct Deployment

Replace the running application with the new version. Simple and fast, but causes brief downtime during the restart.

**When to use:**
- Staging or development environments
- Low-traffic services where brief downtime is acceptable
- Small patches with minimal risk

**Execution pattern:**
1. Stop the current application
2. Deploy the new version
3. Start the application
4. Run health checks

**Risks:** Downtime during restart. If the new version fails to start, the service is down until either a fix or rollback completes.

---

## Blue/Green

Run two identical environments (blue = current, green = new). Deploy to the inactive environment, verify it, then switch traffic.

**When to use:**
- Production services requiring zero downtime
- Stateless applications where two environments can run simultaneously
- When fast rollback (instant traffic switch) is critical

**Execution pattern:**
1. Deploy new version to the inactive environment (green)
2. Run full health checks and smoke tests against green
3. Switch the load balancer or DNS to point traffic to green
4. Monitor for issues
5. Decommission the old environment (blue) after confirmation period

**Configuration considerations:**
- Database schema must be compatible with both versions during the switch window
- Session state must be externalized (not stored in-process) for seamless user experience
- DNS-based switching has propagation delay; load-balancer switching is instant

**Risks:** Resource cost of running two environments. Database migrations that break backward compatibility make this strategy unsafe without additional coordination.

---

## Canary

Route a small percentage of traffic to the new version, then gradually increase if metrics stay healthy.

**When to use:**
- Production deployments with meaningful traffic volume
- Changes where real-world behavior is hard to predict from tests alone
- Services with good observability (metrics, logs, error tracking)

**Execution pattern:**
1. Deploy the new version alongside the current version
2. Route 5-10% of traffic to the canary
3. Monitor error rates, latency, and business metrics for 5-10 minutes
4. If healthy: increase to 25%, then 50%, then 100%
5. If unhealthy: route all traffic back to the stable version

**Traffic progression (recommended):**

| Step | Traffic % | Observation Period | Proceed If |
|------|-----------|-------------------|------------|
| 1 | 5-10% | 5-10 min | Error rate within 1.5x baseline |
| 2 | 25% | 5-10 min | Latency p99 within 2x baseline |
| 3 | 50% | 10-15 min | All metrics stable |
| 4 | 100% | 5 min | Final confirmation |

**Risks:** Requires traffic splitting capability (load balancer, service mesh, or application-level routing). Not suitable for services with very low traffic where statistical significance is hard to achieve.

---

## Rolling Update

Replace instances one at a time (or in small batches), keeping the service available throughout.

**When to use:**
- Container-orchestrated environments (Kubernetes, ECS, Nomad)
- Services running multiple replicas
- When infrastructure handles rolling updates natively

**Execution pattern:**
1. Update the deployment specification with the new version
2. Orchestrator replaces instances according to `maxUnavailable` and `maxSurge` settings
3. Each new instance must pass health checks before the next is replaced
4. Rollback is triggered if any instance fails health checks repeatedly

**Configuration parameters:**

| Parameter | Description | Recommended Default |
|-----------|-------------|-------------------|
| `maxUnavailable` | Max instances that can be down simultaneously | 25% or 1 |
| `maxSurge` | Max extra instances during update | 25% or 1 |
| `minReadySeconds` | Time an instance must be healthy before proceeding | 30-60s |
| `progressDeadlineSeconds` | Max time for update to complete | 600s |

**Risks:** Both old and new versions serve traffic simultaneously during the rollout. API and database schema changes must be backward compatible.

---

<deployment_strategy type="feature_flags">

## Feature Flags

Deploy the code to all instances but gate the new behavior behind a feature flag. Enable the flag gradually.

**When to use:**
- Releasing new user-facing features incrementally
- A/B testing and experimentation
- Decoupling deployment from release (deploy anytime, release when ready)
- Changes that need instant rollback without redeployment

**Execution pattern:**
1. Deploy code with the feature behind a flag (default: off)
2. Enable for internal users or a test group
3. Gradually increase the percentage of users who see the feature
4. Monitor feature-specific metrics
5. Enable for all users or kill the flag if problems arise

**Flag lifecycle:**

| Stage | Audience | Duration | Purpose |
|-------|----------|----------|---------|
| Deploy | Nobody (flag off) | Immediate | Ship code safely |
| Internal | Team/dogfooding | 1-3 days | Catch obvious issues |
| Beta | 5-10% of users | 3-7 days | Validate at small scale |
| GA | 100% of users | Permanent | Full release |
| Cleanup | Remove flag from code | Next sprint | Reduce technical debt |

**Risks:** Feature flags accumulate as technical debt if not cleaned up. Complex flag interactions can cause unexpected behavior. Flag evaluation adds a small latency overhead.

### Feature Flag Platforms

| Platform | Type | Best For | Pricing |
|----------|------|----------|---------|
| **LaunchDarkly** | SaaS | Enterprise, complex targeting, analytics | $10/seat/mo+ |
| **Unleash** | Self-hosted / SaaS | Open source, privacy-sensitive deployments | Free (OSS), $80/mo+ (hosted) |
| **Flagsmith** | Self-hosted / SaaS | Open source, remote config + flags | Free (OSS), $45/mo+ (hosted) |
| **PostHog** | SaaS | Feature flags + product analytics combined | Free tier, usage-based |
| **Custom** | Self-built | Simple on/off flags, env-var based | Free (dev time cost) |

### Custom Feature Flag Pattern (Minimal)
```javascript
// Simple env-var based feature flag (no external dependency)
const flags = {
  NEW_CHECKOUT: process.env.FF_NEW_CHECKOUT === 'true',
  DARK_MODE: process.env.FF_DARK_MODE === 'true',
};

function isEnabled(flagName, userId = null) {
  return flags[flagName] ?? false;
}
```

</deployment_strategy>

---

## Combining Strategies

Strategies are not mutually exclusive. Common combinations:

- **Canary + Feature Flag**: Deploy via canary for infrastructure safety, gate the feature behind a flag for user-facing control
- **Blue/Green + Rolling**: Blue/green at the cluster level, rolling updates within each environment
- **Feature Flag + Direct Deploy**: Use direct deployment (fast) because the feature flag provides instant rollback capability

Choose based on what you need the most control over: infrastructure risk (canary, blue/green) vs. feature risk (flags) vs. operational simplicity (direct, rolling).

---

## Zero-Downtime Database Migrations

Database schema changes are the most dangerous part of deployments. Use the expand/contract pattern to avoid downtime.

### Expand/Contract Pattern

**Phase 1 — Expand (backward-compatible change):**
1. Add new column/table (nullable or with default)
2. Deploy application that writes to both old and new locations
3. Backfill existing data to new location
4. Verify data consistency

**Phase 2 — Contract (remove old structure):**
1. Deploy application that reads only from new location
2. Verify no code references old location
3. Drop old column/table in a subsequent migration
4. Each phase is a separate deployment

### Migration Safety Rules

| Rule | Reason |
|------|--------|
| Never drop a column in the same deploy that stops using it | Old version may still be serving traffic |
| Always add columns as nullable or with defaults | Old version does not know about the new column |
| Never rename a column directly | Use expand/contract instead |
| Test down migrations before deploying | Rollback must be possible |
| Back up before destructive migrations | Last resort recovery |

---

## Deployment Verification Patterns

### Smoke Tests
Quick tests that verify the most critical paths work after deployment:
- Landing page loads (HTTP 200)
- Authentication flow works
- Primary API endpoint returns valid response
- Database connectivity confirmed

### Health Check Verification
```bash
# Basic endpoint check
curl -sf https://app.example.com/health | jq .status

# Deep health check (includes dependencies)
curl -sf https://app.example.com/health/deep | jq '.checks | to_entries[] | {(.key): .value.status}'
```

### Synthetic Monitoring
Automated browser tests that run critical user journeys post-deploy:
- **Datadog Synthetics** — Browser tests, API tests, multi-step workflows
- **Checkly** — Playwright-based checks, monitoring as code
- **BetterStack** — Simple uptime + keyword monitoring

### Verification Checklist (Post-Deploy)

| Check | Method | Pass Criteria |
|-------|--------|--------------|
| Health endpoint | HTTP GET /health | 200 + all deps healthy |
| Error rate | APM / log monitoring | Within 1.5x baseline |
| Latency p99 | APM | Within 2x baseline |
| Active users | Analytics | No unexpected drop |
| Smoke tests | Automated suite | All pass |
| Log errors | Log aggregation | No new error patterns |
