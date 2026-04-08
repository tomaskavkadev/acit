# Brainstorm Session Phases

## Table of Contents

1. [Phase 1: Setup & Initialization](#phase-1-setup--initialization)
2. [Phase 2: Discovery Questions](#phase-2-discovery-questions)
3. [Phase 3: Codebase Analysis](#phase-3-codebase-analysis)
4. [Phase 4: Expert Questions](#phase-4-expert-questions)
5. [Phase 5: Requirements Spec](#phase-5-requirements-spec)
6. [Error Recovery](#error-recovery)
7. [Phase Transitions](#phase-transitions)

---

## Phase 1: Setup & Initialization

**Goal:** Parse the request, create the session directory, and initialize tracking files.

### Steps

1. **Parse the request**
   - Extract feature description from `/brainstorm <description>`
   - Generate slug: kebab-case, max 40 chars (e.g., "add user logging" → `user-logging`)

2. **Consult knowledge base**
   - Scan `.acit/knowledge/playbooks/` and `.acit/knowledge/patterns/` for relevant prior learnings
   - Match the feature description against playbook titles and pattern summaries using keyword overlap
   - If matches found:
     - Read the top 1-3 most relevant playbooks/patterns
     - Extract applicable lessons: what worked, what failed, anti-patterns to avoid
     - Note these in the session as prior knowledge that should inform questions and requirements
   - If `.acit/knowledge/` does not exist or is empty, skip silently — this step is additive, not blocking
   - Save relevant findings (if any) as context for Phase 2 question generation and Phase 5 requirements synthesis

3. **Create timestamped session directory**
   - Format: `.acit/requirements/YYYYMMDD-HHMMSS-<slug>/`

4. **Initialize files**
   - `01-initial-request.md` — save user's original request verbatim
   - `metadata.json` — initialize tracking structure (see templates.md)
   - `.acit/requirements/_current-requirement` — write the session folder name

5. **Announce:** "Starting requirements gathering for: [description]"

### Completion

Update `metadata.json`: set `phase` to `"discovery"`.

---

## Phase 2: Discovery Questions

**Goal:** Understand the user's intent, scope, and context through 5-7 dynamically generated questions asked one at a time.

### Step 2.1: Generate Questions

Use **sequential thinking** to generate contextual questions:

- Analyze what's ambiguous or unclear in the request
- Focus on WHAT the user wants, not HOW to implement
- Each question needs 2-5 numbered options with smart defaults
- Mark one option as `[default — brief reason why]`
- Include "Other (please specify)" for flexibility

Focus areas (select 5-7 most relevant to the request):

| Dimension | Example questions |
|-----------|-----------------|
| **Intent** | What problem are you solving? What does success look like? |
| **Scope** | What's in scope vs. explicitly out of scope? |
| **Users** | Who uses this? What are their key workflows? |
| **Existing state** | Is there existing code/infrastructure to build on or replace? |
| **Constraints** | Timeline, tech stack requirements, backward compatibility? |
| **Integration** | What systems/APIs/services does this touch? |
| **Quality** | Performance targets, error handling, testing needs? |
| **Data** | What data/content is being worked with? |
| **Security** | Privacy considerations, access control? |

#### Archetype-Specific Dimensions

When the request has a detected archetype (from the Execution Plan's Scope section, upstream brief, or the request itself), add archetype-specific dimensions from [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md):

| Archetype | Additional Dimensions to Cover |
|-----------|-------------------------------|
| **Website / frontend** | Design assets (mockup exists?), Visual style/taste, SEO goals, Content scope (rewrite or migrate?), Audience and desired action, Technical targets (responsive, accessibility, performance) |
| **Backend / API** | Interface consumers (internal/external), Compatibility constraints, Data model changes, SLA expectations, Migration/rollback plan |
| **App / SaaS** | User roles, Primary workflows, Onboarding, Integrations, Instrumentation expectations |

For **brownfield refactors**, discovery must establish what must be **preserved** vs what can **change** — this prevents "refactor" from silently becoming "rebuild."

If the knowledge base scan in Phase 1 surfaced relevant playbooks or patterns, use them to inform question generation. For example, if a playbook documents a past failure with a specific architecture pattern, ask whether the user wants to avoid or revisit that approach.

Save generated questions to `02-discovery-questions.md`.

### Step 2.2: Ask Questions One at a Time

**UX Rules:**

- Present **ONE question at a time** using `AskUserQuestion` with the numbered options
- Wait for user response before next question
- Accept numbered responses (e.g., "1", "2") or free text for "Other"
- Support revisions: user can say "back", "change Q2", or "restart"
- Show progress after every 2-3 questions: "So far: [brief summary]..."
- Adapt follow-up questions based on previous answers — this is a conversation, not a fixed survey
- If the user says "skip" or "not sure", record that and move on

### Step 2.3: Save Answers

After all questions are answered:

- Save answers to `03-discovery-answers.md` including "Key Themes" synthesis
- Update `metadata.json`: set `progress.discovery.answered` and `progress.discovery.total`

### Completion

Update `metadata.json`: set `phase` to `"analysis"`.

---

## Phase 3: Codebase Analysis (Autonomous)

**Goal:** Autonomously explore the codebase to understand existing architecture, patterns, and constraints. **NO USER INTERACTION — fully autonomous. Strictly READ-ONLY.**

### Check for Existing Codebase Map

Before running a full analysis, check if a reusable codebase map already exists:

1. Look in `.acit/codebase-maps/` for maps covering the relevant scope
2. If a **recent map exists** (< 7 days old):
   - Use it as the foundation — skip redundant structure/pattern/symbol scanning
   - Focus Phase 3 analysis on the **topic-specific** aspects (how existing code relates to the requested feature)
   - Reference the map in `04-analysis.md`: "Based on codebase map from <date>"
3. If **no map or map is stale**:
   - Run the full analysis as below
   - **Save results as a reusable codebase map** to `.acit/codebase-maps/` (in addition to `04-analysis.md`)
   - This way, future brainstorms and `/acit:de-implement` can reuse the map without re-scanning

### STRICT READ-ONLY MODE

**ALLOWED tools:**

- Read, Glob, Grep — file reading and searching
- Serena (read-only): `find_symbol`, `search_for_pattern`, `get_symbols_overview`, `find_referencing_symbols`
- tldr — `structure`, `calls`, `layers`, `context`, `search`
- osgrep — `index`, `search`, `skeleton`, `symbols`
- Context7 — `resolve-library-id`, `query-docs`
- Perplexity — `perplexity_ask`, `perplexity_reason`
- Sequential Thinking — synthesis and coordination
- Bash (read-only): `ls`, `git log`, `git diff`

**FORBIDDEN tools:**

- Edit, Write, NotebookEdit — NEVER (except writing to session directory and `.acit/codebase-maps/`)
- Serena (write): `replace_symbol_body`, `insert_after_symbol`, `insert_before_symbol`, `rename_symbol` — NEVER
- Bash (write): `touch`, `cp`, `mv` (except in session dir and codebase-maps), `git commit`, `npm install` — NEVER

**EXCEPTION:** Write tool is allowed for creating `04-analysis.md` in the session directory AND for saving/updating codebase maps in `.acit/codebase-maps/`.

### Recommended Tool Order

Use **sequential thinking** to coordinate intelligent analysis. The order below is recommended but not rigid — adapt based on the project context and which tools yield useful results:

#### 1. Serena — Symbolic Analysis

- `get_symbols_overview` on files likely relevant to the topic
- `find_symbol` to locate specific classes, functions, types mentioned in discovery
- `find_referencing_symbols` to trace dependencies and usage patterns
- `search_for_pattern` for non-symbol patterns (config values, string literals)

#### 2. tldr — Structural Analysis

- `tldr structure .` or targeted directory for codemap
- `tldr calls <symbol>` for call graph of key entry points
- `tldr layers .` if architectural layers are relevant

#### 3. osgrep — Semantic Search

- `osgrep index` if not already indexed
- `osgrep search "<meaning-based query>"` for concept-based discovery
- `osgrep skeleton <file>` to see signatures of relevant files

#### 4. Context7 — Library Documentation (if applicable)

- `resolve-library-id` to find the library
- `query-docs` for relevant API docs and examples

Skip if the topic doesn't involve external libraries.

#### 5. Perplexity — External Research (if applicable)

- `perplexity_ask` for quick factual answers
- `perplexity_reason` for complex architectural trade-offs

Skip if codebase analysis alone is sufficient.

#### 6. Sequential Thinking — Synthesis

- Connect findings from all previous tools
- Identify conflicts or gaps between what exists and what's needed
- Formulate constraints and risks
- Prepare grounded questions for Phase 4

### Output

1. Write `04-analysis.md` in the session directory. **Omit sections for tools that produced no relevant findings.**
2. **Save/update codebase map** — if no recent map existed, save the structural analysis (directory layout, patterns, key symbols, integration points, concerns) to `.acit/codebase-maps/<scope-name>.md` following the `de-map-codebase` output format. This makes the analysis reusable for future brainstorms and `/acit:de-implement`.

### Completion

Update `metadata.json`: set `phase` to `"expert"`, set `progress.analysis.status` to `"complete"`, populate `contextFiles` and `relatedFeatures`.

---

## Phase 4: Expert Questions

**Goal:** Ask 5-7 targeted questions grounded in Phase 3 findings, referencing actual files, symbols, and patterns.

### Step 4.1: Generate Questions

Use **sequential thinking** to generate implementation questions:

- Reference ACTUAL files and patterns found in Phase 3
- Questions should finalize implementation approach
- Include numbered options with defaults based on codebase patterns
- Explain WHY each default makes sense (cite specific findings)
- Focus on HOW to implement, not WHAT to build
- Include "Why this matters" section citing analysis findings

**Every question MUST reference specific findings:**

- "Found `Logger` class at `src/utils/logger.ts`. How should we implement user logging?"
- "The call graph shows `processPayment()` → `validateCard()` → `chargeProvider()`. Where should the retry logic be inserted?"
- "There are 3 existing patterns for error handling across the codebase. Which should the new feature follow?"

Save generated questions to `05-expert-questions.md`.

### Step 4.2: Ask Questions One at a Time

Same UX rules as Phase 2:

- ONE question at a time using `AskUserQuestion`
- Each question includes numbered options and a "Why this matters" explanation
- Accept numbered responses or free text
- Support revisions
- Show progress summaries

### Step 4.3: Save Answers

After all questions:

- Save answers to `06-expert-answers.md` including "Design Decisions" table
- Update `metadata.json`: set `progress.expert.answered` and `progress.expert.total`

### Step 4.4: Resolve Open Questions

After all expert questions are answered, check whether any **open questions** remain that would block implementation. Open questions arise from:

- Ambiguities discovered during Phase 3 analysis
- Contradictions between discovery answers and codebase constraints
- Decisions that couldn't be made without codebase context

**The spec MUST ship with zero open questions.** If unresolved questions remain after expert answers:

1. Formulate them as additional expert questions with concrete options
2. Ask the user using the same UX rules (one at a time, numbered options)
3. Record answers in `06-expert-answers.md` under a "Resolved Open Questions" section
4. Do NOT defer them to `07-requirements.md` — every question must have an answer

### Guidelines

- Do NOT ask questions that could have been asked in Phase 2. These must be grounded in code.
- If a Phase 3 tool section was empty, don't try to reference its findings.
- If the user's answer contradicts a codebase constraint, flag the conflict and ask for resolution.

### Completion

Update `metadata.json`: set `phase` to `"requirements"`.

---

## Phase 5: Requirements Spec

**Goal:** Synthesize all phases into a comprehensive, actionable requirements document with skill recommendation.

### Step 5.0: Readiness Gate

Before synthesizing requirements, verify that no **blocking ambiguities** remain. A blocking ambiguity is an unanswered question whose answer would materially change the requirements — different scope, different approach, different constraints. See [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md) for the full definition.

**Check:**
- Review discovery answers (Phase 2) and expert answers (Phase 4) for unresolved critical questions
- If the request archetype implies specific concerns (SEO for website, SLA for API, instrumentation for app), verify those were addressed
- If blocking ambiguities exist, present them to the AC before proceeding — do not synthesize requirements with unresolved critical questions

This gate prevents the most expensive failure mode: requirements that look complete but silently omit a domain-critical concern (e.g., a website refactor spec with no mention of SEO or design direction).

### Step 5.1: Detect Recommended Skill

Analyze the request context and findings to recommend an implementation skill:

| Signal | Skill to recommend |
|--------|-------------------|
| Code files (.ts, .tsx, .js, .py, etc.) to modify | General code implementation — no specific skill |
| Documentation files (.md, docs/) to modify | Documentation task — no specific skill |
| Shell scripts to create/modify | `shellcheck` for validation after implementation |
| Structural code changes across many files | `ast-grep` for bulk refactoring |
| Prompt engineering, extraction tuning | Domain-specific skill if available |

Check `.claude/skills/` for available skills and match based on:
- Keywords in the original request
- File types involved from Phase 3 analysis
- Discovery answers (what user wants)
- Expert decisions (implementation approach)

If ambiguous or no specific skill applies, set `recommendedSkill` to `null` (the implement skill will handle it with direct implementation).

### Step 5.2: Generate Requirements Spec

If playbooks or patterns were consulted in Phase 1, include a "Prior Learnings" section in the requirements spec listing which playbooks informed the design and what lessons were applied or deliberately overridden.

Write `07-requirements.md` using the template from `references/templates.md`. Ensure:

- Overview synthesizes all phases
- Every requirement traces back to a source (discovery question, analysis finding, or expert answer)
- Implementation Strategy includes the recommended skill with rationale
- Technical Implementation references actual files and patterns from analysis
- Acceptance Criteria are concrete and verifiable
- Implementation Checklist is grouped by dependency layers (not flat)
- Traceability Matrix connects every requirement to its sources
- Open Questions section is empty (all resolved in Phase 4)

#### FR Atomicity Rule

Each FR must map to **1-3 atomic implementation tasks**. If an FR covers 4+ tasks worth of work, **split it** into sub-FRs (e.g., FR-7a, FR-7b, FR-7c). Signs an FR is too coarse:

- It mentions 4+ distinct operations (e.g., "start, stop, pause, resume, rerun")
- It covers both an interface AND multiple implementations
- It describes a subsystem rather than a single capability
- Its acceptance criterion requires testing 4+ separate behaviors

#### FR Artifacts

Each FR must include an `**Artifacts:**` field listing the specific files that will be created or modified. This maps directly to the implement skill's task artifacts and accelerates task decomposition:

```markdown
### FR-4: Step Adapter Plugin System

<description>

**Source:** Discovery Q2, Expert Q1
**Priority:** Must
**Artifacts:**
- `packages/shared/src/types/adapters.ts` — StepAdapter interface, StepEvent union
- `packages/engine/src/adapters/adapter-registry.ts` — AdapterRegistry class
- `packages/engine/src/__tests__/adapter-registry.test.ts` — registry tests
```

#### Must Priority Sub-levels

Within "Must" priority, assign sub-levels to indicate the critical path:

- **Must-P1** — Core critical path. These FRs form the minimum viable product. Without them, nothing works. (e.g., workflow loading, sequential execution, at least one executor)
- **Must-P2** — Important but the engine functions (in reduced form) without them. (e.g., parallel execution, retry, crash recovery)

This helps the implement skill identify which tasks form the foundation layers.

#### FR Dependency Graph

After listing all FRs, include an **FR Dependency Graph** section showing which FRs must be implemented before others. Group into implementation layers:

```markdown
## FR Dependency Graph

Layer 0 (no dependencies):   FR-1 (loading), FR-12 (events), FR-14 (queue)
Layer 1 (depends: Layer 0):  FR-2 (sequential), FR-4 (adapters), FR-10 (variables)
Layer 2 (depends: Layer 1):  FR-3 (parallel), FR-9 (conditions), FR-6 (shell adapter)
Layer 3 (depends: Layer 2):  FR-5 (retry), FR-13 (tracing)
...
```

This feeds directly into the implement skill's dependency layer decomposition (Step 8) and eliminates the need to discover dependencies from scratch.

#### Layered Implementation Checklist

The Implementation Checklist must be grouped by dependency layer, not listed as a flat sequence. Each layer should show which FRs it addresses:

```markdown
## Implementation Checklist

### Layer 0: Foundation (no dependencies)
- [ ] Initialize monorepo scaffold — FR setup
- [ ] Create shared types with Zod schemas — FR-1

### Layer 1: Core Interfaces (depends: Layer 0)
- [ ] Implement YAML parser — FR-1
- [ ] Implement adapter registry — FR-4
- [ ] Implement variable resolver — FR-10
...
```

### Step 5.3: Spec Review Gate

After generating `07-requirements.md`, run a self-review before finalizing. This catches spec issues before implementation starts — much cheaper to fix a spec than to fix code.

#### What to check

| Check | Question |
|-------|----------|
| **Completeness** | Does every discovery answer and expert decision appear as a requirement or constraint? |
| **Consistency** | Do any requirements contradict each other? Do priorities conflict? |
| **Feasibility** | Given the codebase analysis (Phase 3), are all requirements technically feasible? |
| **Verifiability** | Is every acceptance criterion concrete enough to test? (No "should be fast" — use "< 100ms") |
| **Scope boundaries** | Is "Out of Scope" clear? Could any requirement creep beyond intended scope? |
| **Traceability** | Does every requirement in the Traceability Matrix link to a source? Are there orphan requirements? |
| **Dependencies** | Are external dependencies (libraries, APIs, services) identified? |
| **Missing edge cases** | Are error paths, empty states, and boundary conditions covered? |
| **FR atomicity** | Does each FR map to 1-3 implementation tasks? Split any FR that covers 4+ distinct operations or behaviors. |
| **Zero open questions** | Is the Open Questions section empty? All questions must be resolved in Phase 4. If any remain, go back and ask the user now. |
| **AC granularity** | Is each acceptance criterion testable with a single command or check? Split compound criteria (e.g., "all 18 endpoints work" → per-endpoint or per-group criteria). |
| **FR artifacts** | Does every FR have an `Artifacts` field listing the specific files it creates/modifies? |
| **Dependency graph** | Is the FR Dependency Graph present and does every FR appear in exactly one layer? |
| **Checklist layering** | Is the Implementation Checklist grouped by dependency layers (not a flat list)? |

#### Process

1. Review `07-requirements.md` against the checks above
2. If issues are found:
   - Fix them directly in `07-requirements.md`
   - Log what was caught in a brief note at the bottom of the spec: `<!-- Spec review: fixed N issues -->`
3. If the spec has significant gaps (missing requirements that the user discussed):
   - Ask the user to confirm before proceeding: "The spec review found these gaps: [list]. Should I add requirements for them?"

#### When to skip

Skip if the requirements are minimal (< 5 FRs) or the user says "skip review".

### Step 5.4: Finalize Session

1. Update `metadata.json`:
   - Set `status` to `"completed"`
   - Set `phase` to `"completed"`
   - Set `completed_at` to current ISO 8601 timestamp
   - Set `recommendedSkill` and `skillRationale`

2. Delete `.acit/requirements/_current-requirement`

3. Show completion summary:

```
Requirements gathering complete!

All documentation saved to: .acit/requirements/<session_id>/

IMPORTANT: NO CODE WAS MODIFIED
- This was a READ-ONLY analysis phase
- All findings are documented in requirement files
- No source code files were changed

Spec review: PASSED (or: N issues caught and fixed)

Next Steps:
1. Review requirements: .acit/requirements/<session_id>/07-requirements.md
2. When ready to implement: /acit:de-implement <slug>
```

---

## Error Recovery

### Empty Analysis Results

If Phase 3 produces no meaningful findings (greenfield project, no existing code):

- Skip empty sections in `04-analysis.md`
- In Phase 4, focus on design decisions and architectural choices rather than existing code
- Note in `07-requirements.md` that this is a greenfield implementation

### Abandoned Session

If the user stops responding or explicitly abandons:

- Save all progress to date in existing session files
- Update `metadata.json` with `status: "abandoned"` and set `completed_at`
- Keep `_current-requirement` file (user may resume)
- The session directory persists for future reference

### Tool Failures

If a specific analysis tool fails or times out:

- Note the failure in the relevant section of `04-analysis.md`
- Continue with remaining tools — don't block the entire phase
- Mention the gap in Phase 4 questions if it affects question quality

### Mid-Session Re-planning

If discovery reveals the topic is fundamentally different from what was expected:

- Pause and inform the user of the divergence
- Offer to restart with an adjusted topic or continue with the current understanding
- If restarting, create a new session directory (don't overwrite the old one)

### Folder Already Exists

If the session folder already exists (same slug + same minute):

- Ask: "Requirement exists. Overwrite, new version (append -v2), or cancel?"

### User Asks to Implement During Brainstorm

If user asks "can you implement this?" during the session:

- Respond: "This is the requirements gathering phase. Once complete, use `/acit:de-implement <slug>` to start implementation."

---

## Worked Example

A discovery question set for "user authentication with social login," showing 8 questions across different dimensions, example AC answers, and how answers inform requirements.

### Phase 2 Discovery Questions (02-discovery-questions.md)

```markdown
# Discovery Questions — User Authentication with Social Login

Session: `20260311-120000-social-auth`
Generated: 2026-03-11

## Q1: Authentication Scope

What authentication methods do you need for this project?

1. Email/password only [default — simplest to implement, covers most use cases]
2. Social login only (Google, GitHub, etc.)
3. Email/password + social login (users can use either)
4. Magic link (passwordless email)
5. Other (please specify)

## Q2: Social Providers

Which social login providers do you need to support?

1. Google only [default — largest user base, simplest OAuth flow]
2. Google + GitHub (common for developer-facing products)
3. Google + GitHub + Apple (covers all major platforms)
4. Custom set (please specify)

## Q3: User Data Requirements

What user information do you need to collect during authentication?

1. Email only [default — minimum viable, less friction]
2. Email + display name
3. Email + display name + avatar
4. Email + full profile (name, avatar, bio, company)
5. Other (please specify)

## Q4: Session Management

How should user sessions be managed?

1. JWT tokens stored in httpOnly cookies [default — secure, works with SSR]
2. JWT tokens stored in localStorage (simpler but less secure)
3. Server-side sessions with session cookies
4. Other (please specify)

## Q5: Account Linking

If a user signs up with email and later tries to log in with Google (same email), what should happen?

1. Automatically link accounts [default — best UX, user has one account regardless of login method]
2. Treat as separate accounts (user has two accounts)
3. Prompt user to link accounts manually
4. Other (please specify)

## Q6: Authorization Model

Do you need role-based access control (RBAC) or is simple authenticated/unauthenticated sufficient?

1. Simple auth (logged in vs. not logged in) [default — start simple, add roles later if needed]
2. Basic roles (admin + user)
3. Full RBAC (custom roles with granular permissions)
4. Other (please specify)

## Q7: Existing User Base

Is there an existing user base to migrate, or is this a greenfield user system?

1. Greenfield — no existing users [default — no migration complexity]
2. Existing users in a different database (need migration)
3. Existing users in the same database (adding social login to existing auth)
4. Other (please specify)

## Q8: Security Requirements

What security requirements apply to this authentication system?

1. Standard best practices (rate limiting, CSRF protection, secure cookies) [default — covers most SaaS apps]
2. Standard + 2FA/MFA support
3. Standard + 2FA + audit logging (for compliance)
4. Other (please specify)
```

### Example AC Answers (03-discovery-answers.md)

```markdown
# Discovery Answers — User Authentication with Social Login

Session: `20260311-120000-social-auth`
Date: 2026-03-11

## Q1: Authentication Scope

**Selected:** 3
**Answer:** Email/password + social login. Users should be able to choose either method. Some enterprise users prefer email/password; individual users prefer social login.

## Q2: Social Providers

**Selected:** 2
**Answer:** Google + GitHub. This is a developer-facing analytics dashboard, so GitHub covers our technical users. Google covers everyone else.

## Q3: User Data Requirements

**Selected:** 3
**Answer:** Email + display name + avatar. We need the avatar for the dashboard header and collaborative features later. Don't need bio or company for now.

## Q4: Session Management

**Selected:** 1
**Answer:** JWT in httpOnly cookies. We're using Next.js with SSR, so this is the right fit.

## Q5: Account Linking

**Selected:** 1
**Answer:** Automatically link accounts by email. If someone signs up with email, then later clicks "Sign in with Google" using the same email, just link them. Don't create a second account.

## Q6: Authorization Model

**Selected:** 2
**Answer:** Basic roles — admin and user. Admin can manage team members and billing. Users can view dashboards and create alerts. We might add more granular permissions later.

## Q7: Existing User Base

**Selected:** 1
**Answer:** Greenfield. No existing users.

## Q8: Security Requirements

**Selected:** 1
**Answer:** Standard best practices for now. We'll add 2FA in a future iteration when we have enterprise customers requesting it.

## Key Themes

- Developer-facing product — GitHub social login is important for target audience
- UX priority: minimize friction during signup (social login preferred path)
- Account linking by email to prevent duplicate accounts
- Simple role model (admin/user) — keep it simple for v1
- Security: standard best practices, no compliance requirements yet
```

### How Answers Inform Requirements

| Answer | Requirement it generates | Priority |
|--------|------------------------|----------|
| Q1: Email/password + social login | FR-1: Email/password registration and login; FR-2: Social OAuth login flow | Must-P1 |
| Q2: Google + GitHub | FR-2 specifies exactly 2 providers with OAuth 2.0 flows | Must-P1 |
| Q3: Email + name + avatar | FR-3: User profile model with email, displayName, avatarUrl fields; social providers must request profile scope | Must-P1 |
| Q4: JWT in httpOnly cookies | FR-4: JWT token service with httpOnly cookie storage; NFR-1: tokens must be httpOnly, Secure, SameSite=Lax | Must-P1 |
| Q5: Auto-link accounts | FR-5: Account linking — when OAuth email matches existing account, link instead of creating new; requires email verification for security | Must-P2 |
| Q6: Admin + user roles | FR-6: Role field on User model (enum: ADMIN, USER); FR-7: Middleware that checks role for protected routes | Must-P2 |
| Q7: Greenfield | No migration FRs needed. Simplifies data model — no legacy compatibility constraints | — |
| Q8: Standard security | NFR-2: Rate limiting on auth endpoints (5 attempts/min); NFR-3: CSRF protection on all state-changing routes; NFR-4: Password hashing with bcrypt (cost factor 12) | Must-P1 |

This mapping feeds directly into the `07-requirements.md` Traceability Matrix, connecting every FR back to the discovery question that generated it.
```

---

## Phase Transitions

Announce transitions clearly between phases:

1. "Phase 1 complete. Generating discovery questions for: [request]..."
2. "Discovery complete. Starting READ-ONLY codebase analysis (no code will be modified)..."
3. "Analysis complete (READ-ONLY — no code changed). Generating expert questions based on findings..."
4. "Expert questions complete. Generating comprehensive requirements specification..."
5. "Requirements gathering complete! Review at `.acit/requirements/<folder>/`. NO CODE WAS MODIFIED."
