# Phase 4: Requirements — pm-spec

### Phase 4: Requirements (Autonomous)

**Goal:** Translate approved scope and acceptance criteria into structured functional and non-functional requirements. Requirements are the bridge between "what the AC wants" and "what downstream skills build."

#### Steps

1. **Write functional requirements (FRs)**
   - Use FR-N format (FR-1, FR-2, ...)
   - Each FR maps to 1-3 atomic implementation tasks — split larger FRs into sub-FRs (FR-2a, FR-2b)
   - Assign priority: Must/Should/Could
   - Include source traceability (which scope decision or AC criterion drove this FR)
   - Include artifacts: specific files that will be created or modified

2. **Write non-functional requirements (NFRs)**
   - Use NFR-N format
   - Cover: performance, security, accessibility, reliability, observability
   - Only include NFRs relevant to this feature — do not pad with generic requirements
   - **Archetype-aware NFR tailoring:** When the request has a detected archetype, ensure NFRs address archetype-specific concerns rather than generic placeholders. See [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md) for archetype definitions.
     - **Website / public web:** SEO (meta tags, structured data, URL canonicalization), accessibility (WCAG level), performance (Core Web Vitals targets), responsive design (breakpoints), content quality
     - **Backend / API:** compatibility (versioning, deprecation policy), migration safety (rollback plan), observability (logging, tracing, alerting), SLA compliance (latency, throughput, uptime)
     - **App / SaaS:** onboarding completion rate, state management edge cases, instrumentation coverage, offline/error state handling

3. **Identify edge cases**
   - Error paths, empty states, boundary conditions
   - What happens when dependencies are unavailable
   - Data validation edge cases

4. **Build FR dependency graph**
   - Group FRs into implementation layers
   - Layer 0: no dependencies, Layer 1: depends on Layer 0, etc.
   - This feeds directly into `de-implement` task decomposition

#### Completion

Update `metadata.json`: set `phase` to `"dependencies"`.

---

