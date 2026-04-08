# Release Readiness Checklist

This checklist defines what downstream teams need from a product spec so they can prepare in parallel with development. When these inputs arrive late, teams scramble at release time --- leading to untested paths, missing analytics, and support teams blindsided by user questions. The spec should provide these inputs early so every team can work in parallel.

<edge_cases>

### Release Readiness Edge Cases

| Scenario | How to Handle |
|----------|---------------|
| **Feature has no user-facing UI** | Skip cross-browser/device testing in QA; focus on API contract testing and integration tests. Support section focuses on internal documentation only. |
| **Feature is behind a feature flag indefinitely** | Still complete the full checklist --- feature flags are a deployment mechanism, not a substitute for readiness. Document flag-off behavior. |
| **No BI instrumentation needed** | Explicitly state "No analytics events required" in the BI section rather than leaving it blank. Document the reasoning. |
| **Rollback is not possible** | Document why (e.g., irreversible data migration). Define a forward-fix plan instead. Flag as a High risk in the risk register. |
| **External dependency blocks go-live** | Add the dependency to go-live criteria with an owner and expected date. Define a fallback if the dependency slips. |
| **Multiple teams must deploy in coordination** | Define a deployment sequence table with ordering, verification steps between each deployment, and a coordinated rollback plan. |

</edge_cases>

---

<release_section name="qa">

## What QA Needs

QA cannot write test plans without knowing what to test, where to test it, and what data to use. These inputs should be specific enough that a QA engineer can begin planning before development is complete.

### Test Scope

Define what QA must cover for this feature:

- [ ] **Functional test areas** — which user workflows to test, mapped to FRs
- [ ] **Regression scope** — existing features that could be affected by this change
- [ ] **Edge cases** — specific scenarios from the spec's Edge Cases section
- [ ] **Cross-browser/device requirements** — which platforms must be tested (if applicable)
- [ ] **Accessibility testing scope** — WCAG level, assistive technology coverage (if applicable)

### Environments

- [ ] **Test environment** — where QA runs tests (staging, preview, local)
- [ ] **Environment dependencies** — external services, APIs, or infrastructure QA needs access to
- [ ] **Feature flags** — flag names and how to toggle them in test environments
- [ ] **Configuration** — any environment-specific settings QA needs to know

### Data Requirements

- [ ] **Test data** — what data must exist for tests to run (users, records, states)
- [ ] **Data generation** — how to create or seed test data (scripts, fixtures, manual steps)
- [ ] **Data cleanup** — how to reset state between test runs
- [ ] **PII considerations** — whether test data can contain real user data or must be synthetic

### Acceptance Test Mapping

Map each Must Have acceptance criterion to a testable scenario:

| AC Criterion | Test Type | Preconditions | Expected Result |
|-------------|-----------|---------------|-----------------|
| <criterion from spec> | Unit / Integration / E2E / Manual | <setup needed> | <pass condition> |

</release_section>

---

<release_section name="bi">

## What BI Needs

BI cannot instrument analytics without knowing what events to track and what questions the data should answer. Vague instrumentation requirements lead to either over-tracking (noise) or under-tracking (blind spots). Be specific about what to measure and why.

### Events to Track

Define each event the feature should emit:

| Event Name | Trigger | Properties | Purpose |
|-----------|---------|------------|---------|
| `<event_name>` | <when it fires> | <key-value pairs> | <what question it answers> |

Guidelines for event design:
- Use consistent naming convention (e.g., `feature.action.result`)
- Include enough properties to segment by user type, feature variant, and context
- Include a timestamp and session identifier
- Distinguish between user-initiated and system-initiated events

### KPIs to Measure

| KPI | Definition | Target | Measurement Method |
|-----|-----------|--------|-------------------|
| <metric name> | <how it's calculated> | <target value or direction> | <where the data comes from> |

KPIs should answer: "How will we know this feature is successful?" Connect each KPI to the success metrics defined in the spec's scope section.

