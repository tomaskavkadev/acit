---
name: retro
description: >
  Use when the user wants to run a retrospective on a completed or paused outcome,
  needs to extract lessons learned into reusable playbooks, or wants to capture
  anti-patterns for future projects. Also use when the user says "what did we learn",
  "let's do a retro", or "wrap up this project". Triggers on /acit:retro <outcome-name>.
disable-model-invocation: true
argument-hint: "<outcome-name>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: core
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# retro — Outcome Retrospective

## Overview

Analyzes a completed outcome to extract lessons learned, reusable playbooks, and anti-patterns. Produces a retrospective document and updates the shared knowledge base so the AC gets smarter over time.

```
/acit:retro <outcome-name>
```

Where `<outcome-name>` matches an outcome slug (e.g., `onboarding-flow-redesign`), full directory name (e.g., `20260310-onboarding-flow-redesign`), or keyword.

## When NOT to Use

- **Project still in progress** → use `/acit:checkpoint` (retros are for completed/paused work)
- **Quick status** → use `/acit:status` (retros are deep analysis, not dashboards)
- **Pivot decision** → use `/acit:bp-pivot` (retros look back; pivots look forward)
- **No outcome workspace exists** → nothing to retrospect; create one with `/acit:outcome` first

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Load** | Autonomous | Locate outcome in `.acit/outcomes/`, read all results and metadata |
| 2 | **Evaluate** | Autonomous | Assess metrics, compare actual vs. expected outcomes |
| 3 | **Analyze** | Interactive | Guided discussion — what worked, what didn't, root causes |
| 4 | **Extract** | Autonomous | Distill playbooks and anti-patterns from findings |
| 5 | **Persist** | Autonomous | Write retrospective.md, update `.acit/knowledge/` |

---

## Phase 1: Load Outcome

**Goal:** Gather all evidence from the completed outcome workspace.

1. **Locate the outcome** — search `.acit/outcomes/` for a directory matching `<outcome-name>` by slug, full name, or keyword in metadata
2. **Read all workspace files** — metadata, pipeline definitions, domain results, any existing notes
3. **Read strategic context** — load `.acit/company-brain/priorities.md` and `.acit/company-brain/strategy.md` to understand the outcome's alignment context
4. **Summarize scope** — display to the user: outcome name, date range, original goal, key deliverables found

If no matching outcome is found, list available outcomes and ask the user to clarify.

## Phase 2: Evaluate Metrics

**Goal:** Build a factual picture of what happened before diving into analysis.

1. **Identify success criteria** — extract from outcome metadata or pipeline definition
2. **Measure actual results** — gather concrete evidence: files created, tests passing, metrics hit, deliverables shipped
3. **Gap analysis** — compare expected vs. actual for each criterion
4. **Decision review** — pull all decisions from `orchestrator-state.md` Decisions Log. For each decision that had documented assumptions and expected impact, compare against reality: "You assumed [X] — did it hold?" Present a table of assumptions vs. outcomes.
5. **AI quality assessment** — for each domain where AI agents were used, rate quality, efficiency, and reliability. Identify where AI excelled and where it struggled. See [references/retrospective-framework.md](references/retrospective-framework.md) for the AI Assessment Template.
6. **Present evaluation summary** — show the user a table of criteria (expected vs. actual vs. verdict), a decision assumption review, and AI quality ratings.

For details on structuring the evaluation, read [references/retrospective-framework.md](references/retrospective-framework.md).

## Phase 3: Analyze (Interactive)

**Goal:** Through guided discussion, uncover the real reasons behind successes and failures.

Present findings from Phase 2, then guide the user through structured reflection:

1. **What worked well** — ask the user to confirm or expand on successful aspects. Probe for the underlying reasons, not just surface observations.
2. **What didn't work** — walk through gaps and failures. For each, apply root cause analysis (see [references/retrospective-framework.md](references/retrospective-framework.md)) to get beyond symptoms.
3. **Surprises** — what was unexpected, both positive and negative?
4. **Process observations** — how did the pipeline, tools, and coordination hold up?
5. **Factor attribution** — for each key outcome (success or failure), explicitly separate contributing factors into internal (your work quality/decisions), external (market/timing/competition), and chance (unpredictable events). Apply control questions:
   - "Would this result have happened with a mediocre solution?"
   - "Was there an external factor more influential than your work?"
   - "Were you lucky, or was this predictable?"
   These don't need definitive answers — they push toward honest evaluation. A solo AC is especially vulnerable to attribution bias. See [references/retrospective-framework.md](references/retrospective-framework.md) for the Factor Attribution template.

