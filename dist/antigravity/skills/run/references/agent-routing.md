# Agent Routing Reference

When the orchestrator needs to delegate work to a specialist agent, consult this reference to select the right agent. Skills and agents are different mechanisms: a skill (invoked with the `Skill` tool or `/acit:<name>`) teaches a workflow; an agent (spawned with the `Agent` tool and a `subagent_type`) executes a focused task autonomously. Take `subagent_type` values from the tables below, because a skill name passed as `subagent_type` fails.

---

## Routing by Task Category

### Browser / Visual / UI Verification

| Task | Agent | When to use |
|------|-------|-------------|
| Visual parity between two environments (prod vs dev, before vs after refactor) | `visual-parity-checker` | Comparing computed styles, pixel-level CSS differences, detecting visual regressions |
| Functional UI testing (forms, flows, clicks, navigation) | `functional-tester` | Executing test scenarios through real browser interactions, evidence-backed pass/fail |
| Non-functional web testing (performance, accessibility, security) | `non-functional-tester` | Lighthouse audits, WCAG checks, security scans via browser |
| UX heuristic evaluation of implemented UI | `usability-reviewer` | Nielsen heuristic review, WCAG compliance, interaction pattern evaluation |
| Design quality and anti-AI-slop review | `web-design-reviewer` | Visual taste audit, design spec fidelity, guideline compliance |
| Frontend implementation (building UI) | `frontend-developer` | Writing components, layouts, styling, interactive elements |

All six agents above have `agent-browser` CLI access via Bash. They know the `agent-browser` commands (open, snapshot, click, fill, screenshot, etc.) and will use them when the task requires browser interaction.

> **Common mistake:** `agent-browser` is a **skill** (`acit:agent-browser`), not an agent, so it does not work as a `subagent_type`. Pick the specialist agent from the table above; those agents call the `agent-browser` CLI themselves.

### Code Quality / Review

| Task | Agent | When to use |
|------|-------|-------------|
| Code quality audit (readability, maintainability, performance) | `quality-auditor` | Structured code review with evidence-backed findings |
| Spec compliance check | `spec-compliance` | Line-by-line requirement vs implementation matching |
| Overengineering detection | `overengineering-detector` | Finding unnecessary abstractions, premature configurability |
| Error handling review | `error-handling-reviewer` | Tracing throw-to-catch paths, user-facing error impact |
| UX implementation audit (states, a11y, styling consistency) | `ux-consistency-checker` | Verifying design intent matches code reality |
| Dependency audit (licenses, security, necessity) | `dependency-auditor` | Evaluating every import for justification |
| Auto-fix lint/format/build/test failures | `quality-fixer` | Iterative fix loops for CI failures |

### Research / Analysis

| Task | Agent | When to use |
|------|-------|-------------|
| Market sizing and trends | `market-researcher` | TAM/SAM/SOM, quantified market evidence |
| Competitor landscape mapping | `competitor-analyst` | Positioning maps, moat analysis, vulnerability mapping |
| Competitor marketing analysis | `competitor-marketing-analyst` | Competitor messaging, channels, content strategy |
| Competitor SEO analysis | `competitor-seo-analyst` | Competitor keyword strategy, backlink profiles |
| ICP and persona building | `icp-researcher` | Evidence-based personas from real user voices |
| User research design | `research-designer` | Interview scripts, surveys, usability test design |
| Technology evaluation | `stack-researcher` | Tech stack comparison with concrete tradeoffs |
| Keyword and topic research | `keyword-researcher` | Topic clusters, search intent mapping |
| GEO / AI search optimization | `geo-researcher` | How AI engines discover and cite content |
| Marketing channel evaluation | `channel-researcher` | Channel-by-channel ROI analysis |

### Architecture / Infrastructure

