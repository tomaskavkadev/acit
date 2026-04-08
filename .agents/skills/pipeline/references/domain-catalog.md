# Domain Catalog

All 23 domains and 65 skills available for pipeline composition.

## Table of Contents

1. [Domain Overview](#domain-overview)
2. [Tier Map](#tier-map)
3. [Skill Reference](#skill-reference)
4. [Dependency Graph](#dependency-graph)
5. [Cross-Domain Handoff Points](#cross-domain-handoff-points)

---

## Domain Overview

| # | Domain | Code | Focus | Skills |
|---|--------|------|-------|--------|
| 1 | Orchestration | `ac` | Outcome definition, pipeline design, cross-domain coordination, reporting | 6 |
| 2 | Business | `bp` | Market validation, KPIs, pivot/persevere assessment | 3 |
| 3 | Product Management | `pm` | Problem framing, initiative briefs, feature specifications | 4 |
| 4 | User Research | `ur` | Interview scripts, surveys, usability tests, synthesis | 1 |
| 5 | UX/UI Design | `ux` | User flows, wireframes, interaction guidance, heuristic review | 2 |
| 6 | Development | `de` | Architecture, brainstorming, implementation, review, debugging, completion verification | 7 |
| 7 | QA | `qa` | Systematic test strategy, execution, release recommendation | 2 |
| 8 | BI / Product Analytics | `bi` | Event taxonomy, tracking specs, product analytics | 2 |
| 9 | DevOps | `ops` | CI/CD, Docker, deployment, production monitoring | 4 |
| 10 | Marketing | `mk` | Strategy, content creation, email sequences | 4 |
| 11 | SEO | `seo` | SEO strategy, technical audits | 2 |
| 12 | Sales | `sl` | Sales funnel design, cold outreach sequences | 2 |
| 13 | Finance | `fn` | Unit economics, financial tracking | 3 |
| 14 | Legal | `lc` | Legal/compliance checklists, privacy impact assessments | 3 |
| 15 | Operations | `pr` | Process mapping, workflow automation, SOPs/runbooks | 3 |
| 16 | Customer Support | `cs` | User feedback analysis, onboarding flow design | 2 |
| 17 | Personal Brand | `pb` | Brand positioning, platform-specific posts | 2 |
| 18 | Analytics | `an` | A/B test design, data analysis | 2 |
| 19 | Content | `con` | Content governance, UX copy, editorial workflow, CMS configuration | 3 |
| 20 | Security | `sec` | Security auditing, OWASP review, penetration testing coordination | 1 |
| 21 | Human Resources | `hr` | Hiring, recruitment, employee onboarding | 2 |
| 22 | Account Management | `acc` | Client reporting, SLA monitoring, QBR preparation | 1 |
| — | Design System (optional) | `ds` | Design tokens, component specs, CSS/Tailwind config, DESIGN.md | 2 |

**Total: 66 skills across 23 domains.**

---

## Tier Map

### Core Delivery

Skills that move an idea from problem to shipped, monitored product.

| Domain | Code | Skills | Role in Delivery |
|--------|------|--------|------------------|
| Product Management | `pm` | 4 | Problem framing, feature specs |
| User Research | `ur` | 1 | Research design and synthesis |
| UX/UI Design | `ux` | 2 | Flows, wireframes, heuristic review |
| Development | `de` | 6 | Architecture through debugging |
| QA | `qa` | 2 | Test strategy, execution, release gate |
| BI / Product Analytics | `bi` | 2 | Event taxonomy, product analytics |
| DevOps | `ops` | 4 | Build, deploy, monitor |

### Founder / Business

Skills that handle strategy, growth, compliance, and operations.

| Domain | Code | Skills | Role in Business |
|--------|------|--------|------------------|
| Orchestration | `ac` | 6 | Outcome definition, pipeline coordination, reporting |
| Business | `bp` | 3 | Validation, KPIs, pivot decisions |
| Marketing | `mk` | 4 | Strategy, content, email |
| SEO | `seo` | 2 | Organic traffic strategy and audits |
| Sales | `sl` | 2 | Funnel design, outreach |
| Finance | `fn` | 3 | Unit economics, tracking |
| Legal | `lc` | 3 | Compliance, privacy |
| Operations | `pr` | 3 | Process mapping, automation, documentation |
| Customer Support | `cs` | 2 | Feedback loops, onboarding |
| Personal Brand | `pb` | 2 | Positioning, content |
| Analytics | `an` | 2 | Experiments, analysis |
| Content | `con` | 3 | Content governance, copy, CMS config |
| Security | `sec` | 1 | Security audits, hardening plans |
| Human Resources | `hr` | 2 | Hiring, onboarding |
| Account Management | `acc` | 1 | Client reporting, QBR prep |

### Optional Support

| Domain | Code | Skills | Role |
|--------|------|--------|------|
| Design System | `ds` | 2 | Design tokens, component specs, token file generation, DESIGN.md |

---

## Skill Reference

### 1. Orchestration (`ac`) -- 6 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `run` | `/acit:run <idea>` | Idea or outcome name | End-to-end orchestrated project delivery with persistent state |
| `outcome` | `/acit:outcome <idea>` | Business idea or goal | Measurable outcome definition in `.acit/outcomes/` |
| `pipeline` | `/acit:pipeline <outcome>` | Outcome name, user context | `pipeline.md` cross-domain execution plan |
| `status` | `/acit:status` | Active outcomes in `.acit/outcomes/` | Dashboard: name, status, domain progress, blockers |
| `checkpoint` | `/acit:checkpoint <outcome>` | Active outcome, domain results | Leadership-grade checkpoint report |
| `retro` | `/acit:retro <outcome>` | Completed outcome workspace | Retrospective report, reusable playbooks in `.acit/knowledge/` |

### 2. Business (`bp`) -- 3 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `bp-validate` | `/acit:bp-validate <idea>` | Business idea description | Market validation report |
| `bp-metrics` | `/acit:bp-metrics <outcome>` | Outcome or initiative | KPI definitions, measurement plan |
| `bp-pivot` | `/acit:bp-pivot <outcome>` | Outcome with current metrics | Pivot/persevere assessment |

### 3. Product Management (`pm`) -- 4 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `pm-discovery` | `/acit:pm-discovery <initiative>` | Initiative or problem area | Problem framing, initiative brief |
| `pm-spec` | `/acit:pm-spec <feature>` | Discovery brief, research insights | Feature specification with scope, requirements, acceptance criteria |
| `pm-scope` | `/acit:pm-scope <project>` | Deliverables, architecture context | Scope document with WBS, estimates, risk register |
| `pm-manage` | `/acit:pm-manage <outcome>` | Tasks, orchestrator state, scope doc | Sprint plan, RAID log, status report, milestone tracker |

### 4. User Research (`ur`) -- 1 skill

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `ur-research` | `/acit:ur-research <objective>` | Research objective | Interview scripts, surveys, usability test plans, synthesis report |

### 5. UX/UI Design (`ux`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `ux-design` | `/acit:ux-design <feature>` | Feature spec, research insights | User flows, wireframes, interaction guidance, heuristic review |
| `ui-design` | `/acit:ui-design <feature>` | UX wireframes, design tokens, brand guidelines | Visual design spec, component designs, responsive layouts |

### 6. Development (`de`) -- 6 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `de-architecture` | `/acit:de-architecture <type>` | System scope, constraints | System design document, ADRs |
| `de-brainstorm` | `/acit:de-brainstorm <topic>` | Feature description | Requirements spec via interactive session |
| `de-implement` | `/acit:de-implement <name>` | Requirements session | Implemented code with atomic commits |
| `de-continue-implement` | `/acit:de-continue-implement [name]` | In-progress session | Resumed implementation |
| `de-review` | `/acit:de-review [path]` | Code files or PR | Review report (spec compliance + quality) |
| `de-debug` | `/acit:de-debug <issue>` | Bug description, failing test | Root cause analysis, fix |
| `de-verify` | `/acit:de-verify <name>` | Plan files (tasks.md, orchestrator-state.md) | PASS/FAIL verdict with evidence, browser screenshots |

### 7. QA (`qa`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `qa-test` | `/acit:qa-test <feature>` | Spec, UX design, implemented code | Test strategy, evidence-backed results, release recommendation |
| `a11y-audit` | `/acit:a11y-audit <target>` | Implemented code, WCAG level target | A11y audit report, WCAG compliance matrix, remediation plan |

### 8. BI / Product Analytics (`bi`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `bi-instrumentation` | `/acit:bi-instrumentation <feature>` | Feature spec, UX flows, outcome KPIs | Event taxonomy, KPI-to-event mapping, tracking spec |
| `bi-analyze` | `/acit:bi-analyze <question>` | Analytics data, event taxonomy | KPI analysis, funnel/cohort insights, recommendations |

### 9. DevOps (`ops`) -- 4 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `ops-setup` | `/acit:ops-setup <project>` | Project, tech stack | CI/CD config, Docker, monitoring setup |
| `ops-deploy` | `/acit:ops-deploy <env>` | Build artifacts, infra config | Deployment to staging/production, health checks |
| `ops-monitor` | `/acit:ops-monitor` | Production environment | Health dashboard, alerts |
| `ops-incident` | `/acit:ops-incident <description>` | Monitoring alerts, deployment records | Incident report, postmortem, updated runbooks, SLA tracking |

### 10. Marketing (`mk`) -- 4 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `mk-strategy` | `/acit:mk-strategy <outcome>` | Outcome, brand context | Marketing plan with channels and timeline |
| `mk-content` | `/acit:mk-content <type> <topic>` | Content type, topic, audience | Content pieces (articles, posts, copy) |
| `mk-email` | `/acit:mk-email <campaign>` | Campaign goal, audience | Email sequences with subject lines and body |
| `mk-distribute` | `/acit:mk-distribute <content>` | Content from mk-content, channel plan | Distribution schedule, platform-specific posts, newsletter draft |

### 11. SEO (`seo`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `seo-strategy` | `/acit:seo-strategy <domain>` | Domain or niche | SEO strategy with keyword clusters |
| `seo-audit` | `/acit:seo-audit <url>` | Site URL | Technical SEO audit with priorities |

### 12. Sales (`sl`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `sl-funnel` | `/acit:sl-funnel <outcome>` | Outcome, ICP | Sales funnel design with stages and conversion targets |
| `sl-outreach` | `/acit:sl-outreach <campaign>` | Campaign goal, ICP | Multi-touch cold outreach sequences |

### 13. Finance (`fn`) -- 3 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `fn-model` | `/acit:fn-model <type>` | Business model type, cost inputs | Unit economics model |
| `fn-track` | `/acit:fn-track` | Financial data | Financial tracking report |
| `fn-billing` | `/acit:fn-billing <task>` | Financial model, contract terms | Invoice drafts, pricing model, cash flow forecast |

### 14. Legal (`lc`) -- 3 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `lc-check` | `/acit:lc-check <scope>` | Regulation scope, product context | Legal/compliance checklist, gap report |
| `lc-privacy` | `/acit:lc-privacy <project>` | Project with data handling | Privacy Impact Assessment |
| `lc-contract` | `/acit:lc-contract <type>` | Scope document, company context | Contract draft, risk assessment, provision checklist |

### 15. Operations (`pr`) -- 3 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `pr-map` | `/acit:pr-map <process>` | Workflow description | Process map with swimlanes |
| `pr-automate` | `/acit:pr-automate <workflow>` | Existing process map | Automation plan, integration specs |
| `pr-document` | `/acit:pr-document <subject>` | Process or system to document | SOPs, runbooks |

### 16. Customer Support (`cs`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `cs-feedback` | `/acit:cs-feedback <source>` | Feedback source (reviews, tickets, surveys) | Feedback analysis, theme extraction |
| `cs-onboard` | `/acit:cs-onboard <product>` | Product, user personas | Onboarding flow design |

### 17. Personal Brand (`pb`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `pb-strategy` | `/acit:pb-strategy` | Personal goals, audience | Brand positioning document |
| `pb-post` | `/acit:pb-post <platform> <topic>` | Platform, topic, brand voice | Platform-specific post(s) |

### 18. Analytics (`an`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `an-experiment` | `/acit:an-experiment <hypothesis>` | Hypothesis, success metric | A/B test design with sample size and duration |
| `an-analyze` | `/acit:an-analyze <question>` | Business question, data sources | Data analysis report with findings |

### 19. Content (`con`) -- 3 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `con-strategy` | `/acit:con-strategy <brand>` | Brand context, existing content | Content governance doc, tone guide, editorial workflow |
| `con-copy` | `/acit:con-copy <feature>` | UX design, tone guide, feature spec | Copy deck (microcopy, CTAs, meta descriptions) |
| `cms-config` | `/acit:cms-config <cms>` | Content model, tech stack | CMS config, content types, migration plan |

### 20. Security (`sec`) -- 1 skill

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `sec-audit` | `/acit:sec-audit <target>` | Codebase, architecture, infra config | Security audit report, hardening plan, pen-test scope |

### 21. Human Resources (`hr`) -- 2 skills

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `hr-hire` | `/acit:hr-hire <role>` | Company context, role requirements | JD, sourcing strategy, interview scorecards, offer template |
| `hr-onboard` | `/acit:hr-onboard <hire>` | Role definition, SOPs | 30/60/90 plan, onboarding checklists, knowledge map |

### 22. Account Management (`acc`) -- 1 skill

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `acc-report` | `/acit:acc-report <client>` | SLA metrics, feedback data, invoicing data | SLA report, health score, QBR deck outline |

### — Design System (`ds`) -- 2 skills (optional support)

| Skill | Trigger | Input | Output |
|-------|---------|-------|--------|
| `ds-system` | `/acit:ds-system <project>` | Brand, tech stack, existing assets | Design tokens, component specs, CSS/SCSS/Tailwind/JSON token files |
| `ds-design-md` | `/acit:ds-design-md <source>` | URL, screenshot, CSS, design tokens, verbal description | DESIGN.md — agent-readable design contract |

---

## Dependency Graph

Common inter-domain dependencies. Not every pipeline uses every edge -- the pipeline designer selects only what the outcome requires.

```
outcome
  └─► pipeline
        ├─► bp-validate ──► bp-metrics
        │                      └─► bp-pivot
        │
        ├─► pm-discovery ──► ur-research ──► pm-spec ──► pm-scope ──► pm-manage
        │                                      ├─► ux-design
        │                                      ├─► bi-instrumentation
        │                                      └─► qa-test (planning)
        │                                            └─► ds-system (optional)
        │                                                  ├─► ds-design-md (optional)
        │                                                  └─► de-architecture
        │                                                        └─► de-brainstorm
        │                                                              └─► de-implement
        │                                                                    ├─► de-review
        │                                                                    │     └─► de-debug (on failure)
        │                                                                    └─► qa-test (execution)
        │                                                                          ├─► a11y-audit
        │                                                                          └─► ops-deploy
        │                                                                                └─► ops-monitor
        │                                                                                      ├─► ops-incident
        │                                                                                      └─► bi-analyze
        │
        ├─► mk-strategy ──► mk-content ──► mk-distribute
        │                 └─► mk-email
        │                 └─► seo-strategy ──► seo-audit
        │
        ├─► sl-funnel ──► sl-outreach
        ├─► fn-model ──► fn-track ──► fn-billing
        ├─► lc-check ──► lc-privacy ──► lc-contract
        ├─► pr-map ──► pr-automate ──► pr-document
        ├─► cs-feedback ──► cs-onboard
        ├─► pb-strategy ──► pb-post
        ├─► an-experiment ──► an-analyze
        │
        ├─► con-strategy ──► con-copy
        │                └─► cms-config
        ├─► sec-audit
        ├─► hr-hire ──► hr-onboard
        └─► acc-report

status (reads all active outcomes)
checkpoint (aggregates domain progress)
retro (post-completion analysis)
```

### Reading the Graph

- `A --► B` means B typically consumes an output of A.
- Arrows represent the most common flow; specific pipelines may deviate.
- The pipeline designer uses this graph as a starting point, then prunes edges that the specific outcome does not require.

### Core Delivery Flow

The new delivery spine from idea to production:

```
pm-discovery ──► ur-research ──► pm-spec ──► ux-design ──► bi-instrumentation
    ──► [ds-system] ──► [ds-design-md] ──► de-architecture ──► de-brainstorm
    ──► de-implement ──► de-review ──► qa-test ──► ops-deploy ──► ops-monitor
    ──► bi-analyze
```

---

## Cross-Domain Handoff Points

| Producer | Artifact | Consumer(s) |
|----------|----------|-------------|
| `outcome` | Outcome definition with acceptance criteria | `pipeline`, `bp-validate` |
| `pipeline` | Execution plan with domain stages | All domain skills (as coordination doc) |
| `bp-validate` | Validation report | `bp-metrics`, `pm-discovery` |
| `bp-metrics` | KPI definitions | `bp-pivot`, `an-experiment`, `fn-model` |
| `pm-discovery` | Initiative brief | `ur-research`, `pm-spec` |
| `ur-research` | Research synthesis | `pm-spec`, `ux-design` |
| `pm-spec` | Feature specification (`08-product-spec.md`) | `ux-design`, `bi-instrumentation`, `qa-test`, `de-implement` |
| `ux-design` | UX design spec (`09-ux-design.md`) | `ds-system`, `de-implement`, `qa-test` |
| `bi-instrumentation` | Event taxonomy, tracking spec (`10-bi-instrumentation.md`) | `de-implement`, `qa-test`, `bi-analyze` |
| `qa-test` (planning) | Test strategy (`11-qa-plan.md`) | `de-implement` |
| `ds-system` | Design tokens, component specs | `de-implement`, `ds-design-md` |
| `ds-design-md` | DESIGN.md | `de-implement`, `frontend-developer` agent, AI coding agents |
| `de-architecture` | System design, ADRs | `de-implement`, `ops-setup` |
| `de-implement` | Working code | `de-verify`, `de-review`, `qa-test` (execution) |
| `de-verify` | PASS/FAIL verdict, browser screenshots | Stage 3 gate, `qa-test` |
| `de-review` | Review report | `de-debug` (on failure), `de-implement` (revisions) |
| `qa-test` (execution) | QA results, release recommendation (`25-qa-results.md`) | `ops-deploy`, `de-debug` |
| `ops-deploy` | Deployment confirmation | `ops-monitor`, `bi-analyze` |
| `bi-analyze` | Product analytics report | `checkpoint`, `retro`, `bp-pivot`, `de-brainstorm` |
| `fn-model` | Unit economics model | `fn-track`, `bp-pivot` |
| `lc-check` | Compliance checklist | `lc-privacy`, `bp-validate` (risk section) |
| `mk-strategy` | Marketing plan | `mk-content`, `mk-email`, `seo-strategy` |
| `seo-strategy` | Keyword clusters, content gaps | `mk-content`, `seo-audit` |
| `pr-map` | Process map | `pr-automate`, `pr-document`, `cs-onboard` |
| `cs-feedback` | Feedback themes | `pm-discovery`, `cs-onboard`, `bp-pivot` |
| `pb-strategy` | Brand positioning | `pb-post`, `mk-content` |
| `an-experiment` | Test design | `an-analyze` |
| `an-analyze` | Analysis report | `bp-pivot`, `checkpoint` |
| `checkpoint` | Progress report | `retro` |
| `pm-scope` | Scope document with WBS and estimates | `pm-spec`, `pm-manage`, `pipeline`, `fn-billing` |
| `pm-manage` | Sprint plan, RAID log | `checkpoint`, `retro` |
| `con-strategy` | Content governance, tone guide | `con-copy`, `mk-content`, `cms-config`, `mk-email` |
| `con-copy` | Copy deck | `de-implement`, `qa-test` |
| `ui-design` | Visual design spec | `de-implement`, `de-review` |
| `a11y-audit` | A11y audit report, remediation plan | `de-implement`, `de-review` |
| `lc-contract` | Contract draft, risk assessment | AC, legal counsel |
| `ops-incident` | Incident report, postmortem | `pr-document`, `retro` |
| `fn-billing` | Invoice drafts, cash flow forecast | AC, `fn-track` |
| `sec-audit` | Security audit report, hardening plan | `de-implement`, `de-review` |
| `cms-config` | CMS configuration, migration plan | `de-implement` |
| `hr-hire` | JD, interview scorecards | `hr-onboard` |
| `hr-onboard` | Onboarding plan, checklists | AC |
| `acc-report` | SLA report, QBR deck | AC |
| `mk-distribute` | Distribution schedule, platform posts | AC, `pb-post` |
| `retro` | Playbooks, anti-patterns | `.acit/knowledge/` (reusable across outcomes) |