**UX rules:**
- One topic at a time — don't dump all questions at once
- Present your observations first, then ask for the user's perspective
- Accept brief answers ("yeah that's right") or detailed expansions
- Summarize themes after every 2-3 exchanges

### Retro Format Options

The AC can choose a structured format for Phase 3. Default is guided discussion (above). Alternatives:

**Start/Stop/Continue:**
1. **Start** — What should we begin doing that we aren't? New practices, tools, approaches.
2. **Stop** — What should we stop doing? Practices that waste time or cause problems.
3. **Continue** — What is working well that we should keep? Reinforce what works.

Present each category one at a time. For each, share your observations first, then ask for the AC's perspective.
**4Ls (Liked, Learned, Lacked, Longed For):**
1. **Liked** — What went well? What brought satisfaction?
2. **Learned** — What new knowledge or skills were gained?
3. **Lacked** — What was missing? Resources, information, support?
4. **Longed For** — What do you wish had been different?
**Timeline Retro:**
Walk through the outcome chronologically, stage by stage. For each stage:
1. What happened? (facts)
2. What went well? (successes)
3. What went poorly? (challenges)
4. What would you do differently? (lessons)

Best for long-running outcomes where chronological context matters.
Ask the AC which format they prefer before starting Phase 3. If no preference, default to guided discussion.

## Phase 4: Extract Patterns

**Goal:** Distill the analysis into reusable knowledge artifacts.

Use the pattern extraction agent for this phase — read [../../agents/pattern-extraction.md](../../agents/pattern-extraction.md).

For each significant finding from Phase 3:

1. **Classify** — is this a reusable playbook (strategy that worked) or an anti-pattern (approach that failed)?
2. **Generalize** — strip outcome-specific details to create a transferable lesson. A playbook for "how we handled auth token rotation" becomes "rotating secrets in a live system."
3. **Structure** — format using the playbook or anti-pattern template (see [references/retrospective-framework.md](references/retrospective-framework.md))
4. **Cross-reference** — check `.acit/knowledge/` for existing entries that should be updated rather than duplicated

### Extraction Protocol

When extracting patterns, follow this decision tree:

1. **Is this finding transferable?** — Would someone on a different outcome benefit from knowing this?
   - No → Note in retrospective only, skip knowledge base
   - Yes → Continue to step 2

2. **Is it a success or failure?**
   - Success → Classify as **playbook**
   - Failure → Classify as **anti-pattern**
   - Ambiguous → Escalate to AC for classification

3. **Does an existing entry cover this?**
   - Check `.acit/knowledge/playbooks/` and `.acit/knowledge/patterns/`
   - If match found → **Update existing** with new evidence
   - If no match → **Create new** entry

4. **Generalize the finding:**
   - Strip outcome-specific names, dates, and details
   - Keep the strategy/approach description concrete enough to follow
   - Test: "Could someone use this without reading the retrospective?" — if no, make it more self-contained
## Phase 5: Persist

**Goal:** Write all outputs to the filesystem.

### Output Files

| File | Location | Content |
|------|----------|---------|
| `retrospective.md` | `.acit/outcomes/<outcome>/retrospective.md` | Full retrospective document |
| Playbooks | `.acit/knowledge/playbooks/<slug>.md` | One file per extracted playbook |
| Patterns | `.acit/knowledge/patterns/<slug>.md` | One file per extracted anti-pattern |

### retrospective.md Structure

For the full retrospective.md output template, read [references/retrospective-framework.md](references/retrospective-framework.md) (Retrospective Output Template section).

### Knowledge Base Updates

Before writing a new playbook or pattern file:
1. Check if `.acit/knowledge/playbooks/` and `.acit/knowledge/patterns/` exist — create them if not
2. Check for existing entries covering the same topic — update rather than duplicate
3. Each file gets a YAML frontmatter block with `source-outcome`, `date`, and `tags` for discoverability

## Constraints