| Task | Agent | When to use |
|------|-------|-------------|
| Infrastructure planning | `infrastructure-planner` | Scale-appropriate infra design with cost awareness |
| CI/CD pipeline setup | `cicd-agent` | Build pipelines, deployment automation |
| Container optimization | `container-agent` | Dockerfile, image size, runtime security |
| Infrastructure as Code | `iac-agent` | Terraform/Pulumi/CloudFormation setup |
| Monitoring and observability | `monitoring-agent` | Alerting, dashboards, health checks |

### Debugging / Diagnosis

| Task | Agent | When to use |
|------|-------|-------------|
| Evidence collection (symptoms, logs) | `investigator` | Gathering facts before diagnosis |
| Hypothesis testing | `hypothesis-verifier` | ACH-based disproval of bug hypotheses |
| Root cause analysis | `root-cause-analyst` | Tracing from symptom to true root cause |
| Solution design with tradeoffs | `solution-designer` | 2-3 fix options with tradeoff analysis |

### Strategy / Business

| Task | Agent | When to use |
|------|-------|-------------|
| Strategy alignment check | `strategy-alignment` | Challenging assumptions, portfolio fit |
| Risk assessment | `risk-assessment` | What could go wrong, mitigation paths |
| Domain necessity evaluation | `domain-assessor` | Whether each pipeline domain is needed |
| Pipeline optimization | `pipeline-optimizer` | Critical path, parallelism, dependency reduction |
| Scale/size classification | `scale-analyzer` | T-shirt sizing features for routing |

### Content / Design

| Task | Agent | When to use |
|------|-------|-------------|
| Content strategy | `content-strategist` | Editorial planning, audience empathy |
| Editorial review and proofreading | `content-editor` | Style guide compliance, tone consistency, factual verification |
| Visual design review (design specs) | `ui-reviewer` | Brand compliance, spacing audit, visual hierarchy, state completeness |
| CMS content model design | `cms-architect` | Content type design, editorial workflows, migration planning |
| Design system consistency | `design-consistency-auditor` | Token contracts, contrast ratios, scale coherence |
| SEO technical audit | `technical-seo-auditor` | Crawlability, indexation, site infrastructure |

### Project Management / Estimation

| Task | Agent | When to use |
|------|-------|-------------|
| Scope breakdown and estimation | `estimation-analyst` | WBS decomposition, three-point estimation, risk flags |

### Accessibility

| Task | Agent | When to use |
|------|-------|-------------|
| Deep WCAG audit (keyboard, screen reader, ARIA) | `a11y-specialist` | Manual accessibility testing beyond automated scanning |

### Legal / Contracts

| Task | Agent | When to use |
|------|-------|-------------|
| Contract risk analysis | `contract-reviewer` | Clause-by-clause review, missing provisions, IP risk |

### Incident Response

| Task | Agent | When to use |
|------|-------|-------------|
| Incident coordination and postmortem | `incident-commander` | Severity classification, response coordination, blameless 5-whys |

### Reporting / Tracking

| Task | Agent | When to use |
|------|-------|-------------|
| Progress aggregation | `progress-aggregator` | Cross-domain fact-first progress tracking |
| Metric evaluation | `metric-evaluator` | Verdict on acceptance criteria metrics |
| Pattern extraction from completed work | `pattern-extraction` | Reusable strategies and anti-patterns from retros |

### Planning / Architecture

| Task | Agent | When to use |
|------|-------|-------------|
| Exhaustive system path mapping | `workflow-architect` | Before implementation of M/L/XL features — maps happy paths, error paths, edge cases, recovery workflows, state transitions |

### Routing

| Task | Agent | When to use |
|------|-------|-------------|
| Failed agent backup routing | `fallback-router` | Any agent produced FAIL/BLOCKED/ESCALATED verdict, need to determine backup |

---

## Quick Decision Tree

