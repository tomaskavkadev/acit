# Checkpoint Report Format

## Report Structure

Every checkpoint report follows this exact structure. Sections must not be reordered or omitted -- use "N/A" for sections with no content.

<output_format>

```
## Checkpoint Report: <outcome-name or "All Active Outcomes">
Generated: <ISO-8601 timestamp>

### 1. Progress Summary
<2-4 sentence executive summary: what moved, what didn't, overall trajectory>

### 2. Metrics vs Targets

| Criterion | Target | Current | Status | Trend | Evidence |
|-----------|--------|---------|--------|-------|----------|
| <name>    | <val>  | <val>   | GREEN/YELLOW/RED | UP/FLAT/DOWN | <source> |

### 3. Domain Status

| Domain | Status | Completed | Remaining | Blockers |
|--------|--------|-----------|-----------|----------|
| <name> | ON-TRACK/AT-RISK/BLOCKED | <count or summary> | <count or summary> | <list or "None"> |

### 4. Risks

| Risk | Likelihood | Impact | Mitigation | Owner |
|------|-----------|--------|------------|-------|
| <description> | HIGH/MEDIUM/LOW | HIGH/MEDIUM/LOW | <action> | <who> |

### 5. Escalation Requests

Items requiring AC decision or intervention:
- [ ] <request 1: what is needed, why, by when>
- [ ] <request 2>

### 6. Acceptance Criteria Status

| # | Criterion | Status | Notes |
|---|-----------|--------|-------|
| 1 | <criterion text> | PASS/FAIL/IN-PROGRESS/BLOCKED/UNKNOWN | <evidence or blocker> |
| 2 | ... | ... | ... |

### 7. Decisions Since Last Checkpoint
- <decision 1: what was decided, by whom, rationale>
- <decision 2>

### 8. Next Actions
- <action 1: what, who, by when>
- <action 2>
```

</output_format>

## Status Color Rules

### Criterion Status
| Status | Meaning | Rule |
|--------|---------|------|
| **GREEN** | On track | Current value meets or exceeds target |
| **YELLOW** | At risk | Current value is within 20% of target but not yet met, or trend is DOWN |
| **RED** | Off track | Current value is more than 20% below target, or criterion is BLOCKED |

### Domain Status
| Status | Meaning |
|--------|---------|
| **ON-TRACK** | All tasks progressing, no blockers |
| **AT-RISK** | Minor blockers or slipping timeline |
| **BLOCKED** | Cannot progress without external intervention |

### Trend Indicators
| Trend | Meaning |
|-------|---------|
| **UP** | Metric improving since last measurement |
| **FLAT** | No significant change |
| **DOWN** | Metric degrading since last measurement |

### Threshold Definitions

<gate_criteria type="status-thresholds">

| Status | Quantitative Rule | Qualitative Rule |
|--------|------------------|-----------------|
| **GREEN** | Current ≥ target, or current ≥ 80% of target with UP trend | All evidence confirms on track; no blockers |
| **YELLOW** | Current is 60-80% of target, OR any DOWN trend from prior checkpoint | Minor concerns; needs monitoring but not blocking |
| **RED** | Current < 60% of target, OR criterion is BLOCKED, OR was GREEN and now DOWN | Significant concern; requires intervention or scope change |

</gate_criteria>

## Evidence Requirements

Every metric value in the report must include an evidence citation:
- **Test results**: file path and pass/fail counts
- **Code metrics**: tool output or file path
- **Manual assessment**: assessor name and rationale
- **Unknown**: mark as UNKNOWN with explanation of why measurement failed

Never report a metric without evidence. If evidence cannot be obtained after 3 attempts, mark the criterion as UNKNOWN and add an escalation request.

## Report Length Guidelines

- Progress Summary: 2-4 sentences
- Metrics table: one row per acceptance criterion
- Domain Status: one row per active domain
- Risks: only active risks, not a historical log
- Escalation Requests: only items needing AC action now
- Next Actions: max 10 items, prioritized

---

## Worked Example

A filled-out checkpoint report for a project with 2 outcomes, showing metrics status, risks, escalation, and trend indicators.

