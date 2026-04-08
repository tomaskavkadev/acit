# Phase 5: Dependencies & Risks — pm-spec

### Phase 5: Dependencies & Risks (Autonomous)

**Goal:** Surface everything that could block or delay delivery. Dependencies discovered late are the leading cause of missed deadlines.

#### Steps

1. **Map technical dependencies**
   - Upstream services or APIs this feature requires
   - Libraries or infrastructure not yet in place
   - Data sources or schemas that must exist
   - Other features that must ship first

2. **Identify integration points**
   - Systems this feature touches
   - API contracts that must be agreed
   - Shared components or state

3. **Build risk register**

   | Risk | Likelihood | Impact | Mitigation |
   |------|-----------|--------|------------|
   | <risk description> | High/Medium/Low | High/Medium/Low | <mitigation strategy> |

   Focus on risks specific to this feature, not generic project risks.

#### Completion

Update `metadata.json`: set `phase` to `"release-readiness"`.

---

