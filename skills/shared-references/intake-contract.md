# Intake Contract — Scope Disambiguation and Readiness

The shared contract for gathering domain-specific context before planning or execution. Referenced by `run`, `outcome`, `pm-discovery`, `de-brainstorm`, and `pm-spec`.

## Why This Exists

Without disambiguation, vague requests like "refactor the site" or "improve the app" slide into shallow execution — the system picks a classification, selects agents, and presents a plan without knowing what "done" means. The AC then receives generic questions instead of targeted ones, and critical decisions about design, SEO, content, audience, and quality are deferred until deep in the build loop — where rework is expensive.

This contract requires every orchestrating or discovery skill to determine whether the request is specific enough to proceed, and to collect missing inputs before planning.

---

## Disambiguation Is Always Mandatory

**Every request goes through disambiguation. No exceptions.** The system never assumes a request is clear enough to skip intake. Even concrete-sounding requests carry hidden decisions about audience, quality bar, constraints, and success criteria that must be surfaced before planning.

### How It Works

1. **Detect the archetype** — match the request to an archetype using signal keywords (see Archetype Detection below)
2. **Check all dimensions** — verify every dimension in the archetype's question pack has a resolution
3. **Gather missing answers** — ask the AC for any dimension not already answered by the request
4. **Validate coherence** — cross-check all answers work together (see Coherence Validation below)
5. **Confirm ready-to-plan fields** — verify all 7 minimum fields are resolved before proceeding

### Lightweight Pass (for concrete requests)

If the request already answers all 7 ready-to-plan fields and all archetype dimensions, disambiguation still runs — but as a **confirmation pass** rather than a question pass:

```
Your request covers all required dimensions. Confirming my understanding:

- What is changing: <extracted>
- Who it is for: <extracted>
- Success criteria: <extracted>
- Scope: <extracted>
- Constraints: <extracted>
- Quality concerns: <extracted>
- Context alignment: <checked against Company Brain>

Correct, or should I adjust anything?
```

The AC must confirm before planning proceeds. This is not a formality — the confirmation catches misinterpretation before it compounds.

### Ambiguity Signals (for calibrating question depth)

These signals indicate the request needs deeper questioning, not just confirmation:

- **Broad verbs without specifics:** refactor, improve, redesign, modernize, optimize, clean up, make better, overhaul, update, redo, revamp, refresh
- **Missing object detail:** names a system ("the site", "the app", "the API") but not what changes
- **Missing success criteria:** no description of what "done" looks like
- **Missing audience:** no mention of who this is for
- **Missing scope boundary:** could mean anything from a config tweak to a full rebuild

The more signals present, the more dimensions will need explicit questions rather than confirmations.

---

## Minimum Ready-to-Plan Fields

Before presenting an execution plan, the following must be known — either from the AC's request, from disambiguation, or from an explicit AC waiver:

| Field | Description | Example |
|-------|-------------|---------|
| **What is changing** | The system, feature, or artifact being modified or created | "The marketing website's homepage and about page" |
| **Who it is for** | The audience, users, or stakeholders affected | "Prospective clients visiting the site" |
| **What success looks like** | The desired end state or measurable outcome | "Modern design, improved Core Web Vitals, SEO-optimized" |
| **What is in/out of scope** | Explicit boundaries on the work | "Homepage and about page in scope; blog and docs out of scope" |
| **Hard constraints** | Non-negotiable technical, timeline, or resource limits | "Must keep Astro stack; launch by end of month" |
| **Domain-specific quality concerns** | Archetype-driven requirements the AC may not volunteer | "SEO ranking preservation, responsive design, accessibility" |
| **Context alignment** | Has the request been checked against Company Brain (personas, priorities, red-lines) and any Product Context? | "Aligns with priority #1 (reach 100 users), targets Persona 1 (freelance designer), no red-line conflicts" |

**No field may be left unresolved.** If a field cannot be determined and the AC explicitly waives it, record the waiver with outcome-impact assessment. But waiving is the exception — the default is to ask until you have the answer.

---

## Request Archetypes

When disambiguation is triggered, resolve the request archetype first. The archetype determines which question pack to use.

### Archetype Detection

Match the request against signal keywords. If no archetype is clear, use **General / unclear** and let the questions resolve it.

| Archetype | Signal Keywords |
|-----------|----------------|
| **Website / frontend** | site, web, page, frontend, UI, design, landing, redesign, homepage, CSS, layout, responsive |
| **App / product UX** | app, feature, user flow, onboarding, dashboard (interactive), portal, mobile |
| **Backend / API** | API, server, backend, database, infra, microservice, endpoint, migration, schema |
| **Content / marketing / SEO** | content, SEO, marketing, blog, campaign, launch, copy, newsletter, social |
| **Analytics / experimentation** | analytics, metrics, experiment, A/B test, tracking, funnel, cohort, dashboard (data) |
| **General / unclear** | (none of the above match clearly, or multiple match equally) |

---

## Archetype Question Packs

Each archetype defines mandatory discovery dimensions — not fixed wording, but topics that must be covered. Skills generate their own questions targeting these dimensions.