```
Task involves a browser?
├── Comparing two environments visually → visual-parity-checker
├── Testing user flows / forms / navigation → functional-tester
├── Performance / accessibility / security scan → non-functional-tester
├── Evaluating UX quality of implemented page → usability-reviewer
├── Reviewing design quality / anti-AI-slop → web-design-reviewer
└── Building / implementing frontend code → frontend-developer

Task involves code review?
├── General quality → quality-auditor
├── Spec vs implementation → spec-compliance
├── Too much abstraction → overengineering-detector
├── Error paths → error-handling-reviewer
├── UX states / a11y in code → ux-consistency-checker
├── Dependencies → dependency-auditor
└── Auto-fixing failures → quality-fixer

Task involves research?
├── Market data → market-researcher
├── Competitors → competitor-analyst (or -marketing-analyst, -seo-analyst)
├── Users/personas → icp-researcher
├── Technology → stack-researcher
└── Keywords/SEO → keyword-researcher

Task involves debugging?
├── Gathering evidence → investigator
├── Testing hypotheses → hypothesis-verifier
├── Finding root cause → root-cause-analyst
└── Designing fix → solution-designer

Task involves failed agent routing?
└── Agent produced FAIL/BLOCKED/ESCALATED → fallback-router

Task involves pre-implementation planning?
└── Map all system paths before coding → workflow-architect
```

---

## Parallel Agent Patterns

When multiple independent aspects need checking, spawn agents in parallel:

- **Visual comparison across viewports:** Spawn one `visual-parity-checker` per viewport group (desktop, tablet, mobile) — each can run independently.
- **Code review:** Spawn `quality-auditor`, `spec-compliance`, and `overengineering-detector` in parallel — they examine different aspects.
- **Competitor research:** Spawn `competitor-analyst`, `competitor-marketing-analyst`, and `competitor-seo-analyst` in parallel.
- **Ops setup:** Spawn `cicd-agent`, `container-agent`, `iac-agent`, `monitoring-agent` in parallel.

When agents have dependencies, run sequentially:
- `investigator` → `hypothesis-verifier` → `root-cause-analyst` → `solution-designer`
- `market-researcher` + `competitor-analyst` → `strategy-alignment`

---

## Fallback Routing

When an agent fails (FAIL, BLOCKED, or ESCALATED verdict), the orchestrator consults this fallback routing matrix to determine backup agents. The `fallback-router` agent ([../../agents/fallback-router.md](../../../agents/fallback-router.md)) can automate this decision.

### Fallback Routing Matrix

