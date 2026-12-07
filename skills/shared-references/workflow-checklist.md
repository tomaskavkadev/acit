# Workflow Checklist — Canonical Step Reference

The single source of truth for every step in the AC workflow. Every step listed here is presented to the AC during orchestration, because the AC decides what to skip. No step is silently skipped. The AC can skip any step, but the skip must be an explicit decision — not a default.

## How to Use This Checklist

1. **Every step is presented** — The orchestrator presents each step as "Next: [Step]. Proceed or skip?"
2. **REQUIRED steps** — Cannot be skipped without HIGH risk acknowledgment
3. **RECOMMENDED steps** — Can be skipped, but the orchestrator presents the outcome-impact before accepting the skip
4. **Completed steps** — Marked `[x]` with date in `orchestrator-state.md`
5. **Skipped steps** — Marked `[x] skipped (reason)` in `orchestrator-state.md`
6. **No unmarked steps** — If a step is `[ ]`, it hasn't been reached yet. If it was reached but has no marker, the metronome catches it (Rule #6: Step Bypass).

---

## Preflight

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| P.1 | — | Environment check: verify core tools (git, node, npx, agent-browser) | REQUIRED | Never — blocks if core tools missing |
| P.2 | — | Package manager detection | REQUIRED | Never |
| P.3 | `context` | Company Brain check — **must be at least Good completeness** (5 core files). If below Good, invoke `/acit:context` | REQUIRED | Never — workflow cannot proceed without strategic context |

## Execution Plan

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| EP.1 | — | Classify request: Full Pipeline, Targeted Task, or Resume | REQUIRED | Never — every invocation must be classified |
| EP.1a | — | Scope Disambiguation: detect archetype, check all required dimensions from [intake-contract.md](intake-contract.md). **Always runs** — concrete requests get a confirmation pass, ambiguous requests get full questioning | REQUIRED | Never — every request goes through disambiguation. Concrete requests get a lightweight confirmation pass instead of full questioning, but the check still runs. |
| EP.1a-ii | — | Coherence Validation: cross-check all gathered answers work together, check against Company Brain (personas, priorities, red-lines). Output: `COHERENCE CHECK: PASS / FAIL` | REQUIRED | Never — incoherent answers are blocking ambiguities |
| EP.1b | — | Ready-to-plan check: verify all 7 minimum ready-to-plan fields are resolved before proceeding to EP.1c/EP.2 | REQUIRED | Never — no plan without sufficient context. If fields are missing after EP.1a, route to discovery or ask the AC directly. |
| EP.1c | — | Stage 0 Sparring: typed intake atoms, existing-work audit, AHA simpler-path check, hard constraints, critical unknowns. See [planning-sparring.md](planning-sparring.md) | CONDITIONAL | Resume classification, or XS/S Targeted Task with unambiguous scope |
| EP.2 | — | Select skills and agents: consult [agent-routing.md](../run/references/agent-routing.md) to match task to agents | REQUIRED | Never — agent selection must be explicit, not assumed |
| EP.3 | — | Present Execution Plan to AC and get approval (use Plan mode) | REQUIRED | Never — no execution without an approved plan |

## Stage 0: Research

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| 0.1 | `bp-validate` (landscape) | Lightweight research: competitors, existing solutions, prior art, market landscape | REQUIRED | AC has already done extensive research independently |
| 0.2 | — | AC Briefing: present research findings, landscape gaps, positioning | REQUIRED | Never — the AC must absorb findings before defining the outcome |

## Stage 1: Validate

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| 1.1 | `outcome` | Define a measurable outcome from the idea, informed by Stage 0 research | REQUIRED | Never — every project needs an outcome definition |
| 1.2 | `bp-validate` (full) | Full market validation: TAM/SAM/SOM, deep competitor analysis, ICP profiling | RECOMMENDED | Internal-only tool with no external users; purely technical output |
| 1.3 | `bp-metrics` | Define 3-5 KPIs with benchmarks and tracking plan | REQUIRED | Never — every outcome needs measurable success criteria |
| 1.4 | `fn-model` | Unit economics: CAC, LTV, runway, break-even | RECOMMENDED | No revenue model (open source, internal tool, content project) |
| 1.5 | `pipeline` | Design cross-domain execution plan (includes Hardening Gate: 4 adversarial passes + cold start test) | REQUIRED | Never — needed for Stage 2+ orchestration |
| 1.6 | — | GATE: Go/No-Go — present validation summary, AC decides Go/Pivot/Stop | REQUIRED | Never — gates cannot be skipped |