```
## Checkpoint Report: Developer Onboarding Platform
Generated: 2026-04-10T09:15:00Z

### 1. Progress Summary

The developer onboarding platform is in Stage 3 (Build) with 2 of 3 features complete. The Interactive Sandbox feature shipped on schedule with all acceptance criteria met. The Guided Learning Paths feature is in review. The API Reference Generator feature is blocked on a third-party dependency (OpenAPI parser library v4 has a breaking bug with nested $ref schemas). Overall trajectory is AT-RISK due to the blocker — if unresolved within 3 days, the launch deadline of 2026-05-15 is at risk.

### 2. Metrics vs Targets

| Criterion | Target | Current | Status | Trend | Evidence |
|-----------|--------|---------|--------|-------|----------|
| Time-to-first-API-call | <10 min | 8 min (staging, n=12 test users) | GREEN | DOWN (was 12 min last checkpoint) | Staging analytics: .acit/outcomes/20260301-dev-onboarding/bi-instrumentation-results.md |
| Onboarding completion rate | 75% | 62% (staging, n=12 test users) | YELLOW | UP (was 48% last checkpoint) | Staging analytics: same source. Gap driven by users dropping off at step 3 (API key generation) — UX fix queued |
| Support tickets for "getting started" | <30/month | 45/month (production baseline) | YELLOW | FLAT | Zendesk export: .acit/outcomes/20260301-dev-onboarding/support-ticket-baseline.csv |
| Documentation NPS | 50+ | 38 (survey, n=24) | YELLOW | UP (was 22 at baseline) | Survey results: .acit/outcomes/20260301-dev-onboarding/nps-survey-round2.md |

### 3. Domain Status

| Domain | Status | Completed | Remaining | Blockers |
|--------|--------|-----------|-----------|----------|
| dev | AT-RISK | Interactive Sandbox (implemented, reviewed, tested), Guided Learning Paths (implemented, in review) | API Reference Generator (blocked), staging deploy, production deploy | OpenAPI parser v4 bug with nested $ref — upstream issue #4821 |
| design | ON-TRACK | All 3 features: wireframes and design tokens complete | None | None |
| content | ON-TRACK | Sandbox copy, learning path copy complete | API reference generator copy (draft ready, waiting for feature unblock) | None |
| ops | ON-TRACK | CI/CD configured, staging environment ready | Production deploy | None — ready to deploy when build completes |
| qa | ON-TRACK | Sandbox tested (pass), Learning Paths testing in progress | API Reference Generator testing, integration testing | Waiting on dev to unblock Feature 3 |

### 4. Risks

| Risk | Likelihood | Impact | Mitigation | Owner |
|------|-----------|--------|------------|-------|
| OpenAPI parser v4 bug blocks Feature 3 beyond 3 days, pushing past launch deadline | MEDIUM | HIGH | Fallback: use parser v3 with manual handling for nested $ref (adds 2 days of work but unblocks). Upstream fix PR submitted, awaiting merge. | AC (decision needed on fallback) |
| Onboarding completion rate stalls below 75% target even after UX fix | LOW | MEDIUM | A/B test the API key generation step with simplified flow vs. current flow. If neither hits 75%, consider reducing target to 65% with justification. | AC |

### 5. Escalation Requests

Items requiring AC decision or intervention:
- [ ] **OpenAPI parser decision (by 2026-04-12):** The v4 parser has a confirmed bug with nested $ref schemas (upstream issue #4821). Options: (a) Wait for upstream fix — risk: unknown timeline, could be days or weeks; (b) Downgrade to v3 and add manual $ref resolution — adds 2 days but unblocks immediately; (c) Scope out nested $ref support from v1 and add in iteration. Recommendation: Option (b) — downgrade to v3. Lowest risk to the timeline.

### 6. Acceptance Criteria Status

| # | Criterion | Status | Notes |
|---|-----------|--------|-------|
| 1 | Developer completes first API call in under 10 minutes | PASS | Staging testing with 12 users: median 8 min, p95 14 min. Median meets target. |
| 2 | 75% of developers complete full onboarding flow | IN-PROGRESS | Currently 62% on staging. UX fix for step 3 (API key generation) queued — expected to close gap. |
| 3 | Interactive sandbox executes code samples in <3 seconds | PASS | Load testing: p50 = 1.2s, p95 = 2.4s, p99 = 2.8s. All under target. Evidence: qa-test/sandbox-perf.md |
| 4 | API reference auto-generates from OpenAPI spec | BLOCKED | Feature 3 blocked on OpenAPI parser bug. Cannot verify until unblocked. |
| 5 | Guided learning paths track per-step completion | PASS | Instrumentation verified on staging. Events firing for all 8 learning path steps. Evidence: bi-instrumentation-results.md |
| 6 | Documentation NPS reaches 50+ | IN-PROGRESS | Currently 38 (up from 22 baseline). Product not yet launched — expecting NPS lift from guided paths and sandbox features post-launch. |

### 7. Decisions Since Last Checkpoint
- D8: Added "simplified API key generation" UX variant for A/B testing — rationale: onboarding completion rate stalled at step 3, need to test whether simplification improves conversion (2026-04-08)
- D9: Approved mk-content copy for Guided Learning Paths — 8 lesson scripts, intro text, and completion messaging (2026-04-06)
- D10: Chose Vitest over Jest for sandbox execution tests — faster execution in monorepo, consistent with existing test setup (2026-04-05)

### 8. Next Actions
- AC decides on OpenAPI parser fallback strategy (by 2026-04-12)
- Complete de-review for Guided Learning Paths feature (by 2026-04-11)
- Implement UX fix for API key generation step (by 2026-04-13)
- Unblock and implement API Reference Generator feature (by 2026-04-16, dependent on parser decision)
- Run qa-test for Guided Learning Paths (by 2026-04-12)
- Run integration test across all 3 features on staging (by 2026-04-18)
- Prepare staging deploy with all 3 features (by 2026-04-19)
```
