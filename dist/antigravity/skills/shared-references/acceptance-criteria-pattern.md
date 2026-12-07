# Acceptance Criteria Pattern

The standard pattern used by every skill in the AC Operating System. The ACIT (AC) is the human who approves criteria before work begins and verifies deliverables when work ends.

## Cardinal Rule: Ask, Don't Assume

**Every skill asks rather than assumes**, because the AC owns scope and priorities and a wrong guess costs a rework cycle. This applies universally:

- **Scope:** When instructions are vague, ask for clarification instead of inferring what the AC wants.
- **Priorities:** Ask the AC to prioritize rather than deciding what is important.
- **Defaults:** Present options and let the AC choose instead of silently picking defaults.
- **Interpretations:** Surface ambiguous requirements and ask rather than interpreting them.
- **Skips:** Present the trade-off of skipping a step and let the AC decide.

**If you are about to make a decision the AC hasn't explicitly approved, pause and ask.** One question costs less than the rework a wrong assumption causes.

## The AC Gate

Every skill workflow follows this flow:

```
INVOKE → GATHER CONTEXT → PROPOSE ACCEPTANCE CRITERIA → AC APPROVES → EXECUTE → VERIFY
```

| Phase | Who | What happens |
|-------|-----|-------------|
| Invoke | AC | AC triggers the skill with a request |
| Gather context | Agent | Read inputs, analyze scope, identify constraints |
| Propose criteria | Agent | Draft acceptance criteria and present to AC |
| AC approves | AC | AC reviews, adjusts, and approves (or rejects) the criteria |
| Execute | Agent | Perform the work within approved scope |
| Verify | Both | Agent provides evidence; AC confirms deliverables meet criteria |

**Why the gate exists:** Without upfront agreement on "done," agents over-build, under-build, or build the wrong thing. The gate aligns effort to outcome before tokens are spent.

## Acceptance Criteria Format

Present criteria in four sections:

### Must Have (blocking)

Work fails without these. Every Must Have criterion requires a verification method.

```
- [ ] User authentication endpoint returns JWT on valid credentials
      Verify: POST /auth/login with test user → 200 + valid JWT
- [ ] Dashboard loads in under 2 seconds on 3G connection
      Verify: Lighthouse audit → Performance score >= 90
```

### Should Have (important, not blocking)

Improve the deliverable but missing one does not constitute failure.

```
- [ ] Error messages include actionable remediation steps
      Verify: AC reviews error message samples
- [ ] API responses include pagination metadata
      Verify: GET /items?page=2 → response includes totalPages, currentPage
```

### Won't Do (scope exclusions)

Explicit boundaries prevent scope creep. List things the AC or agent might assume are included but are not.

```
- Will not implement email notifications (deferred to Phase 2)
- Will not support IE11 or legacy Edge
- Will not include data migration from the old system
```

### Verification Method

Each Must Have and Should Have criterion pairs with a verification method. Attach the method inline (as shown above) or in a summary table for complex work:

| Criterion | Method | Evidence |
|-----------|--------|----------|
| JWT auth works | Automated test | `npm test -- auth.test.ts` passes |
| Dashboard < 2s | Metric check | Lighthouse report screenshot |
| Error messages | AC review | AC reads 5 sample errors, approves |

## Verification Method Templates

Use the method that matches the criterion:

**Automated** — A command produces a pass/fail result.
```
Verify: Run `npm test -- auth.test.ts` → all tests pass, exit code 0
```

**Manual review** — The AC inspects the deliverable directly.
```
Verify: AC reviews the landing page copy and approves tone and accuracy
```

**Metric-based** — A measurable threshold must be met.
```
Verify: Lighthouse Performance score >= 90 on /dashboard route
```

**Evidence-based** — A proof artifact must exist.
```
Verify: Signed contract PDF exists in /deliverables/contracts/
```

## Examples

### Example 1: Development — Add User Search Feature

**Context:** AC requests a search feature for the admin dashboard.

**Must Have:**
- [ ] Search input on /admin/users filters results by name and email
      Verify: Type "jane" → results contain only matching users
- [ ] Search debounces input by 300ms to avoid excessive API calls
      Verify: `jest -- UserSearch.test.tsx` passes debounce test
- [ ] API endpoint GET /api/users?q= returns paginated results
      Verify: `curl /api/users?q=jan&page=1` → 200 with users array and pagination

**Should Have:**
- [ ] Search highlights matching text in results
      Verify: AC reviews UI, confirms highlight is visible
- [ ] Empty state shows "No users found" with clear search button
      Verify: Search for "zzzzz" → empty state message appears

**Won't Do:**
- Advanced filters (role, status, date range) — deferred to next sprint
- Export search results to CSV

---

### Example 2: Marketing — Q3 Content Strategy

**Context:** AC requests a content strategy for product launch.

**Must Have:**
- [ ] Editorial calendar covering 12 weeks with one post per week
      Verify: Calendar document exists with 12 dated entries
- [ ] Each post has a title, target keyword, audience segment, and CTA
      Verify: AC reviews calendar, confirms all 12 entries have all four fields
- [ ] Strategy document includes competitor content gap analysis
      Verify: Document contains gap analysis section referencing 3+ competitors

**Should Have:**
- [ ] Distribution plan per channel (blog, LinkedIn, newsletter)
      Verify: AC reviews distribution matrix
- [ ] Performance KPIs defined for each content piece
      Verify: KPI column present in calendar with measurable targets

**Won't Do:**
- Writing the actual blog posts (strategy only)
- Paid ad copy or media buying plan
- Social media content beyond LinkedIn

---

### Example 3: Business — Market Validation for New Product Line

**Context:** AC requests validation research before committing to a new product.

**Must Have:**
- [ ] TAM/SAM/SOM analysis with cited data sources
      Verify: Document includes all three metrics with source URLs
- [ ] 10+ customer interview summaries with pain-point themes
      Verify: Interview log contains 10+ entries; theme analysis section exists
- [ ] Competitive landscape mapping 5+ direct competitors
      Verify: Competitor matrix has 5+ rows with feature comparison columns

**Should Have:**
- [ ] Pricing sensitivity analysis based on interview data
      Verify: AC reviews pricing section, confirms data-backed recommendations
- [ ] Go/no-go recommendation with supporting evidence
      Verify: Recommendation section exists and references specific findings

**Won't Do:**
- Financial projections or P&L modeling
- Legal review of competitive IP landscape
- Building prototypes or MVPs

## How Skills Use This Pattern

### Referencing this file

Skills include a lazy-load reference:
```markdown
For acceptance criteria format, see ../shared-references/acceptance-criteria-pattern.md
```

### When to propose criteria

After gathering context, before executing. The agent has enough information to draft criteria once it understands:
- What the AC wants (from the invoke request)
- What exists now (from context gathering)
- What constraints apply (from analysis)

### Presenting criteria to the AC

1. Draft criteria using the four-section format above
2. Present as a numbered proposal: Must Have, Should Have, Won't Do, each with verification methods
3. End with: "Approve, adjust, or reject?"
4. Wait for AC response before proceeding — if AC adjusts, confirm the updated version

### Tracking criteria during execution

- Check off Must Have items as they are completed with evidence
- Note any Should Have items completed as bonus
- If a Must Have criterion becomes infeasible during execution, stop and renegotiate with the AC — do not silently skip it
- At completion, present a summary showing each criterion's status and evidence