## Stage 2: Architect

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| 2.1 | `pm-discovery` | Problem framing, initiative brief, stakeholder analysis | RECOMMENDED | Problem is well-understood and narrowly scoped |
| 2.2 | `ur-research` | User research design, execution, synthesis | RECOMMENDED | No user-facing output; or validated user data already exists |
| 2.3 | `de-architecture` | Tech stack selection, system design, ADRs | REQUIRED | Never — every build needs architecture decisions |
| 2.4 | `de-brainstorm` | Requirements gathering for the first feature | REQUIRED | Never — implementation needs requirements |
| 2.5 | `lc-check` | Legal/compliance checklist: GDPR, data handling, licensing | RECOMMENDED | No user data, no third-party integrations, no regulated domain |
| 2.6 | `ops-setup` | CI/CD, Docker, monitoring, secrets management | RECOMMENDED | Existing infra is sufficient; purely local/manual deployment |
| 2.7 | — | GATE: Arch Review — present architecture for AC approval | REQUIRED | Never — gates cannot be skipped |

## Stage 3: Build (Per-Feature Loop)

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| 3.0 | `scale-analyzer` | Classify feature size (XS/S/M/L/XL), determine pipeline routing | REQUIRED | Never — size determines routing |
| 3.1 | `de-brainstorm` | Requirements gathering for this feature | REQUIRED (M+) | XS/S features; or requirements already gathered in Stage 2 |
| 3.2 | `pm-spec` | Feature specification with FRs, ACs, release inputs | REQUIRED (M+) | XS/S features |
| 3.2a | `workflow-architect` | Map all system paths: happy, error, edge cases, recovery, state transitions | REQUIRED (M/L/XL) | XS/S features (path mapping overhead exceeds feature complexity) |
| 3.3 | `ux-design` | Information architecture, flows, wireframes | REQUIRED (user-facing M+) | No visual interface (pure backend, CLI, library, data pipeline) |
| 3.4 | `bi-instrumentation` | Event taxonomy, tracking spec | REQUIRED (if behavior KPIs) | Outcome KPIs don't track user actions in this feature |
| 3.5 | `ds-system` | Design tokens, component specs (first feature only) | RECOMMENDED (user-facing) | No visual interface; or AC explicitly waives brand differentiation |
| 3.6 | `mk-content` | Write product copy: headings, microcopy, CTAs, docs | REQUIRED (if user-facing content) | Feature has no textual content (pure visual, pure data, pure API) |
| 3.7 | — | Pre-implementation check: verify UX + copy are ready | REQUIRED (user-facing) | Non-user-facing feature |
| 3.8 | `de-implement` | Build the feature with atomic commits | REQUIRED | Never |
| 3.8a | — | Per-feature visual checkpoint: browser verification of just-built feature (desktop 1440px + mobile 375px screenshots, asset loading, color/font accuracy). BLOCKING — missing assets or broken visuals must be fixed before proceeding. | REQUIRED (user-facing) | Feature is purely backend with no visual output |
| 3.9 | `de-review` | Code review: spec compliance + quality + content accuracy | REQUIRED | Never |
| 3.9a | `quality-fixer` | Auto-fix issues found in review (AC approval required) | RECOMMENDED | de-review found no fixable issues |
| 3.10 | `de-debug` | Root cause analysis and fix | CONDITIONAL | Only if review or QA fails |
| 3.11 | `qa-test` | QA: automated (Lighthouse, links, build) + manual (user journey, mobile, content, visual) | REQUIRED | Never |
| 3.12 | — | If QA blocks: fix and re-test loop | CONDITIONAL | Only if QA finds blocking issues |

