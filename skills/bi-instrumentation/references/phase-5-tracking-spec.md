# Phase 5: Tracking Spec — bi-instrumentation

### Phase 5: Tracking Spec (Autonomous)

**Goal:** Produce per-screen/component tracking requirements that developers can implement directly.

#### Steps

1. **Group by screen/component** — Organize events by where they fire in the UI.
2. **Specify implementation details** — For each event, define SDK method, trigger location, payload format, and timing. Use the per-component spec format from [Tracking Implementation](tracking-implementation.md).
3. **Define data layer requirements** — If needed, specify structure, write points, and read patterns. See data layer design in [Tracking Implementation](tracking-implementation.md).
4. **Add validation rules** — Required property checks, data type validation, enum constraints. See event validation patterns in [Tracking Implementation](tracking-implementation.md).
5. **Specify tracking side** — For each event, choose client-side, server-side, or hybrid. For the comparison table, deduplication strategies, and SDK selection, read [Tracking Implementation](tracking-implementation.md).
6. **Include QA checklist** — Verification steps for each event (trigger, expected payload, where to verify).

#### Tracking Verification with Browser Agent

For QA verification of client-side events, use `agent-browser` to confirm events fire correctly:

```bash
