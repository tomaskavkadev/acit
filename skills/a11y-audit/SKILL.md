---
name: a11y-audit
description: >
  Use when the user needs a dedicated WCAG accessibility audit, keyboard navigation
  testing, or screen reader compatibility review. Also use when the user says "check
  accessibility", "run an a11y audit", or "are we WCAG compliant".
  Triggers on /acit:a11y-audit <target>.
disable-model-invocation: true
argument-hint: "<target>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: a11y
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# a11y-audit — Accessibility Audit

## Overview

Performs deep WCAG accessibility audits that go beyond automated scanning. Combines automated tools (axe, pa11y, Lighthouse) with manual testing: keyboard navigation, screen reader compatibility, focus management, ARIA semantics, and cognitive accessibility. Every finding cites a specific WCAG success criterion.

## When NOT to Use

- **Quick a11y check as part of QA** → use `/acit:qa-test` (includes automated a11y in non-functional testing)
- **Code quality review** → use `/acit:de-review` (code review, not a11y-specific)
- **UX design review** → use `/acit:ux-design` (design-level accessibility, not implementation audit)
- **Fix accessibility issues** → use `/acit:de-implement` (this skill audits, it doesn't fix)

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load Context** | Autonomous | Read implemented code, WCAG target, existing a11y findings |
| 2 | **Audit Criteria** | Interactive | AC approves WCAG level, scope, assistive tech targets |
| 3 | **Automated Scan** | Autonomous | Run axe-core, pa11y, Lighthouse accessibility audit |
| 4 | **Manual Testing** | Autonomous | Agent: `a11y-specialist` — keyboard, screen reader, focus, ARIA |
| 5 | **Remediation Plan** | Autonomous | Prioritized findings with WCAG criterion citations |
| 6 | **Audit Report** | Interactive | AC reviews findings and remediation priorities |

## Phase Details

### Phase 1 — Load Context

1. Read implemented code for target pages/components
2. Read UX design spec if available (for intended focus order, interaction patterns)
3. Read existing a11y findings from `qa-test` if available (avoid duplicate scanning)
4. Identify all user-facing pages and interactive components in scope

### Phase 2 — Audit Criteria

Present to AC for approval:

1. **WCAG level** — AA (default) or AAA
2. **Scope** — which pages/components to audit (all user-facing, or specific subset)
3. **Assistive tech targets** — keyboard-only, screen reader (VoiceOver/NVDA), switch access
4. **Priority areas** — any known problem areas to focus on
5. **Exclusions** — third-party content, legacy pages, etc.

### Phase 3 — Automated Scan

1. Run axe-core or pa11y against all in-scope pages
2. Run Lighthouse accessibility audit
3. Capture violation counts by severity and WCAG criterion
4. Deduplicate findings from different tools
5. If automated tools cannot run, fall back to code-level analysis in Phase 4

### Phase 4 — Manual Testing

**Agent:** [a11y-specialist](../../agents/a11y-specialist.md)

Prepare context document per [../shared-references/context-protocol.md](../shared-references/context-protocol.md) including:
- Target pages and components
- WCAG level target
- Automated scan results from Phase 3 (if available)
- Assistive tech targets

The agent performs: keyboard navigation, focus management, ARIA audit, color contrast, form accessibility, document structure, image/media audit, motion/animation check.

### Phase 5 — Remediation Plan

Compile all findings (automated + manual) into prioritized plan:

1. **CRITICAL** — blocks access for users with disabilities (must fix before launch)
2. **HIGH** — significant barrier, workaround may exist (fix in current sprint)
3. **MEDIUM** — inconvenience, not blocking (fix in next sprint)
4. **LOW** — minor improvement, aspirational (backlog)

Each finding includes: WCAG criterion, element affected, measured value vs threshold, code suggestion.

### Phase 6 — Audit Report

Present to AC:

- WCAG compliance matrix (criterion by criterion)
- Summary: X% of criteria passing, Y CRITICAL findings, Z HIGH findings
- Top 5 priority fixes with estimated effort
- Recommended next: hand off CRITICAL fixes to `de-implement`

## Workflow Protocol

- Announce each completed phase before starting the next one
- Phase 3 (automated scan) may be skipped if recent `qa-test` results exist — present skip impact
- Never skip Phase 4 (manual testing) — this is the core value of this skill over `qa-test`
- End with audit report and recommended next command(s)
- Reference [../shared-references/workflow-protocol.md](../shared-references/workflow-protocol.md)

## Constraints

1. **Read-only** — audits and reports; never modifies source code
2. **WCAG criterion citation** — every finding must cite the specific WCAG success criterion
3. **Measurable results** — every finding includes measured value and threshold, not subjective assessment
4. **Manual testing required** — automated scans catch 30-40% of issues; manual testing is not optional
5. **Evidence-based** — every PASS requires evidence of how it was verified

## Rationalization Resistance

### Iron Laws

1. **NEVER skip manual testing** even if automated scans show zero violations. Automated tools miss keyboard traps, focus order issues, and ARIA misuse.
2. **NEVER mark PASS without evidence.** "No violations found" requires citing the tool run and its output.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Automated scan found no issues, we're compliant" | Automated tools catch <40% of WCAG issues. Manual testing is mandatory. |
| "Accessibility can be added later" | Retrofitting accessibility is 10x harder than building it in. |
| "This is an internal tool, a11y doesn't apply" | Internal tools are used by people with disabilities too. |

### Red Flags

- "If you find yourself fixing code instead of auditing, STOP." → This skill reports; `de-implement` fixes.
- "If you find yourself skipping keyboard testing, STOP." → Keyboard access is the foundation of all assistive tech.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run`, `qa-test` (for deeper audit), `de-review` |
| **Calls** | — |
| **Consumes** | Implemented code, `ux-design` spec, `qa-test` non-functional results |
| **Produces** | A11y audit report, WCAG compliance matrix, remediation plan |

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| A11y audit report | `.acit/outcomes/<slug>/a11y-audit.md` | Phase 6 | `de-implement`, `de-review`, AC |
| WCAG compliance matrix | Embedded in audit report | Phase 5 | AC, `checkpoint` |
| Remediation plan | Embedded in audit report | Phase 5 | `de-implement` |

## References

- **[A11y Specialist Agent](../../agents/a11y-specialist.md)** — Deep manual WCAG testing
- **[Workflow Protocol](../shared-references/workflow-protocol.md)** — Phase transition contracts and completion format
- **[Context Protocol](../shared-references/context-protocol.md)** — Agent context document structure
- **[Escalation Protocol](../shared-references/escalation-protocol.md)** — When to escalate to AC