- **Read-only for outcome workspace** — only adds `retrospective.md`, never modifies existing outcome files
- **Interactive Phase 3** — the retrospective discussion requires user participation; other phases are autonomous
- **Evidence-based** — every finding in the retrospective must trace to concrete evidence from the outcome workspace or user input
- **Generalizable knowledge** — playbooks and patterns must be useful beyond the specific outcome they came from. If a lesson is too specific to reuse, note it in the retrospective but skip the knowledge base entry.
- **No empty knowledge files** — only create playbook/pattern files if there is genuine, transferable insight
## Rationalization Resistance

### Iron Laws

1. **NEVER skip pattern extraction.** The retro's value is the playbooks and anti-patterns it produces for future projects.
2. **NEVER write playbooks without AC validation.** The AC confirms whether patterns are genuine and transferable.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "The project was small, there's nothing to learn" | Every project teaches something. Small projects reveal process overhead. |
| "The AC already knows what happened" | Structured reflection surfaces insights that memory misses. |
| "Playbooks from one project won't generalize" | Extract anyway. The knowledge compound loop uses them in future projects. |

### Red Flags

- "If you find yourself skipping the interactive analysis phase, STOP." → The AC's perspective is essential for honest evaluation.
- "If you find yourself writing generic lessons like 'communicate better', STOP." → Playbooks must be specific and actionable.

## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Step 5.8) |
| **Calls** | `pattern-extraction` (agent) |
| **Consumes** | `.acit/outcomes/<slug>/orchestrator-state.md`, `.acit/outcomes/<slug>/metadata.json`, all domain artifacts |
| **Produces** | `.acit/knowledge/playbooks/*.md`, `.acit/knowledge/patterns/*.md`, `.acit/outcomes/<slug>/retrospective.md` |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| No matching outcome found | Search `.acit/outcomes/` returns no match | List available outcomes; ask AC to clarify name or slug | N/A — user interaction resolves |
| Outcome workspace is empty/minimal | Directory exists but has few files | Proceed with available data; note gaps in evaluation; rely more on AC memory | Warn AC that retro will be based on limited evidence |
| AC gives very brief answers in Phase 3 | Repeated 1-2 word responses | Prompt with more specific questions; offer observations for AC to react to | Accept brief input; compensate with more autonomous analysis |
| Pattern extraction finds no transferable lessons | Phase 4 analysis yields only outcome-specific findings | Confirm with AC: "No generalizable lessons found — skip knowledge base updates?" | If AC insists patterns exist, re-analyze with AC's hints |
| Existing knowledge entry contradicts new finding | Pattern extraction finds conflicting entry | Surface both to AC; ask which is correct or if context matters | AC decides: update existing, create new with context note, or leave both |
| Metrics data unavailable for evaluation | No test results, analytics, or measurable evidence | Use qualitative assessment; note evidence gap; rely on AC's recollection | Flag in retrospective: "Evaluation limited by missing metrics data" |
## Edge Cases

| Scenario | Handling |
|----------|----------|
| Outcome was abandoned, not completed | Retro is still valuable; focus on why it was abandoned, what can be salvaged |
| Outcome has no defined success criteria | Infer criteria from goal and pipeline; note these are inferred; ask AC to validate |
| AC wants retro on an in-progress outcome | Warn: "This outcome is still active. A mid-point retro is possible but findings may change." Proceed if AC confirms |
| Multiple outcomes share learnings | Extract pattern once; cross-reference from both retrospectives |
| Knowledge base directories don't exist | Create `.acit/knowledge/playbooks/` and `.acit/knowledge/patterns/` before writing |
## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `retrospective.md` | `.acit/outcomes/<outcome>/` | This skill (Phase 5) | AC (review), future run (knowledge compound loop) |
| Playbook files | `.acit/knowledge/playbooks/<slug>.md` | Pattern extraction agent | Future run stages (knowledge compound loop) |
| Anti-pattern files | `.acit/knowledge/patterns/<slug>.md` | Pattern extraction agent | Future run stages (knowledge compound loop) |

## References

- **[pattern-extraction Prompt Template](../shared-references/agent-templates/pattern-extraction-prompt.md)** — Structured prompt template with {{placeholder}} variables

- **[Retrospective Framework](references/retrospective-framework.md)** — Evaluation structure, root cause analysis, playbook and anti-pattern templates
- **[Pattern Extraction Agent](../../agents/pattern-extraction.md)** — Agent definition for Phase 4 pattern extraction