**Minimum coverage rule:** All dimensions marked in the archetype's table must be addressed — either answered by the AC's request, asked during disambiguation, or explicitly waived by the AC with impact noted. Asking 3-4 shallow questions when the archetype has 7 dimensions does not satisfy the contract. Before presenting the execution plan, verify every dimension has a resolution (answered, asked, or waived). If a dimension was not covered, go back and ask — do not proceed to planning.

### Website / Frontend

| Dimension | What to Uncover |
|-----------|-----------------|
| **Design assets** | Does an existing design, mockup, or brand guideline exist? Or do we need to create one? |
| **Style / taste** | What visual direction? Modern, minimal, bold, playful, corporate? Reference sites? |
| **Primary goal** | Visual refresh, conversion optimization, SEO improvement, content restructure, full rebuild, or a combination? |
| **SEO intent** | Is organic search a priority? Are there existing rankings to preserve? Target keywords or topics? |
| **Content scope** | Who writes content? What content types? Is content being rewritten or migrated? |
| **Audience** | Who visits this site? What action should they take? |
| **Technical constraints** | Stack (keep or change?), responsiveness targets, accessibility level (WCAG AA/AAA?), performance targets (Core Web Vitals?) |

### App / SaaS

| Dimension | What to Uncover |
|-----------|-----------------|
| **User roles** | Who uses this? Different permission levels or personas? |
| **Primary workflows** | What are the 2-3 core user journeys? |
| **Onboarding** | First-run experience expectations? Self-serve or guided? |
| **Integrations** | What external systems must this connect to? |
| **Pricing / entitlements** | Free tier, trial, subscription? Feature gating? |
| **Visual / UX expectations** | Design system exists? Target quality bar? Reference apps? |
| **Instrumentation** | What needs to be measured? Activation, retention, feature usage? |

### Backend / API

| Dimension | What to Uncover |
|-----------|-----------------|
| **Nature of change** | Internal refactor (same behavior, better code) or external behavior change? |
| **Compatibility** | Are there external consumers? Breaking changes acceptable? |
| **Consumers** | Internal services, external partners, public API users? |
| **Data model** | Schema changes? Migration required? |
| **Performance / SLA** | Latency, throughput, uptime expectations? |
| **Migration / rollback** | How to deploy safely? Rollback plan? |

### Content / Marketing / SEO

| Dimension | What to Uncover |
|-----------|-----------------|
| **Target audience** | Who is this content for? What do they care about? |
| **Brand voice** | Formal, casual, technical, playful? Existing guidelines? |
| **Desired action** | What should the reader do after consuming this content? |
| **Channels** | Blog, newsletter, social, docs, landing pages? |
| **Keyword / SEO target** | Target keywords? Competitive positioning? |
| **Source material** | AC writes, AI drafts, third-party contributors? Review process? |

### Analytics / Experimentation

| Dimension | What to Uncover |
|-----------|-----------------|
| **Business question** | What decision will this data inform? |
| **Target metric** | What is being measured? How is it defined? |
| **Segments** | Which user groups matter? |
| **Time horizon** | How long to run? When are results needed? |
| **Confidence threshold** | Statistical significance requirements? |
| **Data source trust** | Is the data pipeline reliable? Known gaps or biases? |

### General / Unclear

| Dimension | What to Uncover |
|-----------|-----------------|
| **End state** | What does "done" look like? Describe the desired result. |
| **Visibility** | Does this change what users see, or only how the code works internally? |
| **Current state** | Is the current version deployed and live? What works, what doesn't? |
| **Pain point** | What is the biggest problem with the current version? |
| **Constraints** | Timeline, budget, team, tech stack limitations? |

---

## Coherence Validation

