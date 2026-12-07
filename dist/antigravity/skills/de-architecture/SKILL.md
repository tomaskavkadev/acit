---
name: de-architecture
description: >
  Use when the user needs to make technology choices for a new project, wants
  architecture design with ADR documentation, or needs a system design before
  implementation. Also use when the user says "what stack should we use",
  "design the architecture", or "we need ADRs". Triggers on /acit:de-architecture <project-type>.
argument-hint: "<project-type>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: de
  acit-tier: frontier
  acit-side-effects: none
effort: high
---

# de-architecture — Architecture Design & Decision Records

## Overview

Designs the technical architecture for a new project or major feature. Produces Architecture Decision Records (ADRs), a technology stack recommendation backed by research, and a project scaffold blueprint — all validated against acceptance criteria approved by the user before work begins.

```
/acit:de-architecture <project-type>
```

Where `<project-type>` describes the kind of system being built (e.g., `saas-api`, `real-time-dashboard`, `cli-tool`, `mobile-backend`, `data-pipeline`).

## When NOT to Use

- **Requirements gathering** → use `/acit:de-brainstorm` (architecture comes after requirements)
- **Implementation** → use `/acit:de-implement` (architecture designs; implement builds)
- **Infrastructure setup** → use `/acit:ops-setup` (architecture decides; ops-setup configures)
- **Existing architecture review** → use `/acit:de-review` with architecture focus

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Criteria Proposal** | Interactive | Propose acceptance criteria for the architecture deliverables; AC approves or adjusts |
| 2 | **Requirements Intake** | Interactive | Gather functional scope, scale targets, constraints, team context, and non-functional requirements |
| 3 | **Stack Research** | Autonomous | Parallel agents evaluate technology stacks, infrastructure options, and database choices |
| 4 | **Architecture Decisions** | Interactive | Present findings, make decisions with the user, record rationale in ADR format |
| 5 | **Scaffold Design** | Autonomous | Produce project scaffold blueprint with directory structure, key configs, and integration points |
| 6 | **ADR Documentation** | Autonomous | Write final ADR set and architecture summary; verify against Phase 1 acceptance criteria |

---

## Phase 1: Criteria Proposal

Before any design work, propose measurable acceptance criteria so the user knows what "done" looks like. Criteria should cover:

- Number of ADRs expected (minimum)
- Stack recommendation with tradeoff analysis
- Scaffold design with directory layout
- Database selection with justification
- API design approach documented
- Non-functional requirements addressed (scalability, security, cost)

Present criteria to the user:

```
Proposed Acceptance Criteria for architecture design:

1. >= 4 ADRs covering: system pattern, database, API style, and hosting
2. Stack recommendation with >= 3 options evaluated per category
3. Project scaffold with directory structure and key configuration files
4. Database selection with ACID/CAP analysis relevant to use case
5. API design document with auth strategy and versioning approach
6. Cost estimate for infrastructure (order-of-magnitude)

Approve these criteria, or adjust?
```

Wait for approval before proceeding. Record approved criteria in the session output.

---

## Phase 2: Requirements Intake

Gather the information needed to make architecture decisions. Ask questions **one at a time** with numbered options and smart defaults — same UX pattern as `de-brainstorm`.

Key dimensions to explore (select 6-8 most relevant):

| Dimension | What to learn |
|-----------|---------------|
| **Scale** | Expected users, requests/sec, data volume, growth trajectory |
| **Team** | Team size, expertise areas, languages they know, hiring plans |
| **Timeline** | MVP deadline, iteration cadence, when does it need to be production-ready |
| **Constraints** | Budget, regulatory (GDPR, HIPAA, SOC2), existing infra commitments |
| **Integration** | External APIs, legacy systems, third-party services |
| **Data** | Data model complexity, read/write ratio, consistency requirements |
| **Deployment** | Cloud provider preferences, on-prem requirements, CI/CD maturity |
| **Reliability** | Uptime targets, disaster recovery, data loss tolerance |

After intake, synthesize answers into a **Requirements Summary** that feeds Phase 3.

---

## Phase 3: Stack Research (Parallel Agents)

