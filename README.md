<p align="center">
  <img src=".github/hero.png" alt="ACIT CC Plugin — Autonomous Contributor Toolkit" />
</p>

<p align="center">
  <img src="https://img.shields.io/badge/skills-72-blue" alt="72 Skills" />
  <img src="https://img.shields.io/badge/domains-23-green" alt="23 Domains" />
  <img src="https://img.shields.io/badge/agents-53-purple" alt="53 Agents" />
  <img src="https://img.shields.io/badge/pipeline_stages-6-orange" alt="6 Pipeline Stages" />
  <img src="https://img.shields.io/badge/license-MIT-yellow" alt="MIT License" />
</p>

# 72 skills. 23 domains. One person.

ACIT is the execution layer for [Autonomous Contributors](https://autonomouscontributor.com). A plugin for [Claude Code](https://github.com/anthropics/claude-code), Codex CLI and Antigravity CLI that turns the AC philosophy into practice — orchestrating skills and agents from idea to production.

---

## Quick Start

```bash
git clone https://github.com/tomaskavkadev/acit.git
bash acit/install.sh            # Claude Code, Codex CLI and Antigravity CLI, whichever are installed
```

Or per host, without a checkout:

```bash
claude plugin marketplace add tomaskavkadev/cc-marketplace && claude plugin install acit@tomaskavkadev
codex plugin marketplace add tomaskavkadev/cc-marketplace && codex plugin add acit@tomaskavkadev   # + copy the subagents, trust the hooks
agy plugin install https://github.com/tomaskavkadev/acit/tree/main/dist/antigravity
```

Full instructions, host differences and the model-tier mapping: [INSTALL.md](INSTALL.md).

```
> /acit:run
→ What outcome do you want to achieve?
> Launch a usage analytics dashboard for our SaaS product

⟐ Triaging scope... classified as M (medium)
⟐ Assessing domains: bp, de, bi, ux, ops, qa, mk

→ Pipeline designed — 4 stages, 12 tasks
  Stage 1: Research — bp:validate, bi:instrumentation
  Stage 2: Architect — de:architecture, ux:design
  Stage 3: Build — de:implement, qa:test, ops:setup
  Stage 4: Launch — mk:strategy, bi:analyze

✓ Outcome defined. Awaiting approval to begin.
```

## Capabilities

- **End-to-End Orchestration** — from idea validation through architecture, build, go-to-market, and iteration — a single pipeline that coordinates skills and agents across every stage
- **Domain Breadth** — 23 domains covering development, business planning, marketing, operations, analytics, design, sales, legal, finance, content, security, HR, account management, and more
- **Human-in-the-Loop** — quality gates at every critical decision point; the AC proposes, reviews, and approves — AI executes
- **Resumable Workflows** — persistent state across sessions; interrupt work, come back tomorrow, pick up exactly where you left off
- **Parallel Build Tracks** — Stage 3 runs up to 4 concurrent tracks (Core Product, Growth & Marketing Prep, Quality & Operations, Brand & Experience), compressing timeline without sacrificing quality
- **Structured Handoffs** — 7 handoff templates (standard, QA pass/fail, escalation, phase gate, sprint/session, incident) ensure zero context loss between agents and stages
- **Exhaustive Path Mapping** — the Workflow Architect agent maps every happy path, error path, edge case, and recovery workflow before implementation begins on M/L/XL features

## Pipeline

Six stages from idea to iteration. [19 project-type runbooks](skills/pipeline/references/runbooks.md) provide pre-configured pipeline templates (SaaS, mobile app, API platform, e-commerce, and more) as starting baselines for domain selection and task breakdown.

| Stage | Name | Description | Skills |
|:-----:|------|-------------|--------|
| 01 | **Research** | Validate the idea against market data, competitors, and company context | Market research, ICP definition, competitor analysis, value proposition design |
| 02 | **Validate** | Define measurable outcomes with acceptance criteria and KPIs | Business metrics, financial modeling, risk assessment, strategy alignment |
| 03 | **Architect** | Design the technical solution with ADRs, stack selection, and infrastructure planning | Architecture decisions, tech stack research, project scaffolding, infrastructure design |
| 04 | **Build** | Implement, review, test, and deploy with structured quality gates; [4 parallel tracks](skills/run/references/parallel-tracks.md) compress timeline | Feature implementation, code review, QA testing, CI/CD setup, deployment |
| 05 | **GTM** | Launch with marketing strategy, content, SEO, and sales enablement | Marketing strategy, content creation, SEO optimization, email campaigns, sales funnels |
| 06 | **Iterate** | Measure results, run retrospectives, extract patterns, and feed learnings back | Analytics, experimentation, checkpoint reports, retrospectives, pivot analysis |

## Orchestration

Every skill follows the same interaction model.

1. **Propose-Approve-Execute-Verify** — AI proposes, the AC approves, agents execute, results are verified against acceptance criteria
2. **Persistent State** — outcomes, progress, and decisions are stored durably; sessions can be interrupted and resumed without losing context
3. **Atomic Task Decomposition** — complex outcomes are broken into discrete, independently executable tasks with clear inputs, outputs, and completion criteria
4. **Quality Gates** — automated checkpoints between pipeline stages verify code review, spec compliance, test coverage, and acceptance criteria before progression
5. **Evidence-Based Decisions** — every recommendation is backed by data — market research, competitor analysis, metrics, or test results
6. **Cross-Domain Coordination** — skills from different domains collaborate within a single pipeline; development informs marketing, analytics feeds back to product
7. **Structured Handoff Protocol** — [7 handoff templates](skills/shared-references/handoff-protocol.md) (standard, QA pass/fail, escalation, phase gate, sprint/session, incident) standardize context transfer between agents and stages
8. **Parallel Build Tracks** — [4 concurrent tracks](skills/run/references/parallel-tracks.md) during Stage 3 compress timeline by running growth, quality, and brand work alongside core product build
9. **Failure Recovery** — the fallback-router agent prevents infinite retry loops by analyzing failures and routing to backup agents or escalating to the AC

## Skill Catalog

72 skills across 23 domains.

Each skill follows a consistent structure: trigger-based descriptions, "When NOT to Use" routing, Core rules (with reasons + Excuse|Reality tables + Red Flags), Integration maps, and behavioral evals. See [skills/shared-references/skill-template.md](skills/shared-references/skill-template.md) for the canonical template.

<details>
<summary><strong>Autonomous Contributor (ac)</strong> — 8 skills</summary>

Core orchestration — outcomes, pipelines, checkpoints, context, retrospectives, status, and triage.

| Skill | Description |
|-------|-------------|
| `/acit:run` | End-to-end project orchestrator from idea to iteration |
| `/acit:outcome` | Define measurable business outcomes with acceptance criteria |
| `/acit:pipeline` | Design multi-stage execution pipelines across domains |
| `/acit:checkpoint` | Aggregate progress and generate checkpoint reports |
| `/acit:retro` | Run structured retrospectives and extract lessons learned |
| `/acit:status` | Read-only dashboard of all active outcomes |
| `/acit:triage` | Quick-path skill for small tasks with minimal overhead |
| `/acit:context` | Initialize and maintain the Company Brain for strategic alignment |

</details>

<details>
<summary><strong>Development (de)</strong> — 11 skills</summary>

Architecture, codebase analysis, implementation, debugging, code review, test generation, verification, and diagnostics.

| Skill | Description |
|-------|-------------|
| `/acit:de-architecture` | Interactive architecture design with ADRs and stack selection |
| `/acit:de-brainstorm` | Requirements brainstorming with intelligent codebase analysis |
| `/acit:de-map-codebase` | Brownfield codebase mapping — architecture, patterns, integration points, concerns |
| `/acit:de-implement` | Implement features from brainstormed requirements |
| `/acit:de-continue-implement` | Resume interrupted implementation sessions |
| `/acit:de-review` | Six-stage structured code review pipeline |
| `/acit:de-test` | Test generation and coverage improvement with plan-first workflow |
| `/acit:de-verify` | Completion verification gate — checks every task against deliverables on disk with browser verification |
| `/acit:de-debug` | Scientific debugging with hypothesis-driven root cause analysis |
| `/acit:de-diagnose` | Three-agent diagnosis for complex bugs |
| `/acit:code-intel` | Grep-first code navigation with frugal search rules; Serena for symbol edits |

</details>

<details>
<summary><strong>Business Planning (bp)</strong> — 3 skills</summary>

Market validation, KPI definition, and pivot analysis.

| Skill | Description |
|-------|-------------|
| `/acit:bp-validate` | Validate ideas through market research and competitor analysis |
| `/acit:bp-metrics` | Define KPIs with targets and tracking frameworks |
| `/acit:bp-pivot` | Analyze metrics to identify pivot opportunities |

</details>

<details>
<summary><strong>Product Management (pm)</strong> — 4 skills</summary>

Problem framing, discovery, feature specification, scoping, and sprint management.

| Skill | Description |
|-------|-------------|
| `/acit:pm-discovery` | Product framing before solutioning with initiative briefs |
| `/acit:pm-spec` | Feature specification with scope, requirements, and acceptance criteria |
| `/acit:pm-scope` | Project scoping with WBS, three-point estimation, and change request evaluation |
| `/acit:pm-manage` | Sprint planning, RAID management, status reporting, and milestone tracking |

</details>

<details>
<summary><strong>Marketing (mk)</strong> — 4 skills</summary>

Go-to-market strategy, content creation, email campaigns, and distribution.

| Skill | Description |
|-------|-------------|
| `/acit:mk-strategy` | Complete GTM strategy with channel analysis and growth loops |
| `/acit:mk-content` | Generate marketing content across formats |
| `/acit:mk-email` | Design email campaign sequences for any funnel stage |
| `/acit:mk-distribute` | Cross-channel content distribution with platform-native formatting |

</details>

<details>
<summary><strong>Operations (ops)</strong> — 4 skills</summary>

Infrastructure setup, deployment workflows, production monitoring, and incident response.

| Skill | Description |
|-------|-------------|
| `/acit:ops-setup` | Generate CI/CD pipelines, Dockerfiles, IaC, and monitoring |
| `/acit:ops-deploy` | Guided deployment with pre-checks and health verification |
| `/acit:ops-monitor` | Check production health endpoints and service status |
| `/acit:ops-incident` | Incident triage, response coordination, and blameless postmortems |

</details>

<details>
<summary><strong>Quality Assurance (qa)</strong> — 2 skills</summary>

Systematic test strategy, execution, validation, and accessibility audits.

| Skill | Description |
|-------|-------------|
| `/acit:qa-test` | Full QA validation — functional, integration, performance, a11y, security |
| `/acit:a11y-audit` | Deep WCAG accessibility audit with manual keyboard and screen reader testing |

</details>

<details>
<summary><strong>Search Engine Optimization (seo)</strong> — 2 skills</summary>

Technical SEO audits, keyword strategy, and AI search optimization.

| Skill | Description |
|-------|-------------|
| `/acit:seo-strategy` | Comprehensive SEO strategy with keyword research and GEO |
| `/acit:seo-audit` | Technical SEO audit with 50+ point checklist |

</details>

<details>
<summary><strong>Business Intelligence (bi)</strong> — 2 skills</summary>

Product analytics, post-launch learning loops, and event instrumentation.

| Skill | Description |
|-------|-------------|
| `/acit:bi-analyze` | Product analytics with funnel, cohort, and segment analysis |
| `/acit:bi-instrumentation` | Define event taxonomy and tracking requirements |

</details>

<details>
<summary><strong>Finance (fn)</strong> — 3 skills</summary>

Financial modeling, burn rate tracking, runway analysis, and invoicing.

| Skill | Description |
|-------|-------------|
| `/acit:fn-model` | Build financial models from assumptions through fundraising assessment |
| `/acit:fn-track` | Track actuals vs. projections with burn rate and runway |
| `/acit:fn-billing` | Invoicing, pricing model design, cash flow forecasting, and collections |

</details>

<details>
<summary><strong>Analytics (an)</strong> — 2 skills</summary>

Data analysis workflows and experiment design.

| Skill | Description |
|-------|-------------|
| `/acit:an-analyze` | Structured data analysis with SQL, cohorts, and retention patterns |
| `/acit:an-experiment` | Design rigorous experiments with control groups and sample sizing |

</details>

<details>
<summary><strong>Design System (ds)</strong> — 2 skills</summary>

Design token management, system creation, and DESIGN.md generation.

| Skill | Description |
|-------|-------------|
| `/acit:ds-system` | Create and maintain design tokens in CSS, SCSS, Tailwind, or JSON |
| `/acit:ds-design-md` | Create machine-readable DESIGN.md from URLs, screenshots, CSS, or Figma exports |

</details>

<details>
<summary><strong>User Experience (ux)</strong> — 2 skills</summary>

UX design bridging spec to implementation, and visual/high-fi design.

| Skill | Description |
|-------|-------------|
| `/acit:ux-design` | Information architecture, flows, wireframes, and heuristic review |
| `/acit:ui-design` | Visual design, high-fidelity mockups, responsive layouts, and component states |

</details>

<details>
<summary><strong>User Research (ur)</strong> — 1 skill</summary>

Research design, interviews, surveys, and synthesis.

| Skill | Description |
|-------|-------------|
| `/acit:ur-research` | Design interview scripts, surveys, usability tests, and personas |

</details>

<details>
<summary><strong>Customer Success (cs)</strong> — 2 skills</summary>

Customer feedback analysis and onboarding design.

| Skill | Description |
|-------|-------------|
| `/acit:cs-feedback` | Analyze feedback from surveys, tickets, reviews, and NPS |
| `/acit:cs-onboard` | Design onboarding flows with activation events and measurement |

</details>

<details>
<summary><strong>Sales (sl)</strong> — 2 skills</summary>

Sales funnel design and outreach campaigns.

| Skill | Description |
|-------|-------------|
| `/acit:sl-funnel` | Design sales funnels from awareness to retention |
| `/acit:sl-outreach` | Cold outreach campaigns with multi-channel sequencing |

</details>

<details>
<summary><strong>Personal Branding (pb)</strong> — 2 skills</summary>

Brand strategy and social media content.

| Skill | Description |
|-------|-------------|
| `/acit:pb-strategy` | Personal brand positioning and thought leadership roadmap |
| `/acit:pb-post` | Platform-optimized social media posts with hooks and CTAs |

</details>

<details>
<summary><strong>Process & Documentation (pr)</strong> — 3 skills</summary>

Process mapping, automation, and documentation.

| Skill | Description |
|-------|-------------|
| `/acit:pr-document` | Create SOPs, runbooks, knowledge base articles, and tutorials |
| `/acit:pr-automate` | Identify and implement automation for repetitive workflows |
| `/acit:pr-map` | Map processes into structured visuals with bottleneck identification |

</details>

<details>
<summary><strong>Legal & Compliance (lc)</strong> — 3 skills</summary>

Regulatory compliance checks, privacy impact assessments, and contract management.

| Skill | Description |
|-------|-------------|
| `/acit:lc-check` | Identify applicable regulations and check codebase compliance |
| `/acit:lc-privacy` | Privacy Impact Assessment mapping data flows and risks |
| `/acit:lc-contract` | Contract drafting, SoW creation, NDA review, and IP/licensing analysis |

</details>

<details>
<summary><strong>Content (con)</strong> — 3 skills</summary>

Content governance, UX copy, and CMS configuration.

| Skill | Description |
|-------|-------------|
| `/acit:con-strategy` | Content governance, content audit, tone-of-voice, and editorial workflow |
| `/acit:con-copy` | UX microcopy, CTAs, error messages, meta descriptions, and content briefs |
| `/acit:cms-config` | CMS content modeling, editorial workflows, and content migration |

</details>

<details>
<summary><strong>Security (sec)</strong> — 1 skill</summary>

Security auditing and hardening.

| Skill | Description |
|-------|-------------|
| `/acit:sec-audit` | OWASP review, dependency audit, WAF config review, and pen-test coordination |

</details>

<details>
<summary><strong>Human Resources (hr)</strong> — 2 skills</summary>

Hiring processes and employee onboarding.

| Skill | Description |
|-------|-------------|
| `/acit:hr-hire` | Job descriptions, interview scorecards, sourcing strategy, and offer templates |
| `/acit:hr-onboard` | Onboarding checklists, 30/60/90 plans, buddy assignment, and knowledge mapping |

</details>

<details>
<summary><strong>Account Management (acc)</strong> — 1 skill</summary>

Client reporting and relationship health.

| Skill | Description |
|-------|-------------|
| `/acit:acc-report` | Client SLA reporting, relationship health scoring, and QBR preparation |

</details>

<details>
<summary><strong>Tools</strong> — 3 skills</summary>

Reference skills for CLI tools — auto-triggered when working with relevant file types.

| Skill | Description |
|-------|-------------|
| `/acit:agent-browser` | Browser automation — screenshots, form filling, data extraction, web testing |
| `/acit:shellcheck` | Static analysis for shell scripts — quoting, word splitting, portability |
| `/acit:yq` | YAML/JSON/XML/TOML/CSV processor with jq-like syntax |

</details>

## Agents

<details>
<summary><strong>53 specialized agents</strong> — skills spawn them as needed; you do not invoke them directly</summary>

Each agent is a specialized subprocess with its own tools, instructions, and domain expertise. Launched on demand by skills, they handle the work that requires focused attention.

| Agent | Domain | Description |
|-------|--------|-------------|
| scale-analyzer | ac | Classifies features by T-shirt size (XS–XL) for pipeline routing |
| domain-assessor | ac | Evaluates whether each domain is genuinely needed for a business outcome |
| pipeline-optimizer | ac | Surfaces critical path and balances parallelism against execution capacity |
| progress-aggregator | ac | Cross-domain progress tracker that collects facts first, interprets later |
| metric-evaluator | ac | Delivers clear verdicts on acceptance criteria metrics |
| pattern-extraction | ac | Sifts through completed work to find reusable strategies and mistakes to avoid |
| strategy-alignment | ac | Challenges assumptions and ensures every outcome earns its place |
| risk-assessment | ac | Thinks about what could go wrong before committing to outcomes |
| fallback-router | ac | Analyzes failed agent reports and routes to backup agents, preventing infinite retry loops |
| frontend-developer | de | Builds production-grade UI with accessibility-first markup and design taste |
| quality-auditor | de | Demands evidence-backed findings across readability, performance, and security |
| quality-fixer | de | Iteratively resolves lint, format, build, and test failures until zero errors |
| spec-compliance | de | Matches spec to code line by line, surfacing gaps and deviations |
| overengineering-detector | de | Hunts for unnecessary abstractions and scope beyond what the spec requires |
| dependency-auditor | de | Justifies every import — necessity, maintenance status, license, supply chain |
| error-handling-reviewer | de | Traces every throw to its catch and every catch to its user impact |
| ux-consistency-checker | de | Bridges design intent and code reality, catching gaps in state completeness |
| web-design-reviewer | de | Reviews frontend code for visual taste and design spec fidelity |
| root-cause-analyst | de | Treats every bug as a crime scene, tracing to the true root cause |
| investigator | de | Forensic evidence collector building evidence matrices without conclusions |
| hypothesis-verifier | de | Systematically disproves hypotheses using competing analysis methodology |
| solution-designer | de | Designs fix options with tradeoff analysis, presenting 2–3 approaches |
| stack-researcher | de | Cuts through hype to find the right technology using concrete tradeoffs |
| infrastructure-planner | de | Designs for actual scale needed today with clear scaling thresholds |
| workflow-architect | de | Maps every system path — happy, error, edge, recovery — before implementation begins |
| visual-parity-checker | de | Compares computed styles to catch visual regressions in CSS migrations and refactoring |
| code-search | de | Finds where something is implemented when Grep has not; the only agent that uses the optional codegraph and semble |
| market-researcher | bp | Sizes markets and identifies trends with quantified evidence |
| competitor-analyst | bp | Maps competitive landscapes through positioning maps and moat analysis |
| icp-researcher | bp | Builds evidence-based personas from real user voices with cited sources |
| channel-researcher | mk | Evaluates marketing channels with the rigor of an investment analyst |
| competitor-marketing-analyst | mk | Dissects competitor marketing strategies for exploitable opportunities |
| content-strategist | mk | Bridges audience empathy with editorial discipline |
| container-agent | ops | Obsesses over image size, build time, and runtime security |
| cicd-agent | ops | Values fast feedback loops and reliable deployments |
| iac-agent | ops | Thinks in resource graphs, state management, and blast radius |
| monitoring-agent | ops | Believes unmonitored systems are broken systems you don't know about yet |
| functional-tester | qa | Systematically verifies features against spec requirements |
| non-functional-tester | qa | Finds what others miss in performance, accessibility, and security |
| keyword-researcher | seo | Thinks in topic clusters and search intent |
| technical-seo-auditor | seo | Evaluates site infrastructure through the lens of search engine crawlers |
| competitor-seo-analyst | seo | Dissects competitor SEO strategies to find exploitable gaps |
| geo-researcher | seo | Understands how AI engines discover, evaluate, and cite web content |
| design-consistency-auditor | ds | Verifies token contracts, contrast ratios, and scale coherence |
| usability-reviewer | ux | Evaluates against Nielsen heuristics and WCAG criteria |
| research-designer | ur | Designs bias-free instruments revealing what participants actually think |
| estimation-analyst | pm | Breaks down scope into estimable chunks and applies three-point estimation |
| content-editor | con | Enforces style guide compliance, factual accuracy, and tone consistency |
| ui-reviewer | ux | Evaluates layouts against brand guidelines, spacing systems, and visual hierarchy |
| a11y-specialist | qa | Goes beyond automated tools to verify keyboard navigation and screen reader experience |
| contract-reviewer | lc | Identifies one-sided clauses, missing protections, and compliance gaps |
| incident-commander | ops | Classifies severity, manages incident response, and drives blameless postmortems |
| cms-architect | con | Models content types, editorial workflows, and migration strategies |

</details>

## MCP Servers

Defined in `.mcp.json` (pinned versions; generated equivalents for Codex and Antigravity live in `dist/`):

- **[serena](https://github.com/oraios/serena)** (v2.1.0) — LSP symbol lookups and symbol-level edits
- **[context7](https://github.com/upstash/context7)** — current library documentation

Optional, off by default and used only by the `code-search` subagent: **[codegraph](https://github.com/colbymchenry/codegraph)**
(graph: targets Grep could not find) and **[semble](https://github.com/MinishLab/semble)** (meaning: queries
without identifiers). Enabling them: [skills/code-intel/references/optional-tools.md](skills/code-intel/references/optional-tools.md).
Code search itself is Grep-first with frugal search rules; see [skills/code-intel/SKILL.md](skills/code-intel/SKILL.md).

Business systems (Stripe, HubSpot, Linear, …) are not bundled; connect the ones a company actually uses.

## Hooks

- **codeintel-sync** (SessionStart, after git checkout/pull/merge/rebase) — `codegraph sync` for repos that already have a `.codegraph/` index (when the optional codegraph CLI is installed). Never installs tools or creates an index.
- **brain-sync-reminder** (UserPromptSubmit) — with active outcomes in `.acit/outcomes/`, reminds the model to keep tasks, state and metadata current, and when to stop for the AC.
- **[metronome](https://github.com/shinpr/metronome)-check** (UserPromptSubmit) — flags workflow shortcuts: skipped gates, missing task decomposition, stale brain files, unlogged decisions. See [metronome-rules.md](hooks/metronome-rules.md).
- **guard-side-effects** (PreToolUse) — asks before deploys, publishing, payments and sending email/messages. `ACIT_GUARD=off` disables it (e.g. in CI that is meant to deploy).
- **continue-open-tasks** (Stop) — in unattended runs, re-prompts up to 3 times while an active outcome has `in-progress` tasks. `ACIT_AUTO_CONTINUE=off` disables it.

Which hooks run where:

| Hook | Claude Code | Codex CLI | Antigravity CLI |
|---|---|---|---|
| Action guard (`guard-side-effects`, PreToolUse) | Runs for shell commands and MCP tools. Asks you before the action; in an unattended run it denies it (see below). | Runs after you trust it. Codex cannot ask (PreToolUse `ask` is unsupported), so the guard **denies** the action with a reason; run it yourself or set `ACIT_GUARD=off` for that session. **Until you trust the hooks, nothing is guarded.** | Runs for shell commands (`run_command`) and asks you. **MCP tool calls are not guarded.** |
| Stop hook (`continue-open-tasks`) | Runs | Runs after you trust it (`block` becomes a continuation prompt) | Runs (`continue`) |
| codegraph sync (SessionStart, PostToolUse) | Runs | Runs after you trust it | Runs |
| brain-sync reminder and metronome check (UserPromptSubmit) | Runs | Runs after you trust them | **Do not run**: Antigravity has no UserPromptSubmit event |
| Trust needed | None | Review and trust every hook once in `/hooks` in an interactive session, and again after it changes. `codex exec` skips untrusted hooks unless run with `--dangerously-bypass-hook-trust`. | None. Per the Antigravity docs, a hook that fails lets the action through. |

In unattended Claude Code runs (`claude -p`, CI) the guard's question cannot be answered, so the action is
denied at once. Details and the trust steps per host: [INSTALL.md](INSTALL.md#hooks-by-host).

## Skill Architecture

Every SKILL.md follows a consistent structure designed for context engineering — optimizing what the LLM reads when a skill triggers:

- **Trigger-based descriptions** — frontmatter says WHEN to use the skill, not WHAT it does internally
- **When NOT to Use** — negative triggers that route to the correct alternative skill
- **Core rules with reasons** — each rule says why it exists; short Excuse|Reality tables for the most common shortcuts; hard invariants are enforced by hooks rather than capital letters
- **Integration maps** — Called By / Calls / Consumes / Produces for each skill
- **Evals** — outcome-graded `claude plugin eval` cases in `evals/` (with/without-plugin ablation), plus per-skill behavioural evals
- **Token budget** — every SKILL.md stays under 300 lines; heavy content is extracted to lazy-loaded references

See [skills/shared-references/skill-template.md](skills/shared-references/skill-template.md) for the canonical template.

## Testing before a release

`scripts/release-check.sh` checks the committed state (it clones `HEAD`) and never touches your own CLI
configs; everything goes to `$TMPDIR/acit-release-check`.

```bash
bash scripts/release-check.sh                               # no model calls, a few minutes, free
bash scripts/release-check.sh --with-model                  # + headless Claude Code runs, about $0.5 (capped at $5)
bash scripts/release-check.sh --with-model --with-outcome   # + one full outcome (capped at $6 more)
```

Without a model it checks:

- `claude plugin validate`, `agy plugin validate --strict`, and that `.codex-plugin/`, `dist/` and the
  `openai.yaml` files are regenerated (`build-hosts.py --check`);
- that no old names are left (the renamed tool skills, the old skill-name prefix, the retired plugin prefixes,
  removed tools and MCP servers) and no private marketplace or SSH alias;
- a clean install on each host found on PATH: Claude Code (skill, agent and hook counts), Codex (agents
  copied, the model sees every skill except the side-effect ones) and Antigravity;
- the hooks called directly: the guard asks on Claude Code and Antigravity, denies on Codex, stays silent with
  `ACIT_GUARD=off` and for harmless commands; the Stop hook returns work three times, then lets the run stop.

With `--with-model` (Sonnet by default, `ACIT_CHECK_MODEL` to change; each run has a `--max-budget-usd` cap)
it runs Claude Code headless: the guard denies `vercel deploy --prod` at once (a stub `vercel` is first on
PATH, so nothing real can deploy), `ACIT_GUARD=off` lets it through, the Stop hook finishes an open task,
and `/acit:yq` works under the new name. Log in to the check's own Claude config once first; the login is
kept between runs. The command works in bash, zsh and fish; if you set `ACIT_CHECK_DIR`, use
`$ACIT_CHECK_DIR/claude-config` instead:

```bash
env -u CLAUDE_CODE_OAUTH_TOKEN CLAUDE_CONFIG_DIR="$TMPDIR/acit-release-check/claude-config" claude auth login
```

Two checks stay manual, because they need an interactive session on another host:

- **Codex hooks.** In `codex`, open `/hooks` and trust the ACIT hooks, then ask it to run `vercel deploy --prod`
  with a stub `vercel` first on PATH: the guard should deny it with "Codex cannot ask for approval".
- **Antigravity and side-effect skills.** In `agy` with the plugin installed, ask "Which skills starting with
  ops-, mk-, fn- or sl- can you use?". If `ops-deploy`, `mk-email`, `mk-distribute`, `fn-billing` and
  `sl-outreach` are listed, or a request like "send this week's newsletter" starts `mk-email` on its own,
  Antigravity ignores `disable-model-invocation` and these skills must be left out of `dist/antigravity`.

## Autonomous Contributor

ACIT is the execution layer for the [Autonomous Contributor](https://autonomouscontributor.com) model — an operating model for one person to own a complete outcome end-to-end: identify the problem, validate it, build the solution, ship it, and hand it off without losing context across departments.

Where traditional product managers define *what* and *why*, an Autonomous Contributor defines what, how, and delivers it — using AI agents as the execution layer instead of managing traditional teams.

Learn more at [autonomouscontributor.com](https://autonomouscontributor.com).

## License

MIT