After all answers are gathered (from the AC's request + disambiguation questions), cross-validate them before proceeding to planning. Answers must work together — individually reasonable answers can be collectively impossible.

### What to Cross-Check

| Check | What Could Conflict | Example |
|-------|-------------------|---------|
| **Answers vs. answers** | Two answers that contradict each other | "Target: enterprise customers" but "No auth or access control needed" |
| **Answers vs. Company Brain** | Request conflicts with strategic context | Request targets a persona not in `personas.md`, or violates a red-line |
| **Scope vs. constraints** | Scope is too large for the stated constraints | "Full redesign + backend rewrite" but "launch by end of week" |
| **Success criteria vs. scope** | Success criteria require work not in scope | "Improve SEO rankings" but SEO strategy marked out of scope |
| **Audience vs. quality bar** | Quality expectations don't match the audience | "Internal tool" but "WCAG AAA accessibility required" (possible but unusual — verify intent) |
| **Timeline vs. scope** | Timeline doesn't support the scope | M/L-sized scope with XS timeline expectations |

### When to Run

Coherence validation runs after disambiguation is complete and all ready-to-plan fields have answers — right before the execution plan is drafted. It is step EP.1a-ii in the workflow checklist.

### Output Format

```text
COHERENCE CHECK: PASS | FAIL (N conflicts)

| # | Conflict | Field A | Field B | Resolution Needed |
|---|----------|---------|---------|-------------------|
| 1 | <description> | <which answer> | <which answer/brain section> | <what the AC must clarify> |
```

**If PASS:** Proceed to ready-to-plan confirmation and planning.
**If FAIL:** Present each conflict to the AC. Every conflict must be resolved (answered or waived with impact noted) before planning proceeds. Incoherent answers are blocking ambiguities — they cannot be silently accepted.

### Rules

- **Resolve conflicts before planning.** A coherent but incomplete picture is better than a complete but contradictory one, because a plan built on contradictory answers fails in execution.
- **Surface conflicts explicitly.** Do not try to "resolve" contradictions by choosing one answer over another. Present the conflict and let the AC decide.
- **Check against Company Brain.** If Company Brain exists, every request must be checked against personas (does the target audience match?), priorities (does this support a current priority?), and red-lines (does anything violate a constraint?). Mismatches are not automatic blockers, but they must be surfaced.
- **Re-run after AC resolves conflicts.** If the AC changes an answer to resolve a conflict, re-check all pairs involving the changed answer.

---

## Blocking Ambiguities

A **blocking ambiguity** is an unanswered question whose answer would materially change the execution plan — different skills invoked, different agent selection, different scope.

Examples:
- "Refactor the site" — without knowing if this includes visual redesign, the plan cannot select between `de-implement` (code-only) and `ux-design` + `ds-system` + `mk-content` (full redesign)
- "Improve the API" — without knowing if external consumers exist, the plan cannot assess compatibility risk
- "Build analytics" — without knowing the business question, the plan cannot select between `bi-analyze` (existing data) and `bi-instrumentation` (new tracking)

**Rule:** Do not present an execution plan while blocking ambiguities remain. Either collect the answer or get an explicit AC waiver with documented outcome-impact.

**Anti-pattern — skill outputs in plans:** When an execution plan contains specifics that a downstream skill would produce — design decisions (hex codes, layouts, components), architecture decisions (database schemas, API structures, file trees, specific library versions), content decisions (copy, messaging), strategy decisions (pricing, positioning) — this means the orchestrator bypassed the responsible skill and its AC review gate. The plan selects *which skills run*, not *what they produce*. Each skill has its own interactive phases where the AC reviews and approves outputs. Pre-empting those outputs in the plan removes the AC's ability to evaluate alternatives or adjust direction. If you notice specifics creeping into the plan, remove them and reference the skill that will produce them (e.g., `ds-system` for design tokens, `de-architecture` for tech stack, `pm-spec` for feature details).

---

## Context-Aware Skip Prompts

When presenting steps for AC approval, use this format instead of generic "Proceed or skip?":

```
Next: [Step ID] [Skill Name]
Why relevant: [why this matters for THIS archetype/request — 1 sentence]
Skip risk: [domain-specific consequence — what goes wrong if skipped]
Risk level: LOW / MEDIUM / HIGH
Proceed or skip?
```

### Domain-Specific Skip Consequences

| Skipped Step | For Website / Frontend | For Backend / API | For App / SaaS |
|-------------|----------------------|-------------------|----------------|
| UX discovery | Visual target unclear, higher rework risk, inconsistent states likely | N/A | User flows undefined, edge cases discovered during build |
| SEO strategy | Possible ranking loss, metadata/IA decisions made blindly, no before/after baseline | N/A | App store optimization missed if applicable |
| Metrics / KPIs | No proof the change improved the outcome, cannot evaluate at gate | No SLA baseline for comparison | No activation/retention baseline |
| Architecture | Hidden migration risk, no ADR trail, tech debt without visibility | Breaking changes discovered late, no rollback plan | State management gaps, integration failures |
| Content / copy | Pages ship with stale copy, SEO signals degraded, brand voice inconsistent | API docs outdated or missing | In-app copy inconsistent, onboarding confusing |
| User research | Design based on assumptions, no validation signal, higher pivot risk | Consumer needs assumed, API contract guessed | User journeys assumed, activation logic guessed |

**For user-facing / public-web work, skip prompts must explicitly mention:**
- UX ambiguity risk
- Visual quality risk
- SEO / content regression risk
- Inability to measure outcome if instrumentation is skipped

---

## How Skills Reference This Contract

### run (orchestrator)
- Performs EP.1a Scope Disambiguation using this contract
- Uses archetype to select runbook baseline and skill sequence
- Uses context-aware skip prompts throughout stage orchestration

### outcome
- Adds archetype-specific supplemental dimensions to Phase 2 questions
- References this contract's question packs for domain-aware clarification

### pm-discovery
- Uses archetype-aware question generation in Phase 2
- Ensures problem framing captures archetype-relevant quality bar and constraints

### de-brainstorm
- Adds archetype-specific discovery dimensions to Phase 2
- Checks for unresolved blocking ambiguities before Phase 5 requirements synthesis

### pm-spec
- Tailors NFRs and release-readiness inputs to reflect archetype-specific concerns
- Ensures scope questions address archetype-relevant dimensions