Spawn parallel research agents to investigate technology options. Each agent evaluates its domain independently and returns structured findings.

### Agent Assignments

1. **Stack Researcher** — evaluate >= 3 full-stack combinations for the project type. For agent instructions, read [../../agents/stack-researcher.md](../../agents/stack-researcher.md).
2. **Infrastructure Planner** — evaluate hosting, deployment, and cost. For agent instructions, read [../../agents/infrastructure-planner.md](../../agents/infrastructure-planner.md).

Feed each agent the Requirements Summary from Phase 2.

### Research Scope

Agents investigate using Context7 and the built-in web search (WebSearch / WebFetch). Each returns:

- Options evaluated (>= 3 per category)
- Comparison matrix with scoring
- Recommendation with rationale
- Risks and mitigations

Collect all findings into a unified research document before proceeding.

---

## Phase 4: Architecture Decisions

Present research findings to the user and make decisions together. For each decision area:

1. **Summarize options** — show the comparison matrix from research
2. **State recommendation** — explain why one option fits the requirements
3. **Ask for decision** — user confirms, overrides, or asks for more research
4. **Record as ADR** — capture the decision in ADR format immediately
5. **Classify constraints** — every constraint cited in a decision rationale gets classified per [../shared-references/barrier-taxonomy.md](../shared-references/barrier-taxonomy.md). Challenge Assumed constraints before locking the ADR.

Decision areas (minimum):

<decision_area>

- **System pattern** — monolith, microservices, serverless, or hybrid
- **Primary language/framework** — based on team and requirements
- **Database** — engine, hosting, schema approach
- **API style** — REST, GraphQL, gRPC, or mixed
- **Authentication** — strategy and provider (RBAC, ABAC, OAuth2, JWT, SAML)
- **Hosting/deployment** — platform and orchestration
- **Caching strategy** — CDN, application cache, database cache layers
- **Observability** — logging, tracing, metrics stack

</decision_area>

For ADR format details, read [references/adr-format.md](references/adr-format.md).

---

## Phase 5: Scaffold Design

Based on locked decisions, produce a project scaffold blueprint:

- **Directory structure** — annotated tree showing where each concern lives
- **Key configuration files** — package manager, linter, CI, Docker, env
- **Module boundaries** — which directories are independent units
- **Integration points** — where modules connect, shared types, event contracts
- **Development setup** — commands to bootstrap, run, test, and deploy

The scaffold is a design document, not generated code. It maps decisions to a concrete project layout that `de-implement` can later execute.

---

## Phase 6: ADR Documentation & Verification

Finalize all ADRs and produce the architecture summary document. Then verify against Phase 1 acceptance criteria.

### Deliverables

| File | Content |
|------|---------|
| `architecture-summary.md` | High-level system design, component diagram (text), data flow |
| `adr-NNN-<title>.md` | One ADR per decision (>= 4) |
| `scaffold.md` | Project scaffold blueprint from Phase 5 |
| `stack-research.md` | Consolidated research findings |
| `requirements-intake.md` | User answers and requirements summary |

### Verification

Walk through each acceptance criterion from Phase 1 and confirm it is met:

```
Acceptance Criteria Verification:
[x] 1. 5 ADRs produced (target: >= 4)
[x] 2. 3 stack options evaluated per category
[x] 3. Scaffold with directory structure present
[x] 4. Database selection with CAP analysis
[x] 5. API design with auth and versioning
[x] 6. Cost estimate included

All criteria met. Architecture design complete.
```

If any criterion is unmet, address it before finalizing.

---

## Session Output

All files written to `.acit/architecture/YYYYMMDD-HHMMSS-<slug>/`.

---

## Architecture Frameworks

