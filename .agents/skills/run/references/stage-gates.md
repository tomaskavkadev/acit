# Stage Gates

Detailed gate criteria for each stage of the `run` orchestrator. Every gate requires explicit AC approval before the next stage begins.

---

## Gate 1: Go/No-Go (End of Stage 1 — Validate)

### Purpose

Decide whether to invest resources in building this idea.

### What to Present

| Section | Content | Source |
|---------|---------|--------|
| **Outcome** | One-sentence outcome statement, primary metric, target, deadline | `outcome` output |
| **Market** | TAM/SAM/SOM, ICP, competitive landscape, go/no-go recommendation | `bp-validate` output (if run) |
| **KPIs** | 3-5 KPIs with baselines, targets, and tracking plan | `bp-metrics` output |
| **Economics** | Unit economics: CAC, LTV, margins, break-even timeline | `fn-model` output (if run) |
| **Pipeline** | Execution plan summary: stages, estimated timeline, critical path | `pipeline` output |
| **Risks** | Top 3-5 risks from outcome definition | `outcome` risk assessment |

### Presentation Template

```
GATE 1: Go/No-Go

Outcome: <one-sentence statement>
Target: <primary metric> from <baseline> to <target> by <deadline>

Market Validation:
- TAM: <value> | SAM: <value> | SOM: <value>
- ICP: <description>
- Competitors: <count> direct, key differentiator: <what>
- Verdict: <go/caution/no-go>

KPIs:
1. <KPI name>: <baseline> -> <target>
2. <KPI name>: <baseline> -> <target>
3. <KPI name>: <baseline> -> <target>

Economics (if modeled):
- CAC: <value> | LTV: <value> | LTV:CAC: <ratio>
- Break-even: <timeline>
- Runway: <months at current burn>

Execution Plan:
- Stages: <count> | Skills: <count> | Estimated timeline: <weeks>
- Critical path: <summary>

Top Risks:
1. <risk> — mitigation: <action>
2. <risk> — mitigation: <action>
3. <risk> — mitigation: <action>

Decision:
- Go — Proceed to Stage 2: Architect
- Pivot — Invoke /acit:bp-pivot to reassess direction
- Stop — Pause the project (can resume later)
```

### Decision Options

| Decision | What happens |
|----------|-------------|
| **Go** | Record approval, advance to Stage 2 |
| **Pivot** | Invoke `bp-pivot`, which may redefine the outcome and loop back through validation |
| **Stop** | Set status to `paused`, preserve state. The AC can resume later with `/acit:run` |
| **Revise** | Return to a specific validation skill to redo or refine (e.g., "redo the market validation with a different ICP") |

### Red Flags to Highlight

Surface these prominently if they exist:
- `bp-validate` returned a no-go recommendation
- LTV:CAC ratio is below 3:1
- No clear ICP identified
- More than 5 direct competitors with similar positioning
- Break-even timeline exceeds runway

---

## Gate 2: Architecture Review (End of Stage 2 — Architect)

### Purpose

Confirm the technical and operational foundation before building.

### What to Present

| Section | Content | Source |
|---------|---------|--------|
| **Initiative** | Problem framing, success criteria | `pm-discovery` output (if run) |
| **Research** | User insights, validated assumptions | `ur-research` output (if run) |
| **Architecture** | Tech stack, system design, ADRs | `de-architecture` output |
| **First Feature** | Requirements for the initial feature | `de-brainstorm` output |
| **Compliance** | Legal/regulatory gaps and mitigations | `lc-check` output |
| **Infrastructure** | CI/CD, monitoring, deployment setup | `ops-setup` output |

### Presentation Template

```
GATE 2: Architecture Review

Architecture:
- Tech stack: <languages, frameworks, databases>
- Key ADRs:
  1. <decision title> — <rationale summary>
  2. <decision title> — <rationale summary>
- System design: <1-2 sentence description>

First Feature: <feature name>
- Requirements captured: <count> FRs, <count> NFRs
- Estimated complexity: <low/medium/high>

Compliance:
- Gaps found: <count>
- Critical gaps: <list or "none">
- Mitigations: <summary>

Infrastructure:
- CI/CD: <configured/not configured>
- Monitoring: <configured/not configured>
- Deployment target: <platform>

Skipped (if any):
- <skill> — reason: <rationale>

Decision:
- Approve — Proceed to Stage 3: Build
- Revise — Return to <specific step> to address <issue>
- Stop — Pause the project
```