## Stage 3: Build (After All Features)

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| 3.13 | `ops-deploy` | Deploy to staging | REQUIRED | No staging environment (deploy directly to production with extra caution) |
| 3.14 | — | Experience Review: every page screenshotted on staging (desktop 1440px + mobile 375px), asset loading verified, color/font accuracy confirmed, defect report produced. BLOCKING gate — critical/high defects loop back to build step. | REQUIRED (user-facing) | Pure backend/API with no visual interface |
| 3.15 | — | AC Decision: staging approval, proceed to production? | REQUIRED | Never |
| 3.16 | `ops-deploy` | Deploy to production | REQUIRED | Never |
| 3.17 | — | Completion Checklist: project-type checklist against production | REQUIRED | Never |
| 3.18 | — | GATE: Launch Ready — present checklist + experience review | REQUIRED | Never — gates cannot be skipped |

## Stage 4: Go to Market

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| 4.0 | — | GTM menu: present available GTM skills, AC selects | REQUIRED | Never — AC must explicitly choose which GTM skills to run |
| 4.1 | `mk-strategy` | Marketing plan with channels and timeline | RECOMMENDED | AC selects specific GTM skills instead |
| 4.2 | `seo-strategy` | SEO plan: keywords, technical, GEO | RECOMMENDED | No web presence; no organic traffic goal |
| 4.3 | `mk-content` | Blog posts, landing pages, social content | RECOMMENDED | No content marketing planned |
| 4.4 | `mk-email` | Email sequences: onboarding, nurture, launch | RECOMMENDED | No email channel |
| 4.5 | `sl-funnel` | Sales funnel design with CRM workflow | RECOMMENDED | No sales process (self-serve only) |
| 4.6 | `sl-outreach` | Cold outreach sequences | RECOMMENDED | No outbound sales |
| 4.7 | `pb-strategy` | Personal brand positioning | RECOMMENDED | Not building personal brand |
| 4.8 | `pb-post` | Platform-specific posts | RECOMMENDED | No social publishing planned |
| 4.9 | — | GATE: GTM Ready — proceed to iteration? | REQUIRED | Never — gates cannot be skipped |

## Stage 5: Iterate

| Step | Skill | What It Does | Default | Skip Condition |
|------|-------|-------------|---------|----------------|
| 5.1 | `cs-feedback` | Analyze user feedback, detect churn signals | RECOMMENDED | No user feedback data available yet |
| 5.2 | `bi-analyze` | Product analytics, post-launch learning | RECOMMENDED | No analytics data available yet |
| 5.3 | — | AC Decision: what to improve? Capture feature ideas | REQUIRED | Never — the AC directs iteration |
| 5.4 | — | Loop: return to Stage 3 for each improvement | CONDITIONAL | No improvements identified |
| 5.5 | `checkpoint` | Progress report: progress vs targets | RECOMMENDED | Run periodically, not every cycle |
| 5.6 | `fn-track` | Financial tracking: actuals vs projections | RECOMMENDED | No financial model; run periodically |
| 5.7 | `bp-pivot` | Pivot/persevere assessment | CONDITIONAL | Only when AC triggers or metrics suggest direction change |
| 5.8 | `retro` | Retrospective — extract playbooks to `.acit/knowledge/` | REQUIRED (on completion) | Never — every completed outcome gets a retro |
| 5.9 | — | Close Outcome: mark complete, archive, prompt "What's next?" | REQUIRED (on completion) | Never — every outcome needs a conscious close |

---

## Step Presentation Protocol

Every step is presented using this format:

```
Next: [Step ID] [Skill Name] — [one-line description].
[Why this step matters for your outcome / skip condition note]
Proceed or skip?
```

**The default framing is "we do this step."** The AC must actively choose to skip. This is the opposite of asking "Do we need X?" where skipping is the path of least resistance.

### Skip Response Format

When the AC says "skip":
1. Record the skip reason
2. Assess outcome impact (LOW/MEDIUM/HIGH)
3. If MEDIUM or HIGH: present a warning with specific metric risk before accepting
4. Log in decisions: `D<N>: Skip <step> — Rationale: "<reason>" — Outcome impact: <level>`
5. Mark in orchestrator-state: `[x] <step> — skipped (<reason>)`

### Fast-Forward Protocol

When the AC says "skip to Stage N" or "just build":
1. List every step that would be bypassed
2. For each bypassed step, show: step ID, skill name, outcome impact (LOW/MEDIUM/HIGH)
3. Require per-step confirmation — not one blanket "skip everything"
4. Each step gets a YES (skip) or NO (proceed through it)
5. Log each skip individually in the decisions log
