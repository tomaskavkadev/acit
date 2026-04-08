# Token Budget — Size Targets & Extraction Rules

Context rot means the model's attention degrades with token count. Heavy inline content should be lazy-loaded via references. This document defines size targets and extraction rules for all SKILL.md files.

---

## Line Count Targets

| Skill Type | Target | Hard Ceiling |
|---|---|---|
| **Standard skills** | <200 lines | 300 lines |
| **Orchestrator skills** (run, pipeline, outcome, checkpoint, context, retro, status, triage) | <300 lines | 300 lines |

No skill should exceed 300 lines after extraction.

---

## What MUST Stay Inline

These sections are always loaded when the skill triggers, so they must be inline:

- Frontmatter (5-8 lines)
- Overview (2-3 sentences)
- When NOT to Use (3-5 items)
- Workflow table (5-10 rows)
- Constraints (3-8 items)
- Rationalization Resistance (Iron Laws + table + Red Flags)
- Integration map (4 rows)
- Session Artifacts table
- References section (links only)

---

## What to Extract When Heavy

| Content Type | Inline Threshold | Extract To |
|---|---|---|
| Detailed phase procedures | >10 lines per phase | `references/<phase-name>-details.md` |
| Error recovery tables | >8 rows | `references/error-recovery.md` |
| Edge case tables | >6 rows | `references/edge-cases.md` |
| Worked examples | Always extract | `references/<topic>-example.md` |
| Scale-based routing tables | >8 rows | `references/routing-rules.md` |
| Large decision matrices | >6 rows | `references/<topic>-matrix.md` |
| Report format templates | >15 lines | `references/report-format.md` |

Replace extracted content with a one-line reference link:
```markdown
See [references/error-recovery.md](references/error-recovery.md) for the full error recovery table.
```

---

## Reference Naming Convention

- Use **kebab-case**: `error-recovery.md` not `errors.md`
- Be **descriptive**: `phase-3-routing.md` not `routing.md`
- Group by **topic**: `phase-3-scale-rules.md`, `phase-3-build-loop.md`
- Standard names: `error-recovery.md`, `edge-cases.md`, `report-format.md`

---

## Current State Assessment

### RED — Urgent Extraction Needed (>300 lines standard, >400 lines orchestrator)

| Skill | Lines | Type | Priority |
|---|---|---|---|
| run | 477 | orchestrator | P1 — heaviest skill |
| qa-test | 403 | standard | P2 |
| pm-discovery | 395 | standard | P3 |
| pm-spec | 376 | standard | P4 |
| ur-research | 369 | standard | P5 |
| de-review | 367 | standard | P6 |
| ux-design | 366 | standard | P7 |
| ds-system | 365 | standard | P8 |
| bi-instrumentation | 332 | standard | P9 |
| bp-validate | 328 | standard | P10 |
| seo-strategy | 322 | standard | P11 |
| de-debug | 317 | standard | P12 |
| fn-track | 314 | standard | P13 |
| bi-analyze | 302 | standard | P14 |

### YELLOW — Needs Selective Extraction (201-300 standard, 301-400 orchestrator)

| Skill | Lines | Notes |
|---|---|---|
| pr-map | 290 | Extract error recovery + edge cases if >6 rows |
| pr-automate | 261 | Extract if error/edge tables heavy |
| pb-strategy | 260 | Extract if error/edge tables heavy |
| de-architecture | 253 | Extract if error/edge tables heavy |
| bp-pivot | 253 | Extract if error/edge tables heavy |
| outcome | 251 | orchestrator — within budget |
| lc-check | 251 | Extract error/edge tables |
| mk-email | 248 | Extract if heavy |
| fn-model | 248 | Extract if heavy |
| mk-strategy | 247 | Extract if heavy |
| ops-deploy | 242 | Extract if heavy |
| seo-audit | 237 | Extract if heavy |
| an-experiment | 237 | Extract if heavy |
| sl-outreach | 235 | Extract if heavy |
| retro | 232 | orchestrator — within budget |
| bp-metrics | 224 | Extract if heavy |
| status | 223 | orchestrator — within budget |
| lc-privacy | 222 | Extract if heavy |
| cs-onboard | 220 | Extract if heavy |
| mk-content | 215 | Extract if heavy |
| cs-feedback | 212 | Extract if heavy |
| context | 211 | orchestrator — within budget |
| de-diagnose | 201 | Borderline — extract if adding new sections pushes over |
| de-implement | 200 | Borderline |

### GREEN — Within Budget (<200 lines standard, <300 lines orchestrator)

| Skill | Lines |
|---|---|
| sl-funnel | 193 |
| ops-setup | 193 |
| pr-document | 189 |
| an-analyze | 183 |
| pb-post | 177 |
| ops-monitor | 162 |
| pipeline | 160 |
| triage | 155 |
| de-brainstorm | 154 |
| tool-agent-browser | 134 |
| checkpoint | 134 |
| de-continue-implement | 119 |

---

## Extraction Priority

1. **run** (477 → target <300) — extract error recovery, edge cases, experience review, close-out
2. **qa-test** (403) — extract test procedures, error recovery, edge cases
3. **pm-discovery** (395) — extract detailed phase procedures, error recovery
4. **pm-spec** (376) — extract phase details, error recovery
5. **ur-research** (369) — extract phase procedures, synthesis templates
6. **de-review** (367) — extract report format, error recovery
7. **ux-design** (366) — extract phase procedures, error recovery
8. **ds-system** (365) — extract phase procedures, token generation details
9. **bi-instrumentation** (332) — extract phase details, error recovery
10. **bp-validate** (328) — extract research methods, error recovery
11. **seo-strategy** (322) — extract phase outputs, error recovery
12. **de-debug** (317) — extract evidence strategies, error recovery
13. **fn-track** (314) — extract step details, variance analysis
14. **bi-analyze** (302) — extract analysis templates, error recovery