### Decision Options

| Decision | What happens |
|----------|-------------|
| **Approve** | Record approval, advance to Stage 3 |
| **Revise** | Return to the specific skill that needs rework. Common: "redo architecture with different tech stack" or "add more brainstorm requirements" |
| **Stop** | Set status to `paused`, preserve state |

### Red Flags to Highlight

- No ADRs produced (architecture decisions are undocumented)
- Critical compliance gaps without mitigations
- Infrastructure setup incomplete or missing CI/CD
- Tech stack mismatch with team capabilities or outcome requirements
- First feature requirements are vague or have unresolved open questions

---

## Gate 3: Launch Ready (End of Stage 3 — Build)

### Purpose

Confirm all features are implemented, tested, deployed, AND meet the quality bar required by the outcome's primary metric.

### What to Present

| Section | Content | Source |
|---------|---------|--------|
| **Features** | Status of every feature in the build | Orchestrator state features list |
| **Quality — Automated** | Lighthouse scores, broken links, build errors | `qa-test` automated output |
| **Quality — Experience** | User journey assessment, mobile testing, content quality, visual quality | Manual experience review on running site |
| **Quality — Code** | Code review results | `de-review` outputs |
| **Deployment** | Staging and production status | `ops-deploy` outputs |
| **Metric Readiness** | Can the primary metric be tracked? Are analytics working? | `bi-instrumentation` output, GA/analytics verification |
| **Coverage** | What was built vs. what was planned | Feature list vs. original pipeline |

### Presentation Template

```
GATE 3: Launch Ready

Features:
| Feature | Brainstorm | Spec | UX Design | Design System | Content/Copy | Implement | Review | QA | Status |
|---------|-----------|------|-----------|---------------|-------------|-----------|--------|----|--------|
| <name>  | done      | done | done      | done          | done        | done      | pass   | pass | ready |
| <name>  | done      | done | n/a (backend) | n/a       | n/a         | done      | pass   | pass | ready |
| <name>  | done      | done | done      | done          | done        | done      | fail   | —    | blocked |

Automated QA:
- Lighthouse: Performance <score>, Accessibility <score>, Best Practices <score>, SEO <score>
- Broken links: <count>
- Build errors: <count>

Experience Review (on running site):
- User journeys tested: <list of journeys walked through>
- Mobile viewport: <tested/not tested> — <findings>
- Content quality: <assessment — accurate, complete, on-brand?>
- Visual quality: <assessment — professional, consistent, differentiated from defaults?>
- Navigation: <can a user reach any page in ≤2 clicks?>
- Outcome metric assessment: "Will this experience achieve [primary metric target]?" — <yes/no + reasoning>

Code Quality:
- Code reviews: <X> passed, <Y> with warnings, <Z> blocked
- Open bugs: <count critical>, <count high>, <count medium>

Deployment:
- Staging: <deployed/not deployed> — <URL if available>
- Production: <deployed/not deployed> — <URL if available>
- Health checks: <passing/failing>

Metric Readiness:
- Primary metric tracking: <configured/not configured>
- Analytics verified on running site: <yes/no>

Scope Changes:
- Features added: <list or "none">
- Features deferred: <list or "none">
- Features dropped: <list or "none">

Completion Checklist (<project type>):
- Total items: <count>
- PASS: <count>
- FAIL: <count> — <list of failed items>
- N/A: <count>
- Critical failures: <count> — <list>

Decision:
- Approve — Proceed to Stage 4: Go to Market
- Fix — Return to build to address <specific issues>
- Ship partial — Proceed to GTM with <subset of features>, defer the rest
- Stop — Pause the project
```

**Completion Checklist:** Before presenting Gate 3, run the appropriate project-type checklist from [completion-checklists.md](completion-checklists.md) against the running site/app. The checklist verifies what automated QA and experience reviews cannot: content quality, professional polish, security basics, and platform-specific standards. Any critical FAIL item blocks Gate 3 approval.

