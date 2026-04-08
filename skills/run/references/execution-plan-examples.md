# Execution Plan Examples

Examples of how to format execution plans for each classification type.

## Targeted Task Example

```
EXECUTION PLAN

Request: Visual parity check — local dev (localhost:4321) vs production (tomaskavka.dev)
Classification: Targeted Task

Steps:
1. Identify pages to compare
   - Skill: direct (read site structure)
   - Agent(s): none
2. Compare visual parity across viewports and states
   - Skill: direct
   - Agent(s): visual-parity-checker (×3 — desktop, tablet, mobile — in parallel)
   - Each agent compares: computed styles, hover/focus states, animations, JS-CSS coupling
3. Aggregate findings into a single visual parity report
   - Skill: direct
   - Agent(s): none (orchestrator consolidates)

Estimated scope: S

Adjust or approve?
```

## Full Pipeline Example

```
EXECUTION PLAN

Request: Refactor sportresort.cz — Astro migration + visual redesign + admin panel
Classification: Full Pipeline
Archetype: Website / App Refactor & Redesign (Runbook 19)

Scope (from disambiguation):
- Primary goal: Full rebuild — Astro migration, bold/sporty redesign, own backend
- Key constraints: Keep logo + Museo Sans Rounded font family
- Quality bar: Responsive, accessible (WCAG AA), Lighthouse 95+
- Unresolved: none

Pipeline:
Stage 0 — Research
  - Skill: bp-validate (landscape)
Stage 1 — Validate
  - Skills: outcome, bp-metrics, pipeline
  - Gate: Go/No-Go
Stage 2 — Architect
  - Skills: pm-discovery, de-architecture, de-brainstorm, ux-design, ds-system
  - Gate: Arch Review
Stage 3 — Build (per-feature loop)
  - Skills: pm-spec, mk-content, de-implement, de-review, qa-test
  - Key agents: frontend-developer, web-design-reviewer, visual-parity-checker
  - Gate: Launch Ready
Stage 4 — GTM
  - Skills: seo-strategy, seo-audit
  - Gate: GTM Ready
Stage 5 — Iterate
  - Skills: bi-analyze, checkpoint, retro

Each stage will present its steps individually for your approval.
First up: Workspace initialization, then Stage 0 research.

Notes:
- You can skip any individual step when presented
- Gates between stages require your explicit approval
- Skill outputs (design, architecture, content, strategy) are produced by their respective skills, not here
- Estimated total: L (multi-session project)

Adjust or approve?
```

## Resume Example

```
EXECUTION PLAN

Request: Resume MetricFlow Analytics Dashboard
Classification: Resume

Current state: Stage 3 (Build), feature "Real-Time Alerts" — de-implement in progress
Last session: 2026-03-15

Proposed next steps:
1. Continue de-implement for Real-Time Alerts
   - Agent(s): frontend-developer (if UI work remains)
2. After implementation: de-review
   - Agent(s): quality-auditor, spec-compliance, overengineering-detector (parallel)
3. After review: qa-test
   - Agent(s): functional-tester, non-functional-tester (sequential)

Adjust or approve?
```