For C4 model levels, cloud architecture patterns (Strangler Fig, Sidecar, CQRS, Event Sourcing, etc.), and performance anti-patterns to flag, read [references/architecture-frameworks.md](references/architecture-frameworks.md). Produce at minimum Context and Container diagrams (as text/ASCII) in the architecture summary.

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Research agents return no useful results | Agents report tool errors or empty findings | Retry with alternative research tools (WebSearch fallback) | After 3 failed attempts per agent, proceed with team knowledge only |
| User rejects all stack options | Phase 4 — all presented options declined | Ask user for preferred technologies; research those specifically | If user has no preference, recommend most common stack for project type |
| Conflicting ADR decisions | One decision contradicts a prior one | Surface the conflict; ask user to revise one of the decisions | Document the tension in ADR "Consequences" section |
| Scale requirements unclear | Phase 2 intake yields "don't know" on scale questions | Use conservative defaults (100 users, 10 req/sec); document assumptions | Flag in ADR that scale assumptions need validation |
| Budget constraints conflict with requirements | Infrastructure planner can't meet requirements within budget | Present tiered options: minimum viable, recommended, ideal | User decides which tier |
| Team expertise mismatch with recommended stack | Stack scores highest but team has no experience | Present learning curve analysis alongside the recommendation | User decides: invest in learning vs. use familiar stack |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Greenfield project with no constraints | Recommend opinionated stack with lowest learning curve for team size |
| Brownfield — adding to existing system | Focus on integration ADRs; respect existing tech choices; flag migration needs |
| User provides an existing architecture to review | Switch to review mode: audit existing decisions, flag risks, suggest improvements |
| Extremely small project (1 endpoint, 1 page) | Simplify: skip detailed research, recommend lightweight stack, minimal ADRs |
| Compliance-heavy project (HIPAA, SOC2, PCI) | Infrastructure planner must prioritize compliance; add compliance ADR |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `architecture-summary.md` | `.acit/architecture/<session>/` | This skill (Phase 6) | de-implement, ops-setup |
| `adr-NNN-<title>.md` | `.acit/architecture/<session>/` | This skill (Phase 6) | de-implement, de-review |
| `scaffold.md` | `.acit/architecture/<session>/` | This skill (Phase 5) | de-implement |
| `stack-research.md` | `.acit/architecture/<session>/` | Stack researcher agent | This skill (Phase 4) |
| `requirements-intake.md` | `.acit/architecture/<session>/` | This skill (Phase 2) | All agents |

## Rationalization Resistance

### Core rules

1. **Pick a stack only after the parallel research agents have reported**, because personal preference is not the same as best fit for these requirements.
2. **Write an ADR for every major decision**, because the captured rationale stops the decision from being re-litigated later.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The obvious choice is React/Next.js" | Run stack-researcher. The obvious choice may not fit the requirements. |
| "ADRs are overhead for a small project" | ADRs prevent re-litigation of decisions. Write them regardless. |
| "I already know the best architecture" | Research validates or challenges assumptions. Research anyway. |

### Red Flags

- Selecting technologies before requirements intake → stop and gather requirements first.
- Skipping the AC's approval of acceptance criteria → stop; architecture criteria need AC sign-off.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 2.3) |
| **Calls** | `stack-researcher` (agent), `infrastructure-planner` (agent) |
| **Consumes** | `.acit/outcomes/<slug>/outcome.md`, initiative brief from `pm-discovery` |
| **Produces** | ADR documents, scaffold design, technology decisions |

## Constraints

- **Read-only for source code** — this skill designs architecture, it does not create project files
- **Writes only to `.acit/architecture/`** — session files and deliverables
- **Interactive** — Phases 1, 2, and 4 require user participation; Phases 3, 5, and 6 are autonomous
- **Evidence over claims** — every recommendation must cite research findings or established patterns
- **Max 3 attempts** per research subtask before escalation to the user
## References

- **[Architecture Frameworks](references/architecture-frameworks.md)** — C4 model, cloud architecture patterns, performance anti-patterns
- **[System Design](references/system-design.md)** — Architecture patterns, scaling strategies, CAP theorem
- **[Tech Stacks](references/tech-stacks.md)** — Stack combinations by project type with tradeoffs
- **[ADR Format](references/adr-format.md)** — Architecture Decision Record template and example
- **[Databases](references/databases.md)** — SQL vs NoSQL, engine types, decision criteria, ACID properties
- **[API Design](references/api-design.md)** — REST/GraphQL/gRPC tradeoffs, auth patterns, versioning
- **[Barrier Taxonomy](../shared-references/barrier-taxonomy.md)** — Constraint classification: assumed, mutable, temporal, immutable