### Decision Options

| Decision | What happens |
|----------|-------------|
| **Approve** | Record approval, advance to Stage 4 |
| **Fix** | Return to the specific feature or deployment step that needs work |
| **Ship partial** | Mark deferred features in state, proceed to GTM with what is ready |
| **Stop** | Set status to `paused`, preserve state |

### Red Flags to Highlight

- Any feature with a blocking code review finding
- QA recommends against release
- Critical or high-severity bugs still open
- Production deployment not attempted or health checks failing
- Features dropped without AC acknowledgment
- **Experience review not performed** — Gate 3 CANNOT pass without a manual walkthrough of primary user journeys on the running site
- **User-facing output using default/generic styling** — if `ux-design` and `ds-system` were both skipped for a user-facing product, this is a red flag. The output must look professional and differentiated, not like an uncustomized template.
- **Mobile viewport not tested** — for any user-facing output, mobile experience must be verified
- **Content quality not assessed** — automated QA (Lighthouse) does not evaluate whether content is accurate, complete, or on-brand. Manual review is required.
- **Primary metric cannot be tracked** — if analytics are not configured or verified on the running site, the outcome cannot be measured
- **Visual quality below professional standard** — Lighthouse 100 does not mean the site looks good. A site can score perfectly on automated metrics and still look like an uncustomized default theme.
- **Content written by developer, not copywriter** — if the feature has user-facing text and `mk-content` was skipped, the content quality is likely below professional standard. Developer-written copy lacks voice, persuasion, and audience awareness. This is a red flag for any outcome where the primary metric depends on user engagement, conversion, or retention.
- **Completion checklist not run** — Gate 3 CANNOT pass without running the project-type completion checklist from [completion-checklists.md](completion-checklists.md). The checklist catches issues that no individual skill checks for (favicon, 404 page, meta descriptions, mobile touch targets, etc.)
- **Completion checklist has critical FAIL items** — any FAIL on an item that affects the primary metric, user trust, basic functionality, or professional quality blocks Gate 3

---

## Gate 4: GTM Ready (End of Stage 4 — Go to Market)

### Purpose

Confirm marketing, sales, and growth infrastructure is in place before iterating.

### What to Present

| Section | Content | Source |
|---------|---------|--------|
| **Strategy** | Marketing and SEO strategy summaries | `mk-strategy`, `seo-strategy` outputs |
| **Content** | Content pieces created, distribution plan | `mk-content` output |
| **Funnels** | Sales funnel, outreach sequences | `sl-funnel`, `sl-outreach` outputs |
| **Brand** | Brand positioning, social content | `pb-strategy`, `pb-post` outputs |
| **Email** | Email sequences created | `mk-email` output |

### Presentation Template

```
GATE 4: GTM Ready

GTM Skills Executed:
| Skill | Status | Key Output |
|-------|--------|------------|
| mk-strategy | done | <channel plan summary> |
| seo-strategy | done | <keyword cluster count> |
| mk-content | done | <pieces created count> |
| mk-email | done | <sequences created count> |
| sl-funnel | done | <funnel stages summary> |
| sl-outreach | skipped | <reason> |
| pb-strategy | done | <positioning summary> |
| pb-post | done | <posts created count> |

Launch Readiness:
- Content ready to publish: <yes/no>
- Funnels configured: <yes/no>
- Email sequences loaded: <yes/no>
- SEO foundations in place: <yes/no>

Decision:
- Approve — Proceed to Stage 5: Iterate
- Revise — Run additional GTM skills or redo specific outputs
- Launch now — Skip remaining GTM prep and start iterating
```

### Decision Options

| Decision | What happens |
|----------|-------------|
| **Approve** | Record approval, advance to Stage 5 |
| **Revise** | Run additional GTM skills or redo specific ones |
| **Launch now** | Skip remaining GTM prep, mark skipped items, proceed to iteration |

### Red Flags to Highlight

- No marketing strategy defined
- No content created for any channel
- Sales funnel has no conversion targets
- Email sequences have no testing or review

---

## Gate 5: Stage 5 — No Gate