| Task Category | Primary Agent | Backup Agent | Tertiary / Escalation |
|---------------|---------------|--------------|----------------------|
| Visual parity | `visual-parity-checker` | `usability-reviewer` | AC |
| Functional UI testing | `functional-tester` | `usability-reviewer` | AC |
| Non-functional testing | `non-functional-tester` | `functional-tester` | AC |
| UX evaluation | `usability-reviewer` | `web-design-reviewer` | AC |
| Design review | `web-design-reviewer` | `design-consistency-auditor` | AC |
| Frontend implementation | `frontend-developer` | — (manual) | AC |
| Code quality | `quality-auditor` | `overengineering-detector` | AC |
| Spec compliance | `spec-compliance` | `quality-auditor` | AC |
| Overengineering check | `overengineering-detector` | `quality-auditor` | AC |
| Error handling | `error-handling-reviewer` | `quality-auditor` | AC |
| UX consistency | `ux-consistency-checker` | `usability-reviewer` | AC |
| Dependency audit | `dependency-auditor` | `quality-auditor` | AC |
| Auto-fix | `quality-fixer` | — (manual fix) | AC |
| Market research | `market-researcher` | `competitor-analyst` | AC |
| Competitor analysis | `competitor-analyst` | `market-researcher` | AC |
| Competitor marketing | `competitor-marketing-analyst` | `channel-researcher` | AC |
| Competitor SEO | `competitor-seo-analyst` | `technical-seo-auditor` | AC |
| ICP research | `icp-researcher` | `market-researcher` | AC |
| User research design | `research-designer` | `icp-researcher` | AC |
| Technology evaluation | `stack-researcher` | `infrastructure-planner` | AC |
| Keyword research | `keyword-researcher` | `technical-seo-auditor` | AC |
| GEO research | `geo-researcher` | `keyword-researcher` | AC |
| Channel evaluation | `channel-researcher` | `content-strategist` | AC |
| Evidence collection | `investigator` | `hypothesis-verifier` | AC |
| Hypothesis testing | `hypothesis-verifier` | `root-cause-analyst` | AC |
| Root cause analysis | `root-cause-analyst` | `solution-designer` | AC |
| Solution design | `solution-designer` | — (AC designs) | AC |
| Strategy alignment | `strategy-alignment` | `risk-assessment` | AC |
| Risk assessment | `risk-assessment` | `strategy-alignment` | AC |
| Domain assessment | `domain-assessor` | `pipeline-optimizer` | AC |
| Pipeline optimization | `pipeline-optimizer` | `domain-assessor` | AC |
| Scale classification | `scale-analyzer` | — (AC classifies) | AC |
| Progress tracking | `progress-aggregator` | `metric-evaluator` | AC |
| Metric evaluation | `metric-evaluator` | `progress-aggregator` | AC |
| Pattern extraction | `pattern-extraction` | — (AC extracts) | AC |
| Content strategy | `content-strategist` | `channel-researcher` | AC |
| Design consistency | `design-consistency-auditor` | `web-design-reviewer` | AC |
| Technical SEO | `technical-seo-auditor` | `keyword-researcher` | AC |
| Infrastructure planning | `infrastructure-planner` | `cicd-agent` | AC |
| CI/CD setup | `cicd-agent` | `infrastructure-planner` | AC |
| Container optimization | `container-agent` | `cicd-agent` | AC |
| IaC setup | `iac-agent` | `infrastructure-planner` | AC |
| Monitoring setup | `monitoring-agent` | `cicd-agent` | AC |
| System path mapping | `workflow-architect` | `risk-assessment` | AC |
| Scope estimation | `estimation-analyst` | `scale-analyzer` | AC |
| Editorial review | `content-editor` | `content-strategist` | AC |
| Visual design review | `ui-reviewer` | `web-design-reviewer` | AC |
| Accessibility audit | `a11y-specialist` | `non-functional-tester` | AC |
| Contract review | `contract-reviewer` | — (legal counsel) | AC |
| Incident response | `incident-commander` | `root-cause-analyst` | AC |
| CMS architecture | `cms-architect` | `content-strategist` | AC |
| Failed agent routing | `fallback-router` | — (AC routes) | AC |

### Fallback Activation Conditions

A backup agent is activated when ALL of these conditions are met:

1. The primary agent's verdict is FAIL, BLOCKED, or ESCALATED
2. The failure falls within the backup agent's expertise scope
3. The retry chain depth has not exceeded the maximum (default: 3)
4. The backup agent has not already been tried on this task

### Fallback Context Protocol

The backup agent receives:

1. The **original Agent Context Document** (task, input artifacts, constraints) — unchanged
2. The **failed agent's AGENT REPORT** (full findings, escalation items, downstream context)
3. A **Standard Handoff** (from [handoff-protocol.md](../../shared-references/handoff-protocol.md)) summarizing what was attempted and why it failed

This ensures the backup has full context without re-deriving what the primary already discovered.

### Maximum Retry Chain Depth

Default maximum: **3 agents** in a chain (primary → backup → tertiary). After 3 failures on the same task, escalate to AC regardless of remaining backup options. The `fallback-router` agent enforces this limit.

Override: The AC can increase the limit for specific tasks by setting `max_retry_depth` in the fallback-router's context document.

### Fallback Router Agent

For automated fallback routing, use the `fallback-router` agent ([../../agents/fallback-router.md](../../../agents/fallback-router.md)). The orchestrator can invoke this agent when any agent produces a non-PASS verdict to get a structured routing decision. The fallback-router does not execute the backup — it only recommends which agent to try next. The orchestrator spawns the recommended agent.
