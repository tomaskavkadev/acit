# Per-Feature Build Loop — run (Stage 3)

### Per-Feature Loop

> **Parallel Tracks:** While the per-feature build loop runs on the Core Product track,
> additional tracks (Growth & Marketing Prep, Quality & Operations, Brand & Experience)
> may run in parallel. See [parallel-tracks.md](parallel-tracks.md) for details.

For each feature in the features list:

| Step | Skill | Mode | What happens |
|------|-------|------|-------------|
| 3.0 | `scale-analyzer` | Invoke | **Scale Assessment** — classify feature as XS/S/M/L/XL. Add size marker to Features List. Route per size (see routing below). |
| 3.1 | `de-brainstorm` | Invoke (if not done) | Requirements gathering for this feature |
| 3.2 | `pm-spec` | Invoke | Feature specification with FRs, ACs, release inputs |
| 3.2a | `workflow-architect` | Invoke (M/L/XL only) | **Path Mapping** — exhaustively map all system paths (happy, error, edge cases, recovery, state transitions) for this feature. Produces implementation checklist consumed by de-implement. Skipped for XS/S features. See [../../agents/workflow-architect.md](../../../agents/workflow-architect.md). |
| 3.3 | `ux-design` | Invoke (if user-facing) | Information architecture, flows, wireframes |
| 3.4 | `bi-instrumentation` | Invoke (if outcome has user behavior KPIs) | Event taxonomy, tracking spec |
| 3.5 | `ds-system` | Present (first feature only) | "Next: Design System — design tokens, component specs for brand differentiation. Recommended for user-facing outputs. Skipping means default framework styling with no brand differentiation. Proceed or skip?" If proceed: invoke `ds-system`. |
| 3.6 | `mk-content` | Invoke (if feature has user-facing content) | Write product copy: page content, headings, microcopy, CTAs, documentation text. The developer implements from finished copy, not placeholder text. |
| 3.7 | — | Pre-implementation check | If feature is user-facing: verify ux-design was completed or explicitly waived with outcome-impact justification. If feature has content: verify mk-content produced final copy. |
| 3.8 | `de-implement` | Invoke | Build the feature with atomic commits, using approved copy from mk-content |
| 3.8a | — | Visual Checkpoint (if user-facing) — **NON-SKIPPABLE** | **Per-Feature Visual Verification** — Start the dev server, navigate to the implemented feature in `agent-browser`, screenshot desktop (1440px) and mobile (375px) viewports. Compare against UX wireframes or design spec (if available) or evaluate against design-taste standards. Verify: (1) layout renders correctly, (2) all referenced assets load (fonts, images, icons — no 404s, no fallback fonts), (3) color palette matches design system tokens, (4) interactive states work (hover, focus, click). If ANY referenced asset is missing (404, broken font, missing image), this is a BLOCKING defect — fix before proceeding. If visual output does not match the design spec, loop back to 3.8 with specific findings. Skip ONLY if the feature is purely backend with zero visual output. **"Build passes" is not visual verification — open agent-browser and take screenshots.** |
| 3.9 | `de-review` | Invoke | Code review: spec compliance + quality + content accuracy |
| 3.9a | `quality-fixer` | Invoke (if de-review finds fixable issues) | **Optional auto-fix** — If de-review finds fixable issues, offer: "N findings could be auto-fixed. Run quality-fixer?" AC approval required. After quality-fixer, re-run de-review on changed files only. |
| 3.10 | `de-debug` | Invoke (if review fails) | Root cause analysis, fix — then loop to 3.9 |
| 3.11 | `qa-test` | Invoke | QA validation: automated (Lighthouse, links, build) + manual (user journey walkthrough, mobile, content quality, visual quality) |
| 3.12 | — | If QA blocks | Fix and re-test — loop to 3.8 or 3.10. If QA blocks with FIX recommendation, offer quality-fixer before re-testing (AC approval required). |

### Sequential Feature Completion

Each feature must complete steps 3.8 through 3.12 (implement → visual checkpoint → review → QA) before the next feature begins step 3.8. This prevents the failure mode where all features are built without review, and problems compound across features.

**Exception:** If two features are completely independent (no shared components, no shared styles, no shared layout), the AC may approve parallel feature execution. This approval must be explicit — never assumed.

**Rationale:** In the sportresort.cz session, 8 pages were built sequentially without any visual review. Errors in the first page (wrong colors, missing fonts, recreated logo) propagated to all subsequent pages. Per-feature completion would have caught these errors after page 1.