Stage 5 (Iterate) is a continuous loop with no formal gate. The orchestrator suggests periodic reviews but does not block progress.

The iteration loop ends when the AC invokes `retro`, which produces a retrospective and extracts playbooks. This is a natural endpoint, not a gate — the AC decides when the outcome is complete.

### Periodic Check-In Prompts

The orchestrator suggests (but does not require):
- "It has been <N> features since the last checkpoint. Run `/acit:checkpoint`?"
- "New feedback data is available. Run `/acit:cs-feedback`?"
- "Monthly financial review is due. Run `/acit:fn-track`?"
- "Metrics are trending <direction>. Consider `/acit:bp-pivot`?"

These are suggestions, not gates. The AC can ignore them.

---

## Cross-Gate Principles

1. **Evidence over opinions** — every gate presents artifacts and data, not subjective assessments
2. **Link to files** — reference specific file paths so the AC can drill into details
3. **Explicit decisions only** — never assume approval from silence
4. **Record everything** — every gate decision goes in the decisions log with rationale
5. **Revise, don't restart** — when changes are needed, return to the specific step, not the beginning of the stage
6. **Preserve optionality** — "Stop" always means "pause" (state preserved), never "delete"

---

## Worked Example

### Example A: Gate 1 Approved

A Stage 1 (Go/No-Go) gate presentation for a developer documentation platform, resulting in approval.

```
GATE 1: Go/No-Go

Outcome: Reduce developer time-to-first-API-call from 45 minutes to under 10 minutes by 2026-06-30
Target: time-to-first-API-call from 45min to <10min by 2026-06-30

Market Validation:
- TAM: $4.2B (developer tools market) | SAM: $380M (API documentation platforms) | SOM: $12M (SMB API-first companies, 800 targets)
- ICP: Engineering leads at API-first SaaS companies with 10-50 developers, currently using static docs (GitBook, ReadMe) and losing onboarding time
- Competitors: 6 direct (ReadMe, Stoplight, Redocly, Mintlify, Fern, GitBook), key differentiator: interactive sandbox with live API keys + guided onboarding flow
- Verdict: GO — underserved niche in guided interactive onboarding (competitors focus on reference docs, not learning paths)

KPIs:
1. Time-to-first-API-call: 45min -> <10min
2. Developer onboarding completion rate: 40% -> 75%
3. Support tickets for "getting started" issues: 120/month -> <30/month
4. Documentation NPS: 22 -> 50+

Economics:
- CAC: $180 | LTV: $2,400 (avg 24-month retention at $100/mo) | LTV:CAC: 13.3:1
- Break-even: Month 4 at 50 customers
- Runway: 18 months at current burn

Execution Plan:
- Stages: 5 | Skills: 22 | Estimated timeline: 8 weeks
- Critical path: outcome -> architecture -> interactive sandbox feature -> deploy -> GTM

Top Risks:
1. API sandbox security (arbitrary code execution) — mitigation: containerized execution environment with 30-second timeout
2. Integration complexity with diverse API specs (REST, GraphQL, gRPC) — mitigation: start with OpenAPI 3.x only, add others in iteration
3. Developer adoption requires content creation per API — mitigation: auto-generate base docs from OpenAPI spec, reduce manual effort to <30min per API

Artifacts:
- Outcome definition: .acit/outcomes/20260301-dev-onboarding-platform/outcome.md
- Validation report: .acit/outcomes/20260301-dev-onboarding-platform/bp-validate.md
- KPI framework: .acit/outcomes/20260301-dev-onboarding-platform/bp-metrics.md
- Pipeline: .acit/outcomes/20260301-dev-onboarding-platform/pipeline.md

Decision:
- Go — Proceed to Stage 2: Architect
- Pivot — Invoke /acit:bp-pivot to reassess direction
- Stop — Pause the project (can resume later)

Your decision?
```

**AC response:** "Go."

**Recorded in decisions log as:**

