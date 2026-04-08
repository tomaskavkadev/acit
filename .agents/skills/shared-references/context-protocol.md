# Context Protocol

Standard for how context is passed to and from agents. Agents receive structured context documents (not conversation dumps) and produce structured reports.

## Agent Context Document

When invoking an agent, the caller prepares a context document with these fields:

```
AGENT CONTEXT

Task: <One sentence describing what the agent must accomplish>

Input Artifacts:
| Name | Path | Summary |
|------|------|---------|
| <artifact name> | <file path> | <1-2 sentence summary of what this artifact contains and why it matters> |

Constraints:
- <constraint 1 — e.g., "read-only, no file writes">
- <constraint 2 — e.g., "scope limited to files in src/auth/">
- <constraint N>

Company/Product Context:
| Section | Source | Key Points |
|---------|--------|------------|
| <section name> | company-brain / product-context | <2-3 key points relevant to this task> |

Resolution: Product Context (.acit/outcomes/<slug>/product-context/) overrides Company Brain (.acit/company-brain/) for matching sections.
(Include only sections relevant to this agent's domain — see domain mapping in company-brain-schema.md)

Relevant Knowledge:
| Source | Path | Key Lesson |
|--------|------|------------|
| <playbook or anti-pattern name> | <file path> | <1-sentence takeaway relevant to this task> |

(Omit if no relevant knowledge exists in .acit/knowledge/)

Expected Output:
<What the agent should deliver — format, content, destination>

Escalation Target:
<Who receives escalations — another agent name or "AC">
```

### Rules for Input Artifacts

- **Always provide file paths**, not file contents — let the agent read what it needs
- **Always include a summary** — the agent should know WHY each artifact is relevant before reading it
- **Never dump conversation history** — distill prior context into artifact summaries
- **Never include raw files without summaries** — a path alone forces the agent to read everything to understand relevance
- **Limit to what is needed** — 3-5 artifacts is typical. If an agent needs 10+ artifacts, the task scope may be too broad.
- **Include relevant knowledge** — before invoking any execution agent, scan
  `.acit/knowledge/playbooks/` and `.acit/knowledge/patterns/` for entries matching
  the task's domain, technology, or problem type. Include top 1-3 matches in the
  Relevant Knowledge field. If none exist, omit the field.

## Agent Report Format

When an agent completes its work, it produces a structured report:

```
AGENT REPORT

Verdict: PASS | WARN | FAIL | BLOCKED | ESCALATED
Confidence: <percentage>

Findings:
<Structured output per the agent's output_contract — findings tables, compliance matrices, test results, etc.>

Items for Escalation:
- <item 1: what is unresolved and why>
- <item 2>
(or "None" if no escalations)

Downstream Context:
<2-3 sentence summary of what the next agent or skill needs to know from this agent's work. This replaces dumping the full findings into the next agent's prompt.>

Weakest Assumption (required when Confidence < 90%):
<The single assumption most likely to be wrong. Format: "If [assumption] is wrong, then [consequence].">

Self-Sufficiency Check:
<Can the downstream agent act on this report alone? YES / NO>
<If NO: what is missing — e.g., "needs access to deployment logs", "requires AC decision on scope">
```

### Verdict Definitions

| Verdict | Meaning |
|---------|---------|
| **PASS** | All objectives met with evidence. No blocking issues found. |
| **WARN** | Objectives met but non-blocking issues found that should be addressed. |
| **FAIL** | Blocking issues found. Downstream work should not proceed without fixes. |
| **BLOCKED** | Agent could not complete its work due to missing inputs, environment issues, or dependencies. |
| **ESCALATED** | Agent hit an escalation trigger and deferred to a peer or the AC. Partial results included. |

### Confidence Scoring

| Range | Meaning |
|-------|---------|
| 90-100% | High confidence — strong evidence supports all findings |
| 70-89% | Moderate confidence — most findings well-supported, some items uncertain |
| Below 70% | Low confidence — escalation required per escalation-protocol.md |

## Anti-Patterns

| Anti-Pattern | Problem | Fix |
|---|---|---|
| **Conversation history dump** | Bloats agent context with irrelevant turns, confuses the agent | Distill into artifact summaries and a 1-sentence task description |
| **Raw file paths without summaries** | Agent wastes turns reading files to figure out relevance | Add a 1-2 sentence summary per artifact |
| **Unstructured prose report** | Downstream consumers cannot parse findings programmatically | Use the structured Agent Report format |
| **Missing escalation items** | Unresolved issues silently disappear between agents | Always include the "Items for Escalation" section, even if empty |
| **Findings without verdict** | Downstream skill does not know whether to proceed or stop | Always include a top-level verdict (PASS/WARN/FAIL/BLOCKED/ESCALATED) |
| **Omitting downstream context** | Next agent receives no summary of prior work, must re-derive everything | Always include a 2-3 sentence Downstream Context summary |
| **Missing weakest assumption** | Sub-90% confidence scores lack accountability — downstream agents cannot assess risk | When confidence < 90%, always name the single assumption most likely to be wrong |
| **No self-sufficiency check** | Downstream agent discovers missing context only after starting work, wasting turns | Always state whether the report is self-sufficient; list gaps if not |
| **Missing Company/Product Context** | Agent makes brand, strategy, or persona decisions without company context | Always include relevant Company Brain sections per the domain mapping in [company-brain-schema.md](company-brain-schema.md) |
| **Company-level context when product override exists** | Agent uses stale company defaults instead of outcome-specific decisions | Check Product Context (`.acit/outcomes/<slug>/product-context/`) first; only fall back to Company Brain if Product Context is absent for that section |

## Context Resolution Order

When preparing the Company/Product Context field for an agent context document:

1. **Check Product Context:** Read `.acit/outcomes/<slug>/product-context/<section>.md` or `brand/<section>.md`
2. **If exists:** Use Product Context content (it overrides Company Brain for this outcome)
3. **If not:** Fall back to `.acit/company-brain/<section>.md` or `.acit/company-brain/brand/<section>.md`
4. **If neither exists:** Note the gap in the context document. The agent may ask inline or proceed with documented assumptions.

**Per-file override, not all-or-nothing.** An outcome can override `personas.md` while using the Company Brain's `voice-tone.md`.

For the full Product Context schema, see [product-context-schema.md](product-context-schema.md).
For the full Company Brain schema and domain-to-section mapping, see [company-brain-schema.md](company-brain-schema.md).

## Handoff Protocol

For formal agent-to-agent and stage-to-stage transitions, use the structured handoff templates from [handoff-protocol.md](handoff-protocol.md). The 7 handoff types (Standard, QA Pass, QA Fail, Escalation, Phase Gate, Sprint/Session, Incident) extend the Agent Report format above with transition-specific fields that prevent context loss across boundaries.
