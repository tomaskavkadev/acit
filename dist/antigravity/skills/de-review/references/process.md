# Process

### Process

1. **Extract checkable items** from the requirements spec:
   - Functional Requirements (FR-N) with their acceptance criteria
   - Non-Functional Requirements (NFR-N)
   - Technical constraints
   - If reviewing a single task: use the task description, acceptance criteria, and artifact list from `20-task-plan.md`

2. **For each requirement, verify with evidence:**
   - Locate the implementing code using symbol search and grep
   - Confirm the behavior matches the spec (not just that code exists)
   - Check edge cases mentioned in acceptance criteria
   - Flag any spec items with no corresponding implementation

3. **Produce a compliance matrix:**

   | Requirement | Status | Evidence | Notes |
   |-------------|--------|----------|-------|
   | FR-1 | PASS | `parser.ts:45` handles YAML loading | — |
   | FR-2 | FAIL | Sequential execution not enforced | Missing await in loop |
   | AC-3 | PARTIAL | Error handling exists but missing timeout case | — |

4. **Phase 1 verdict:** PASS (all items pass), PARTIAL (some items fail), or FAIL (critical items fail).

