# Phase 7: Spec Review — pm-spec

### Phase 7: Spec Review (Interactive)

**Goal:** AC reviews and approves the complete spec. This is the final gate before the spec enters the downstream pipeline.

#### Steps

1. **Self-review** — check the spec against the review checklist before presenting to the AC:

   | Check | Question |
   |-------|----------|
   | **Completeness** | Does every scope decision from Phase 2 appear as a requirement? |
   | **AC alignment** | Do requirements satisfy every Must Have acceptance criterion? |
   | **Consistency** | Do any requirements contradict each other? |
   | **Feasibility** | Given the context, are all requirements technically feasible? |
   | **Verifiability** | Is every AC testable with a single command or check? |
   | **Dependencies** | Are all blockers identified with owners? |
   | **Release readiness** | Does every downstream team have what they need? |

2. **Fix issues** found in self-review before presenting to the AC

3. **Present the spec** to the AC
   - Show a structured summary: scope, key requirements (count), dependencies, risks, release readiness status
   - End with: "Approve, request changes, or reject?"

4. **Handle AC feedback**
   - If approved: finalize the spec
   - If changes requested: make edits and re-present
   - If rejected: discuss what needs to change fundamentally

5. **Finalize**
   - Write completed `08-product-spec.md` to the session directory
   - Update `metadata.json`: set `status` to `"completed"`, set `phase` to `"completed"`

6. **Show completion summary:**

   ```
   Product spec complete!

   Spec saved to: .acit/requirements/<session-id>/08-product-spec.md

   Downstream skills can now consume this spec:
   - /acit:ux-design <feature> — UI/UX design
   - /acit:de-implement <feature> — Development
   - /acit:qa-test <feature> — Test planning
   - /acit:bi-instrumentation <feature> — Analytics instrumentation

   Acceptance criteria: <N> Must Have, <N> Should Have, <N> Won't Do
   Functional requirements: <N> FRs across <N> layers
   Dependencies: <N> blockers identified
   Risks: <N> risks registered
   ```