### Metric Type Reference

Select KPIs from these categories based on the feature's purpose:

| Category | Metrics | When to Use |
|----------|---------|-------------|
| **Engagement** | DAU, MAU, DAU/MAU ratio, session length, feature adoption rate, stickiness | Feature aims to increase user activity or habit formation |
| **Revenue** | ARPU, LTV, CAC, LTV:CAC ratio, MRR, ARR, expansion revenue, conversion rate | Feature has revenue impact or monetization component |
| **Retention** | Churn rate, retention curve (D1/D7/D30), cohort retention, reactivation rate | Feature aims to keep users or reduce churn |
| **Satisfaction** | NPS, CSAT, CES (Customer Effort Score), SUS (System Usability Scale) | Feature changes UX or user workflows |
| **Efficiency** | Task completion rate, time-to-complete, error rate, support ticket volume | Feature reduces friction or automates a process |
| **Growth** | Activation rate, referral rate, viral coefficient, time-to-value, signup-to-activation | Feature targets new user acquisition or activation |

Choose 3-5 KPIs maximum. Include at least one leading indicator (predicts future success) and one lagging indicator (confirms past success).

### Instrumentation Requirements

- [ ] **SDK or library** — which analytics SDK to use (or existing instrumentation layer)
- [ ] **Event validation** — how to verify events are firing correctly in staging
- [ ] **Dashboard requirements** — what dashboards or reports need to be created
- [ ] **Alerting** — thresholds that should trigger alerts (e.g., conversion drop > 10%)
- [ ] **Data pipeline** — any ETL or warehouse changes needed to process new events

</release_section>

---

<release_section name="ops">

## What Ops Needs

Ops cannot plan deployment without knowing what changes, what to monitor, and how to revert. These inputs prevent "deploy and pray" releases.

### Deployment Requirements

- [ ] **Deployment type** — standard deploy, blue-green, canary, feature flag rollout
- [ ] **Infrastructure changes** — new services, databases, queues, or storage
- [ ] **Configuration changes** — environment variables, secrets, feature flags to set
- [ ] **Database migrations** — schema changes, data backfills, backward compatibility
- [ ] **Dependency updates** — new external services or API version changes
- [ ] **Deployment order** — if multiple services change, what order they must deploy in

### Monitoring

- [ ] **Health checks** — new endpoints or checks to add
- [ ] **Key metrics** — what to watch post-deploy (error rate, latency, throughput)
- [ ] **Alerting thresholds** — when to page on-call vs when to create a ticket
- [ ] **Log patterns** — new log entries to expect, error patterns to watch for
- [ ] **SLO impact** — whether this feature affects existing SLOs or introduces new ones

### Rollback Plan

- [ ] **Rollback trigger** — what conditions mean "this deploy failed" (e.g., error rate > 5%)
- [ ] **Rollback method** — feature flag off, redeploy previous version, database rollback
- [ ] **Rollback time** — expected time to fully revert
- [ ] **Data considerations** — what happens to data created during the failed deploy
- [ ] **Communication** — who to notify if rollback is triggered

</release_section>

---

<release_section name="support">

## What Support Needs

Support teams interact with users. If they don't know about a feature, they can't help users — and they'll file internal bugs for expected behavior. These inputs prevent support confusion and reduce escalations.

### Documentation

- [ ] **User-facing documentation** — help articles, FAQs, or in-app guidance to create or update
- [ ] **Internal documentation** — runbooks, troubleshooting guides for support staff
- [ ] **API documentation** — new or changed endpoints to document (if applicable)
- [ ] **Changelog entry** — what to include in release notes

### Training