```markdown
### D5: Go/No-Go gate — GO
- **Date:** 2026-03-04
- **Decision:** Proceed to Stage 2
- **Alternatives considered:** Pivot to focus on API reference docs only (simpler, faster) — rejected: interactive onboarding is the differentiator; reference-only docs compete head-to-head with 6 established players
- **AI recommendation:** GO — validation metrics met threshold, LTV:CAC of 13.3:1 is strong, clear ICP gap in interactive onboarding
- **Reasoning:** Developer onboarding is the highest-pain activity for API-first companies. Competitors solve the reference doc problem but not the learning path problem. Willingness-to-pay confirmed at $100/mo.
- **Assumptions:** Developers will use guided paths over raw reference docs; API-first companies will pay for onboarding tooling separately from documentation
- **Expected impact:** Full pipeline execution toward launch
```

### Example B: Gate 1 Rejected

The same gate format but with data that triggers a "Stop" decision.

```
GATE 1: Go/No-Go

Outcome: Achieve 500 paying subscribers for a personal finance newsletter by 2026-09-30
Target: paying subscribers from 0 to 500 by 2026-09-30

Market Validation:
- TAM: $1.8B (financial newsletter market) | SAM: $45M (personal finance niche) | SOM: $200K (realistic capture at $8/mo pricing)
- ICP: Millennials aged 28-40 earning $60-120K seeking actionable budgeting and investing advice
- Competitors: 12 direct (Morning Brew's personal finance vertical, The Hustle, Finimize, NerdWallet newsletter, plus 8 Substack creators with 10K+ subscribers each)
- Verdict: NO-GO — market is saturated with well-funded competitors and established personal brands

RED FLAGS:
- bp-validate returned a NO-GO recommendation
- More than 5 direct competitors with similar positioning (12 identified)
- No clear differentiation — "actionable advice" is claimed by every competitor
- SOM of $200K does not justify the 6-month effort at solo AC capacity

KPIs:
1. Paying subscribers: 0 -> 500
2. Free-to-paid conversion: 0% -> 5%
3. Monthly churn: target <3%

Economics:
- CAC: $22 (estimated, paid social + content marketing) | LTV: $72 (avg 9-month retention at $8/mo) | LTV:CAC: 3.3:1

RED FLAG: LTV:CAC ratio of 3.3:1 is at the minimum viable threshold

- Break-even: Month 8 (after deadline)
- Runway: 12 months

RED FLAG: Break-even timeline of 8 months exceeds the 6-month outcome deadline

Execution Plan:
- Stages: 5 | Skills: 18 | Estimated timeline: 6 weeks build + ongoing content
- Critical path: outcome -> content strategy -> email platform setup -> launch sequence -> weekly publishing cadence

Top Risks:
1. Content differentiation in saturated market — mitigation: NONE IDENTIFIED (this is the core problem)
2. Subscriber acquisition cost may exceed model — mitigation: organic-only strategy, but growth will be slower
3. Solo AC cannot sustain weekly publishing cadence alongside product work — mitigation: batch content creation, but quality may suffer

Artifacts:
- Outcome definition: .acit/outcomes/20260301-finance-newsletter/outcome.md
- Validation report: .acit/outcomes/20260301-finance-newsletter/bp-validate.md
- KPI framework: .acit/outcomes/20260301-finance-newsletter/bp-metrics.md

Decision:
- Go — Proceed to Stage 2: Architect
- Pivot — Invoke /acit:bp-pivot to reassess direction
- Stop — Pause the project (can resume later)

Your decision?
```

**AC response:** "Stop. The market data is convincing — too saturated."

**Recorded in decisions log as:**

```markdown
### D2: Go/No-Go gate — STOP
- **Date:** 2026-03-04
- **Decision:** Halt the project
- **Alternatives considered:** (a) Pivot to a sub-niche (e.g., personal finance for freelancers) — considered but AC chose to stop entirely and revisit if a differentiation angle emerges; (b) Go with organic-only strategy — rejected: growth too slow without paid acquisition, and even organic content competes with 12 established players
- **AI recommendation:** NO-GO — saturated market, no clear differentiation, marginal economics
- **Reasoning:** Validation surfaced 12 direct competitors with established audiences. No differentiation thesis survived scrutiny. LTV:CAC at 3.3:1 is borderline, and break-even at month 8 exceeds the 6-month deadline.
- **Assumptions:** N/A — project halted
- **Expected impact:** N/A — state preserved for potential future revisit
```