- [ ] **Feature walkthrough** — demo or recording showing the feature in action
- [ ] **Common scenarios** — typical user questions and how to answer them
- [ ] **Escalation path** — when to escalate to engineering vs handle in support
- [ ] **Known limitations** — what the feature intentionally does not do (from Won't Do scope)

### Known Issues

- [ ] **Expected edge cases** — scenarios where the feature behaves unexpectedly but by design
- [ ] **Workarounds** — temporary solutions for known limitations
- [ ] **Timeline for fixes** — when known issues will be addressed (if applicable)

</release_section>

---

<release_section name="go_live">

## Go-Live Criteria

Go-live criteria define the minimum bar for turning the feature on for all users. Every criterion must be verifiable — no "feels ready" criteria. The feature does not launch until every item is checked.

### Pre-Launch Checklist

#### Product Readiness

- [ ] All Must Have acceptance criteria pass
- [ ] All edge cases from spec reviewed and tested
- [ ] Feature works correctly with feature flag on AND off
- [ ] No open P0/P1 bugs against this feature

#### Quality Readiness

- [ ] QA sign-off on test scope coverage
- [ ] Performance benchmarks met (per NFRs)
- [ ] Security review complete (if applicable)
- [ ] Accessibility testing complete (if applicable)
- [ ] Load testing complete for features with scale requirements

#### Data Readiness

- [ ] BI confirms events are firing correctly in staging
- [ ] Baseline metrics captured before launch (for before/after comparison)
- [ ] Dashboards created and verified with staging data

#### Infrastructure Readiness

- [ ] Ops confirms monitoring and alerting are in place
- [ ] Rollback plan tested in staging
- [ ] Database migrations tested (if applicable)
- [ ] Infrastructure scaled for expected load

#### People Readiness

- [ ] Support documentation published
- [ ] Support team briefed on the feature
- [ ] Stakeholders notified of launch timeline
- [ ] Legal/compliance review complete (if applicable)
- [ ] Communication plan ready (changelog, blog post, email, in-app notification)

### Launch Sequence

Define the rollout plan:

| Step | Action | Owner | Verification |
|------|--------|-------|-------------|
| 1 | Deploy to staging | Ops | All health checks pass |
| 2 | QA smoke test | QA | Critical paths work |
| 3 | Enable for internal users | Ops | 24h soak, check metrics |
| 4 | Enable for beta users (N%) | Ops | Monitor KPIs for 48h |
| 5 | Full rollout (100%) | Ops + Product | KPIs on target |

### Post-Launch Monitoring

- **Duration:** <how long to actively monitor after full rollout — typically 1-2 weeks>
- **Key metrics to watch:** <from BI KPIs section>
- **Escalation triggers:** <what metric movements require immediate action>
- **Success declaration:** <when do we consider the launch "done" --- typically when KPIs stabilize at target>

### Launch Abort Criteria

Define conditions under which a launch should be halted or rolled back immediately:

| Trigger | Threshold | Action | Owner |
|---------|-----------|--------|-------|
| Error rate spike | >5% of requests return errors (baseline: <1%) | Disable feature flag, investigate | On-call engineer |
| Performance degradation | p95 latency >2x baseline | Disable feature flag, investigate | On-call engineer |
| Critical user-facing bug | Any P0 bug reported by 3+ users | Disable feature flag, hotfix | Product + Engineering |
| Data integrity issue | Any data loss or corruption detected | Immediate rollback, audit | Engineering + Data |
| Revenue impact | Conversion rate drops >10% vs baseline | Disable for new users, investigate | Product + BI |

</release_section>

---

## How to Use This Checklist

### During spec writing (Phase 6)

Fill in each section based on the requirements and acceptance criteria from earlier phases. Not every subsection applies to every feature — omit what's irrelevant, but consciously decide rather than accidentally skip.

### During development

Share the relevant sections with each team as soon as the spec is approved:
- QA section goes to QA lead
- BI section goes to data/analytics team
- Ops section goes to infrastructure/DevOps team
- Support section goes to support lead

### Before launch

Walk through the Go-Live Criteria checklist. Every unchecked item is a launch blocker or a conscious risk acceptance (document which).
