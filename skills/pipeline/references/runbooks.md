# Scenario Runbooks (Pipeline Presets)

Pre-configured pipeline configurations for common project archetypes. Consult during pipeline design to start from a proven template rather than building from scratch.

## Table of Contents

1. [How to Use Runbooks](#how-to-use-runbooks)
2. [Runbook Format](#runbook-format)
3. [Runbook Selection Guide](#runbook-selection-guide)
4. [SaaS MVP Launch](#1-saas-mvp-launch)
5. [API/Backend Service](#2-apibackend-service)
6. [Content/Marketing Website](#3-contentmarketing-website)
7. [Landing Page / Single Product Page](#4-landing-page--single-product-page)
8. [Open Source Library](#5-open-source-library)
9. [E-commerce Store](#6-e-commerce-store)
10. [Internal Tool / Admin Dashboard](#7-internal-tool--admin-dashboard)
11. [Mobile App (React Native/Flutter)](#8-mobile-app-react-nativeflutter)
12. [Documentation Site](#9-documentation-site)
13. [Blog / Content Platform](#10-blog--content-platform)
14. [Portfolio / Personal Brand Site](#11-portfolio--personal-brand-site)
15. [Marketplace / Platform](#12-marketplace--platform)
16. [Chrome Extension / Browser Plugin](#13-chrome-extension--browser-plugin)
17. [CLI Tool](#14-cli-tool)
18. [Data Pipeline / ETL](#15-data-pipeline--etl)
19. [Incident Response / Hotfix](#16-incident-response--hotfix)
20. [Migration / Replatforming](#17-migration--replatforming)
21. [Design System / Component Library](#18-design-system--component-library)
22. [Website / App Refactor & Redesign](#19-website--app-refactor--redesign)

---

## How to Use Runbooks

1. **During pipeline design (Phase 2-3):** The pipeline skill consults the matching runbook as a starting point. The domain assessor uses the runbook's domain list as a baseline instead of evaluating all 23 domains from scratch.
2. **AC customization:** Runbooks are starting points, not mandates. The AC can add domains, remove domains, reorder stages, or adjust emphasis based on their specific context.
3. **Matching:** Use the [Runbook Selection Guide](#runbook-selection-guide) decision tree to identify the best-fit runbook. If no single runbook matches, combine elements from multiple runbooks.
4. **Override:** If the AC explicitly describes a different pipeline structure, the AC's direction takes precedence over the runbook.

---

## Runbook Format

Each runbook follows a standard structure:

| Section | Description |
|---------|-------------|
| **Archetype** | 1-2 sentence description of the project type |
| **Typical Size** | S / M / L / XL classification |
| **Domains Needed** | List of domain codes from the 18 available |
| **Skills to Run** | Specific skills with rationale for inclusion |
| **Skills to Skip** | Specific skills with rationale for exclusion |
| **Stage Emphasis** | Which pipeline stages get more or less attention |
| **Common Risks** | 3-5 specific risks for this archetype |
| **Parallel Tracks** | Which of the four tracks are active (Core Product, Growth & Marketing Prep, Quality & Operations, Brand & Experience) |
| **Estimated Timeline Range** | Duration estimate based on typical size |
| **Pipeline Template** | Full stage-by-stage execution plan with skills |

---

## Runbook Selection Guide

Use this decision tree to identify the matching runbook:

```
START
  │
  ├─ Is this a fix/patch to an existing system?
  │   YES → #16 Incident Response / Hotfix
  │
  ├─ Is this migrating an existing system?
  │   YES → #17 Migration / Replatforming
  │
  ├─ Is this improving, refactoring, or redesigning an existing website or app?
  │   YES → #19 Website / App Refactor & Redesign
  │
  ├─ Does the project have a visual UI?
  │   │
  │   NO ─┬─ Is it a library/package?
  │       │   YES → #5 Open Source Library
  │       ├─ Is it a CLI tool?
  │       │   YES → #14 CLI Tool
  │       ├─ Is it a data processing system?
  │       │   YES → #15 Data Pipeline / ETL
  │       └─ Is it an API or backend service?
  │           YES → #2 API/Backend Service
  │
  │   YES ─┬─ Is it a design system or component library?
  │         │   YES → #18 Design System / Component Library
  │         │
  │         ├─ Is it a mobile app?
  │         │   YES → #8 Mobile App
  │         │
  │         ├─ Is it a browser extension?
  │         │   YES → #13 Chrome Extension / Browser Plugin
  │         │
  │         ├─ Does it have users who pay?
  │         │   │
  │         │   YES ─┬─ Is it a two-sided marketplace?
  │         │        │   YES → #12 Marketplace / Platform
  │         │        ├─ Is it e-commerce?
  │         │        │   YES → #6 E-commerce Store
  │         │        └─ Is it a SaaS product?
  │         │            YES → #1 SaaS MVP Launch
  │         │
  │         │   NO ─┬─ Is it for internal use only?
  │         │       │   YES → #7 Internal Tool / Admin Dashboard
  │         │       │
  │         │       ├─ Is it primarily documentation?
  │         │       │   YES → #9 Documentation Site
  │         │       │
  │         │       ├─ Is it content-heavy (blog, articles)?
  │         │       │   YES → #10 Blog / Content Platform
  │         │       │
  │         │       ├─ Is it a personal or portfolio site?
  │         │       │   YES → #11 Portfolio / Personal Brand Site
  │         │       │
  │         │       ├─ Is it a marketing/content website?
  │         │       │   YES → #3 Content/Marketing Website
  │         │       │
  │         │       └─ Is it a single landing page?
  │         │           YES → #4 Landing Page / Single Product Page
  │         │
  │         └─ (fallback) → #3 Content/Marketing Website
```

---

## 1. SaaS MVP Launch

**Archetype:** A subscription-based software product launching for the first time. Requires full pipeline coverage from market validation through go-to-market, with heavy emphasis on the build loop and user-facing quality.

**Typical Size:** L / XL

**Domains Needed:** AC, BP, PM, UR, UX, DE, QA, BI, OPS, MK, SEO, SL, FN, LC, PR, CS, PB, AN, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Must validate market before building |
| `bp-metrics` | SaaS requires clearly defined KPIs (MRR, churn, activation) |
| `fn-model` | Unit economics critical for subscription business |
| `pm-discovery` | Frame the problem space for user-facing product |
| `ur-research` | User research prevents building wrong features |
| `de-architecture` | System design for multi-tenant, scalable SaaS |
| `de-brainstorm` | Requirements gathering per feature |
| `lc-check` | Data handling, privacy, terms of service |
| `ops-setup` | CI/CD, Docker, monitoring for production SaaS |
| `pm-spec` | Feature specs for each build iteration |
| `ux-design` | User flows, wireframes for user-facing product |
| `bi-instrumentation` | Event tracking for product analytics |
| `ds-system` | Design system for consistent UI |
| `mk-content` | Copy for UI, onboarding, landing page |
| `de-implement` | Core development |
| `de-review` | Code quality and spec compliance |
| `qa-test` | Systematic testing before launch |
| `ops-deploy` | Staging and production deployment |
| `mk-strategy` | Marketing plan for launch |
| `seo-strategy` | Organic acquisition strategy |
| `mk-email` | Launch email sequences |
| `sl-funnel` | Sales funnel for conversion |
| `sl-outreach` | Outreach for early customers |
| `pb-strategy` | Founder brand positioning |
| `pb-post` | Launch announcements |
| `cs-feedback` | Post-launch feedback analysis |
| `bi-analyze` | Post-launch product analytics |
| `an-experiment` | A/B tests for optimization |
| `checkpoint` | Progress reporting |
| `fn-track` | Financial tracking |
| `retro` | Lessons learned |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-pivot` | Only used if metrics indicate problems post-launch |
| `lc-privacy` | Defer to iteration unless handling sensitive data categories |
| `pr-map` | Process mapping not needed for initial launch |
| `pr-automate` | No workflows to automate yet |
| `pr-document` | SOPs come after the product stabilizes |
| `cs-onboard` | Onboarding design is embedded in UX, not a separate step for MVP |
| `seo-audit` | No existing site to audit at launch |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | High | Must confirm market before committing build resources |
| Architect | High | Foundation decisions (tech stack, data model, auth) are hard to change later |
| Build | Very High | Core of the project — multiple features through the full build loop |
| GTM | Medium-High | Need launch strategy but can iterate on marketing |
| Iterate | Medium | Initial iteration cycle; grows over time |

**Common Risks:**
1. **Scope creep in build stage** — MVP grows beyond minimum viable; enforce feature prioritization and size limits
2. **Premature scaling architecture** — Over-engineering for scale that may never arrive; keep architecture simple until validated
3. **Ignoring unit economics** — Building without understanding CAC/LTV; run fn-model early
4. **Auth/security gaps** — SaaS requires robust auth; lc-check must cover authentication, authorization, and data isolation
5. **Launch without analytics** — Shipping without bi-instrumentation means no data to iterate on

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Primary track — validate, architect, build |
| Growth & Marketing Prep | Yes | Starts in parallel with late build stage |
| Quality & Operations | Yes | QA, ops-setup, monitoring throughout |
| Brand & Experience | Yes | UX, design system, brand positioning |

**Estimated Timeline Range:** 8-16 weeks

**Pipeline Template:**

```
Stage 1: Validate
  Skills: bp-validate, outcome, bp-metrics, fn-model
  Inputs: idea description, market context
  Outputs: validation-report.md, outcome.md, kpi-definitions.md, unit-economics.md
  Acceptance:
    - Market validation report identifies TAM > $10M or clear niche
    - KPIs defined with measurement plan
    - Unit economics show viable path to profitability
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: pm-discovery, ur-research, de-architecture, de-brainstorm, lc-check, ops-setup
  Inputs: validation artifacts, outcome.md
  Outputs: initiative-brief.md, research-synthesis.md, system-design.md, ADRs, compliance-report.md, CI/CD config
  Acceptance:
    - Initiative brief defines user segments and problem framing
    - At least 2 ADRs produced (tech stack, database)
    - System design covers auth, data model, API structure
    - Compliance report addresses data handling requirements
    - CI/CD pipeline operational
  Gate: Architecture Review (AC approval required)

Stage 3: Build (per feature)
  Skills: pm-spec, ux-design, bi-instrumentation, ds-system, mk-content (copy), de-implement, de-review, qa-test
  Inputs: initiative-brief.md, research-synthesis.md, system-design.md
  Outputs: feature-spec.md, wireframes, instrumentation-plan.md, design-tokens, source code, review-report.md, test-results.md
  Acceptance:
    - Each feature passes de-review with no HIGH findings
    - Each feature passes qa-test with no critical failures
    - Instrumentation verified: KPI events firing
    - User-facing copy reviewed and approved
  Gate: none (per-feature acceptance within stage)

Stage 4: Deploy
  Skills: ops-deploy (staging), ops-deploy (production)
  Inputs: source code, CI/CD config, qa-test results
  Outputs: staging URL, production URL, health-check results
  Acceptance:
    - Staging deployment passes health checks
    - Experience review confirms user journeys work
    - Production deployment passes health checks
    - Completion checklist run with zero critical FAIL items
  Gate: Launch Ready (AC approval required)

Stage 5: GTM
  Skills: mk-strategy, seo-strategy, mk-content, mk-email, sl-funnel, sl-outreach, pb-strategy, pb-post
  Inputs: outcome.md, production URL, validation artifacts
  Outputs: channel-plan.md, seo-plan.md, content pieces, email sequences, funnel-design.md, outreach sequences, brand-positioning.md, social posts
  Acceptance:
    - Marketing strategy covers at least 3 channels
    - SEO strategy identifies primary keyword clusters
    - At least 2 content pieces ready for launch day
    - Email sequence of 3+ emails ready
    - Sales funnel defined with conversion targets
  Gate: GTM Ready (AC approval required)

Stage 6: Iterate
  Skills: cs-feedback, bi-analyze, an-experiment, checkpoint, fn-track, retro
  Inputs: production data, user feedback, financial data
  Outputs: feedback-analysis.md, analytics-report.md, experiment-designs, checkpoint-report.md, financial-tracking.md, retro-report.md
  Acceptance:
    - Feedback themes identified and prioritized
    - Product analytics report covers primary KPIs
    - At least one experiment designed for optimization
  Gate: none (continuous loop)
```

---

## 2. API/Backend Service

**Archetype:** A headless API or backend service with no user-facing UI. Consumers are other developers or internal systems. Focus is on architecture, reliability, documentation, and testing.

**Typical Size:** M / L

**Domains Needed:** AC, BP, PM, DE, QA, BI, OPS, LC, PR

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `bp-metrics` | Define API adoption and reliability KPIs |
| `pm-discovery` | Frame the API's purpose, consumers, and constraints |
| `de-architecture` | Critical — API design, data model, auth, rate limiting |
| `de-brainstorm` | Requirements per endpoint group |
| `lc-check` | API data handling, rate limiting, terms of use |
| `ops-setup` | CI/CD, containerization, monitoring |
| `pm-spec` | Endpoint specifications |
| `bi-instrumentation` | API usage tracking (requests, errors, latency) |
| `de-implement` | Core development |
| `de-review` | Code quality, API consistency |
| `qa-test` | Contract testing, load testing, integration testing |
| `ops-deploy` | Staging and production deployment |
| `ops-monitor` | API health monitoring, alerting |
| `pr-document` | API documentation (OpenAPI spec, guides) |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `ux-design` | No visual UI to design |
| `ds-system` | No design system needed |
| `mk-strategy` | API marketing typically handled differently (developer relations) |
| `mk-content` | No marketing content for a backend service |
| `mk-email` | No email campaigns |
| `seo-strategy` | No SEO relevance |
| `seo-audit` | No website to audit |
| `sl-funnel` | No direct sales funnel |
| `sl-outreach` | No outreach campaigns |
| `pb-strategy` | No brand positioning needed |
| `pb-post` | No social media promotion |
| `cs-feedback` | Feedback comes through developer channels, not formal analysis |
| `cs-onboard` | No user onboarding |
| `ur-research` | API consumers are known developers, not end users |
| `fn-model` | Unit economics less relevant for internal/infrastructure services |
| `an-experiment` | No A/B testing on APIs |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low-Medium | Quick validation — is this API needed? |
| Architect | Very High | API contract design drives everything downstream |
| Build | High | Implementation with heavy testing focus |
| GTM | Low | No marketing — focus on documentation |
| Iterate | Medium | Monitor, fix, optimize based on usage data |

**Common Risks:**
1. **API contract instability** — Changing endpoints after consumers integrate; freeze contract early with versioning strategy
2. **Missing error handling** — APIs must handle edge cases gracefully; qa-test must cover error paths
3. **Performance bottlenecks** — Load testing deferred until too late; include load tests in qa-test
4. **Insufficient documentation** — Developers cannot consume what they cannot understand; pr-document is mandatory
5. **Authentication gaps** — API auth (JWT, API keys, OAuth) must be designed in architecture phase

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Architecture, build, test |
| Growth & Marketing Prep | No | Not applicable |
| Quality & Operations | Yes | Heavy — QA, ops, monitoring |
| Brand & Experience | No | No UI or brand elements |

**Estimated Timeline Range:** 4-10 weeks

**Pipeline Template:**

```
Stage 1: Validate
  Skills: outcome, bp-metrics
  Inputs: API purpose description, consumer requirements
  Outputs: outcome.md, kpi-definitions.md
  Acceptance:
    - Outcome defines API purpose and target consumers
    - KPIs cover uptime, latency, error rate, adoption
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: pm-discovery, de-architecture, lc-check, ops-setup
  Inputs: outcome.md, consumer requirements
  Outputs: initiative-brief.md, system-design.md, ADRs, API contract (OpenAPI), compliance-report.md, CI/CD config
  Acceptance:
    - API contract defined with all endpoints, request/response schemas
    - At least 3 ADRs (tech stack, database, auth strategy)
    - Compliance report covers data handling and rate limiting
    - CI/CD pipeline runs tests on push
  Gate: Architecture Review (AC approval required)

Stage 3: Build (per endpoint group)
  Skills: pm-spec, bi-instrumentation, de-implement, de-review, qa-test
  Inputs: API contract, system-design.md, ADRs
  Outputs: endpoint-spec.md, instrumentation-plan.md, source code, review-report.md, test-results.md
  Acceptance:
    - Each endpoint group passes de-review
    - Contract tests verify request/response schemas
    - Integration tests pass for cross-endpoint workflows
    - Load test demonstrates acceptable latency under expected load
  Gate: none (per-group acceptance within stage)

Stage 4: Deploy & Document
  Skills: ops-deploy (staging), qa-test (integration), ops-deploy (production), ops-monitor, pr-document
  Inputs: source code, CI/CD config, API contract
  Outputs: staging URL, production URL, API documentation, monitoring dashboards
  Acceptance:
    - Staging deployment passes all integration tests
    - Production deployment health checks passing
    - API documentation covers all endpoints with examples
    - Monitoring alerts configured for error rate and latency thresholds
  Gate: Launch Ready (AC approval required)

Stage 5: Iterate
  Skills: bi-analyze, ops-monitor, checkpoint
  Inputs: production metrics, API usage data
  Outputs: analytics-report.md, monitoring-report.md, checkpoint-report.md
  Acceptance:
    - API usage patterns analyzed
    - Performance baseline established
    - Error rate within acceptable thresholds
  Gate: none (continuous loop)
```

---

## 3. Content/Marketing Website

**Archetype:** A multi-page marketing or corporate website designed to attract visitors, communicate value, and drive conversions. Content and design are the primary focus, with SEO as a critical driver.

**Typical Size:** M

**Domains Needed:** AC, BP, PM, UX, DE, QA, OPS, MK, SEO, PB, CS, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `bp-metrics` | Define conversion and traffic KPIs |
| `pm-discovery` | Frame the website's purpose and audience |
| `de-architecture` | Site architecture, CMS selection, hosting |
| `ops-setup` | CI/CD, deployment pipeline |
| `ux-design` | Page layouts, navigation, user flows |
| `ds-system` | Design tokens, typography, color system |
| `seo-strategy` | Keyword research, content strategy |
| `mk-strategy` | Marketing plan for driving traffic |
| `mk-content` | Page copy, blog posts, CTAs |
| `de-implement` | Frontend development |
| `de-review` | Code quality |
| `qa-test` | Cross-browser, responsive, accessibility testing |
| `ops-deploy` | Staging and production deployment |
| `seo-audit` | Post-launch technical SEO audit |
| `mk-email` | Newsletter or lead capture sequences |
| `pb-post` | Launch announcements |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Marketing site validates the business, not the other way around |
| `fn-model` | No direct revenue model for marketing site |
| `ur-research` | Audience is known; user research is embedded in marketing strategy |
| `sl-funnel` | No direct sales process (unless lead gen — add if needed) |
| `sl-outreach` | No outbound sales |
| `lc-check` | Minimal legal requirements unless collecting data (add if forms exist) |
| `bi-instrumentation` | Google Analytics or similar covers basic needs |
| `pr-map` | No process to map |
| `pr-automate` | No workflows to automate |
| `pr-document` | No SOPs needed |
| `cs-onboard` | No product onboarding |
| `an-experiment` | Defer to iteration phase |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low | Quick scope definition — what pages, what purpose |
| Architect | Medium | CMS choice, hosting, site structure |
| Build | High | Design and content are the product |
| GTM | High | SEO, content marketing, social launch |
| Iterate | Medium | Content updates, SEO optimization |

**Common Risks:**
1. **Content bottleneck** — Copy not ready when design is; start mk-content in parallel with ux-design
2. **SEO afterthought** — SEO must inform content structure from the start, not be applied after
3. **Performance issues** — Image-heavy sites need optimization; qa-test must cover performance
4. **Mobile responsiveness gaps** — Design looks great on desktop, breaks on mobile; test across viewports
5. **Stale content post-launch** — No plan for content updates; establish content calendar in mk-strategy

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Architecture, build |
| Growth & Marketing Prep | Yes | SEO and content strategy start early |
| Quality & Operations | Yes | QA, deployment |
| Brand & Experience | Yes | Heavy — UX, design system, brand voice |

**Estimated Timeline Range:** 4-8 weeks

**Pipeline Template:**

```
Stage 1: Validate
  Skills: outcome, bp-metrics
  Inputs: website purpose, audience description
  Outputs: outcome.md, kpi-definitions.md
  Acceptance:
    - Outcome defines target audience, pages needed, conversion goals
    - KPIs cover traffic, bounce rate, conversion rate
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect & Strategy
  Skills: pm-discovery, de-architecture, seo-strategy, mk-strategy, ops-setup
  Inputs: outcome.md, brand context
  Outputs: initiative-brief.md, system-design.md, site-structure.md, seo-plan.md, channel-plan.md, CI/CD config
  Acceptance:
    - Site structure defined (pages, navigation hierarchy)
    - CMS or static site generator chosen with ADR
    - SEO keyword clusters identified
    - Marketing plan covers launch and ongoing promotion
  Gate: Architecture Review (AC approval required)

Stage 3: Design
  Skills: ux-design, ds-system
  Inputs: site-structure.md, seo-plan.md, brand context
  Outputs: wireframes, user-flows, design-tokens.json, component-specs
  Acceptance:
    - Wireframes for all key pages (home, about, product, contact)
    - Design system covers typography, colors, spacing, components
    - Mobile-first responsive design specified
  Gate: none (AC reviews designs inline)

Stage 4: Content & Build
  Skills: mk-content, de-implement, de-review, qa-test
  Inputs: wireframes, design-tokens, seo-plan.md
  Outputs: page copy, source code, review-report.md, test-results.md
  Acceptance:
    - All page copy written and SEO-optimized
    - Implementation matches wireframes
    - Cross-browser testing passes (Chrome, Firefox, Safari)
    - Responsive testing passes (desktop, tablet, mobile)
    - Accessibility audit passes WCAG 2.1 AA
  Gate: none (per-page acceptance within stage)

Stage 5: Deploy
  Skills: ops-deploy (staging), ops-deploy (production), seo-audit
  Inputs: source code, CI/CD config
  Outputs: staging URL, production URL, seo-audit-report.md
  Acceptance:
    - Staging deployment passes visual review
    - Production deployment health checks passing
    - Technical SEO audit passes (meta tags, sitemap, robots.txt, schema markup)
  Gate: Launch Ready (AC approval required)

Stage 6: GTM & Iterate
  Skills: mk-email, pb-post, mk-content (ongoing), seo-audit (periodic), checkpoint
  Inputs: production URL, channel-plan.md
  Outputs: email sequences, social posts, new content, audit reports
  Acceptance:
    - Launch announcement published
    - Email capture sequence active
    - Content calendar established for ongoing updates
  Gate: none (continuous loop)
```

---

## 4. Landing Page / Single Product Page

**Archetype:** A single-page or minimal multi-page site focused on one product, offer, or campaign. The goal is conversion — sign-ups, purchases, or leads. Minimal pipeline with heavy emphasis on design, copy, and SEO.

**Typical Size:** S / M

**Domains Needed:** AC, UX, DE, QA, OPS, MK, SEO, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `ux-design` | Page layout, hero section, CTA placement |
| `ds-system` | Design tokens for consistent styling |
| `seo-strategy` | Landing page SEO (meta tags, structured data, keywords) |
| `mk-content` | Headline, subheadline, body copy, CTA copy |
| `de-implement` | Frontend development |
| `de-review` | Code quality |
| `qa-test` | Cross-browser, responsive, performance |
| `ops-deploy` | Deployment |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Landing page IS the validation tool |
| `bp-metrics` | KPIs are simple (conversion rate, bounce rate) — define inline |
| `fn-model` | No complex financial model needed |
| `pm-discovery` | Scope is self-evident |
| `ur-research` | Audience is known from the offer |
| `de-architecture` | No complex architecture — single page |
| `de-brainstorm` | No feature brainstorming needed |
| `lc-check` | Minimal legal unless collecting PII |
| `ops-setup` | Minimal ops — static hosting |
| `bi-instrumentation` | Basic analytics (GA/Plausible) sufficient |
| `mk-strategy` | Marketing strategy is the landing page itself |
| `mk-email` | Add if email capture is part of the page |
| `sl-funnel` | Landing page IS the top of funnel |
| `sl-outreach` | Not applicable |
| `pb-strategy` | Not applicable for product landing page |
| `pb-post` | Add if social promotion is planned |
| `pr-map` | Not applicable |
| `pr-automate` | Not applicable |
| `pr-document` | Not applicable |
| `cs-feedback` | Not applicable at launch |
| `cs-onboard` | Not applicable |
| `an-experiment` | Defer to post-launch A/B testing |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Minimal | Quick outcome definition only |
| Architect | Low | No complex architecture |
| Build | Very High | Design + copy + implementation are the entire deliverable |
| GTM | Low | The page itself is the marketing asset |
| Iterate | Medium | A/B test headlines, CTAs, layout |

**Common Risks:**
1. **Weak copy** — Landing page lives or dies by its copy; mk-content must produce multiple headline variants
2. **Slow page load** — Landing pages must load in under 2 seconds; optimize images, minimize JS
3. **Poor mobile experience** — Majority of traffic may be mobile; test responsiveness thoroughly
4. **Missing analytics** — Cannot optimize what is not measured; ensure basic conversion tracking
5. **No clear CTA** — Page must have one primary action; avoid competing CTAs

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Build the page |
| Growth & Marketing Prep | Partial | SEO and copy only |
| Quality & Operations | Yes | QA, deployment |
| Brand & Experience | Yes | Design is everything |

**Estimated Timeline Range:** 1-3 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome
  Inputs: offer description, target audience
  Outputs: outcome.md
  Acceptance:
    - Page purpose, target audience, and primary CTA defined
    - Conversion goal stated (sign-ups, purchases, leads)
  Gate: none

Stage 2: Design & Content
  Skills: ux-design, ds-system, seo-strategy, mk-content
  Inputs: outcome.md, brand assets
  Outputs: wireframe, design-tokens.json, keyword-targets.md, page copy
  Acceptance:
    - Wireframe shows clear visual hierarchy and CTA placement
    - Design tokens cover page styling
    - SEO meta tags and keywords identified
    - Headline, body copy, and CTA copy written
  Gate: AC approval of design and copy

Stage 3: Build & Test
  Skills: de-implement, de-review, qa-test
  Inputs: wireframe, design-tokens, page copy
  Outputs: source code, review-report.md, test-results.md
  Acceptance:
    - Implementation matches wireframe
    - Page loads in under 2 seconds
    - Responsive across desktop, tablet, mobile
    - Cross-browser testing passes
    - Accessibility: headings, alt text, contrast ratios pass
  Gate: none

Stage 4: Deploy
  Skills: ops-deploy
  Inputs: source code
  Outputs: production URL
  Acceptance:
    - Production URL accessible
    - Analytics tracking verified
    - SSL certificate active
  Gate: Launch Ready (AC approval required)
```

---

## 5. Open Source Library

**Archetype:** A reusable code library or framework published as open source. No visual UI, no marketing funnel, no sales. Focus is on architecture quality, thorough testing, excellent documentation, and developer experience.

**Typical Size:** M / L

**Domains Needed:** AC, PM, DE, QA, OPS, PR, LC

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Define the library's purpose, scope, and target developers |
| `de-architecture` | API design, module structure, extensibility patterns |
| `de-brainstorm` | Requirements for core API surface |
| `lc-check` | License selection (MIT, Apache 2.0, GPL), contribution agreement |
| `pm-spec` | API surface specification |
| `de-implement` | Core development |
| `de-review` | Code quality, API consistency, documentation quality |
| `qa-test` | Unit tests, integration tests, compatibility matrix |
| `ops-setup` | CI/CD for testing, publishing, changelog generation |
| `ops-deploy` | Publishing to package registry (npm, PyPI, etc.) |
| `pr-document` | README, API reference, getting started guide, contributing guide |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Open source validation is community adoption, not market analysis |
| `bp-metrics` | Stars, downloads, contributors are tracked by platform, not KPI framework |
| `fn-model` | No revenue model (unless dual-licensed — add if needed) |
| `ur-research` | Developer feedback comes through issues and discussions |
| `ux-design` | No visual UI |
| `ds-system` | No design system |
| `mk-strategy` | No marketing campaigns (developer relations instead) |
| `mk-content` | README and docs serve as marketing |
| `mk-email` | No email campaigns |
| `seo-strategy` | Not applicable |
| `seo-audit` | Not applicable |
| `sl-funnel` | No sales funnel |
| `sl-outreach` | No outreach |
| `pb-strategy` | Optional — add if maintainer wants personal brand |
| `pb-post` | Optional — add for launch announcement |
| `bi-instrumentation` | No product analytics |
| `cs-feedback` | Feedback via GitHub issues |
| `cs-onboard` | Onboarding via documentation |
| `an-experiment` | No A/B testing |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low | Quick scope: what problem does this library solve? |
| Architect | Very High | API design is the product — bad API means no adoption |
| Build | Very High | Implementation + testing + documentation are the deliverables |
| GTM | Low | README and a launch post suffice |
| Iterate | High | Community feedback drives rapid iteration |

**Common Risks:**
1. **Breaking API changes** — Semver violations destroy trust; design API carefully before publishing v1.0
2. **Insufficient test coverage** — Libraries must be more reliable than application code; aim for >90% coverage
3. **Poor documentation** — Developers will not adopt what they cannot understand; pr-document is critical
4. **License incompatibility** — Wrong license blocks enterprise adoption; lc-check must evaluate license implications
5. **Missing contribution guidelines** — No CONTRIBUTING.md means no contributors; include in pr-document

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Architecture, build, test |
| Growth & Marketing Prep | No | Docs serve as marketing |
| Quality & Operations | Yes | Testing, CI/CD, publishing pipeline |
| Brand & Experience | No | No UI or brand elements |

**Estimated Timeline Range:** 4-10 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome, pm-discovery
  Inputs: library idea, target developer audience
  Outputs: outcome.md, initiative-brief.md
  Acceptance:
    - Library purpose and scope clearly defined
    - Target developer audience identified
    - Competitive landscape (existing libraries) mapped
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: de-architecture, de-brainstorm, lc-check, ops-setup
  Inputs: initiative-brief.md
  Outputs: system-design.md, ADRs, API surface draft, license-decision.md, CI/CD config
  Acceptance:
    - API surface designed with usage examples
    - Module structure defined
    - License selected with rationale
    - CI runs tests, linting, and type checking on push
    - Publishing pipeline configured (dry run)
  Gate: Architecture Review (AC approval required)

Stage 3: Build
  Skills: pm-spec, de-implement, de-review, qa-test
  Inputs: API surface draft, system-design.md
  Outputs: source code, review-report.md, test-results.md
  Acceptance:
    - Core API implemented matching spec
    - Test coverage > 90%
    - Code review passes with no HIGH findings
    - Type definitions complete (if applicable)
    - No circular dependencies
  Gate: none (per-module acceptance within stage)

Stage 4: Document & Publish
  Skills: pr-document, ops-deploy (publish to registry)
  Inputs: source code, API spec
  Outputs: README.md, API reference, getting-started guide, CONTRIBUTING.md, published package
  Acceptance:
    - README covers installation, quick start, API overview
    - API reference documents every public function/class
    - Getting started guide walks through common use case
    - CONTRIBUTING.md covers dev setup, testing, and PR process
    - Package published to registry successfully
  Gate: Launch Ready (AC approval required)

Stage 5: Iterate
  Skills: de-review (community PRs), qa-test (regression), checkpoint
  Inputs: community issues, PRs, usage feedback
  Outputs: review-reports, test-results, changelog
  Acceptance:
    - Community issues triaged
    - PRs reviewed for quality and API consistency
    - Regression tests pass after changes
  Gate: none (continuous loop)
```

---

## 6. E-commerce Store

**Archetype:** An online store selling physical or digital products. Requires full pipeline with emphasis on UX (shopping experience), legal compliance (payments, consumer protection), operations (fulfillment, inventory), and conversion optimization.

**Typical Size:** L

**Domains Needed:** AC, BP, PM, UX, DE, QA, BI, OPS, MK, SEO, SL, FN, LC, CS, DS, AN

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Validate product-market fit and pricing |
| `bp-metrics` | E-commerce KPIs (AOV, conversion rate, cart abandonment) |
| `fn-model` | Unit economics with COGS, shipping, margins |
| `pm-discovery` | Define shopping experience requirements |
| `de-architecture` | Payment processing, inventory, order management |
| `lc-check` | Consumer protection, payment compliance (PCI DSS), tax obligations, refund policy |
| `ops-setup` | CI/CD, deployment |
| `ux-design` | Product pages, checkout flow, account management |
| `ds-system` | Design system for consistent storefront |
| `seo-strategy` | Product SEO, category SEO |
| `bi-instrumentation` | E-commerce event tracking (add to cart, checkout, purchase) |
| `mk-content` | Product descriptions, category copy |
| `de-implement` | Storefront development |
| `de-review` | Code quality, security review |
| `qa-test` | Checkout flow testing, payment testing, mobile testing |
| `ops-deploy` | Staging and production |
| `mk-strategy` | Launch marketing plan |
| `mk-email` | Abandoned cart emails, post-purchase sequences |
| `seo-audit` | Post-launch technical SEO |
| `sl-funnel` | Conversion funnel optimization |
| `cs-onboard` | Post-purchase experience, support flow |
| `an-experiment` | A/B tests on product pages, checkout |
| `cs-feedback` | Customer feedback analysis |
| `fn-track` | Revenue and margin tracking |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `ur-research` | Customer research is embedded in bp-validate for e-commerce |
| `sl-outreach` | No cold outreach — customers come through marketing |
| `pb-strategy` | Brand is the store itself, not personal brand |
| `pb-post` | Add if founder wants to promote personally |
| `pr-map` | Fulfillment process mapping — add if complex operations |
| `pr-automate` | Workflow automation — add if order volume justifies |
| `pr-document` | SOPs — add for team-based operations |
| `lc-privacy` | Defer unless handling sensitive personal data beyond standard e-commerce |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | High | Must validate product demand and pricing before building |
| Architect | High | Payment, inventory, and order systems are critical infrastructure |
| Build | Very High | Shopping experience is the product |
| GTM | High | Marketing drives traffic; email drives repeat purchases |
| Iterate | High | Continuous optimization of conversion funnel |

**Common Risks:**
1. **Payment integration failures** — PCI compliance and payment gateway bugs can block revenue; test payment flows thoroughly
2. **Checkout abandonment** — Complex checkout kills conversion; ux-design must optimize checkout to minimal steps
3. **Inventory sync issues** — Stock discrepancies cause overselling; de-architecture must handle inventory atomically
4. **Tax calculation errors** — Tax rules vary by jurisdiction; lc-check must identify tax requirements
5. **Mobile checkout friction** — Majority of e-commerce traffic is mobile; mobile checkout must be seamless

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Storefront, checkout, order management |
| Growth & Marketing Prep | Yes | SEO, email sequences, launch marketing |
| Quality & Operations | Yes | Payment testing, deployment, monitoring |
| Brand & Experience | Yes | Design system, shopping experience |

**Estimated Timeline Range:** 8-14 weeks

**Pipeline Template:**

```
Stage 1: Validate
  Skills: bp-validate, outcome, bp-metrics, fn-model
  Inputs: product idea, market context, pricing assumptions
  Outputs: validation-report.md, outcome.md, kpi-definitions.md, unit-economics.md
  Acceptance:
    - Product demand validated
    - Pricing strategy defined with margin analysis
    - E-commerce KPIs defined (AOV, conversion rate, cart abandonment, repeat purchase rate)
    - Unit economics show viable margins after COGS, shipping, payment fees
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: pm-discovery, de-architecture, lc-check, ops-setup
  Inputs: outcome.md, validation artifacts
  Outputs: initiative-brief.md, system-design.md, ADRs, compliance-report.md, CI/CD config
  Acceptance:
    - Shopping flow defined (browse, cart, checkout, confirmation, account)
    - Payment gateway selected with PCI compliance plan
    - Inventory management approach documented
    - Tax and consumer protection requirements identified
    - CI/CD operational
  Gate: Architecture Review (AC approval required)

Stage 3: Design
  Skills: ux-design, ds-system, seo-strategy
  Inputs: initiative-brief.md, system-design.md
  Outputs: wireframes, design-tokens.json, seo-plan.md
  Acceptance:
    - Product page, category page, cart, checkout wireframes complete
    - Checkout flow optimized to minimal steps
    - Design system covers all storefront components
    - Product and category SEO strategy defined
  Gate: Design Review (AC approval required)

Stage 4: Build (per feature group)
  Skills: bi-instrumentation, mk-content, de-implement, de-review, qa-test
  Inputs: wireframes, design-tokens, seo-plan.md
  Outputs: instrumentation-plan.md, product copy, source code, review-report.md, test-results.md
  Acceptance:
    - E-commerce events tracked (view product, add to cart, begin checkout, purchase)
    - Product descriptions and category copy written
    - Payment flow works end-to-end (test mode)
    - Mobile checkout tested and optimized
    - Security review covers payment handling
  Gate: none (per-feature acceptance within stage)

Stage 5: Deploy
  Skills: ops-deploy (staging), ops-deploy (production)
  Inputs: source code, CI/CD config
  Outputs: staging URL, production URL
  Acceptance:
    - Staging: full purchase flow works with test payments
    - Production: real payment processing verified
    - SSL active, security headers configured
    - Completion checklist (e-commerce type) passes
  Gate: Launch Ready (AC approval required)

Stage 6: GTM
  Skills: mk-strategy, mk-email, seo-audit, sl-funnel, cs-onboard
  Inputs: production URL, outcome.md
  Outputs: channel-plan.md, email sequences, seo-audit-report.md, funnel-design.md, onboarding-flow.md
  Acceptance:
    - Marketing plan covers paid and organic channels
    - Abandoned cart email sequence active
    - Post-purchase email sequence active
    - Technical SEO audit passes
    - Post-purchase customer experience defined
  Gate: GTM Ready (AC approval required)

Stage 7: Iterate
  Skills: cs-feedback, bi-analyze, an-experiment, fn-track, checkpoint
  Inputs: sales data, customer feedback, analytics
  Outputs: feedback-analysis.md, analytics-report.md, experiment-designs, financial-tracking.md
  Acceptance:
    - Conversion funnel analyzed with drop-off points identified
    - At least one A/B test designed for checkout optimization
    - Customer feedback themes prioritized
  Gate: none (continuous loop)
```

---

## 7. Internal Tool / Admin Dashboard

**Archetype:** A tool used by internal teams (operations, support, management) to manage business processes. No external marketing, no SEO, no sales — but UX matters because internal users deserve good tools. Focus on functionality, reliability, and access control.

**Typical Size:** M / L

**Domains Needed:** AC, PM, UX, DE, QA, BI, OPS, LC, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Frame the internal workflow problem |
| `de-architecture` | System design with access control, role management |
| `de-brainstorm` | Requirements per workflow module |
| `lc-check` | Internal data access policies, role-based permissions |
| `ops-setup` | CI/CD, deployment to internal infrastructure |
| `pm-spec` | Feature specs per module |
| `ux-design` | Dashboard layouts, data tables, forms, workflows |
| `ds-system` | Internal UI component library |
| `bi-instrumentation` | Usage tracking to understand adoption |
| `de-implement` | Core development |
| `de-review` | Code quality, security review |
| `qa-test` | Functional testing, permission testing |
| `ops-deploy` | Internal deployment |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Internal tool — no market validation needed |
| `bp-metrics` | KPIs are operational metrics, defined inline |
| `fn-model` | No revenue model |
| `ur-research` | Users are known team members — talk to them directly |
| `mk-strategy` | No external marketing |
| `mk-content` | No marketing content |
| `mk-email` | No email campaigns |
| `seo-strategy` | No SEO relevance |
| `seo-audit` | No public website |
| `sl-funnel` | No sales funnel |
| `sl-outreach` | No outreach |
| `pb-strategy` | No personal brand |
| `pb-post` | No social promotion |
| `cs-feedback` | Feedback comes from internal users directly |
| `cs-onboard` | Onboarding is internal training |
| `an-experiment` | No A/B testing for internal tools |
| `pr-map` | Add if the tool replaces an existing manual process |
| `pr-automate` | Add if automation is the tool's purpose |
| `pr-document` | Add if multiple teams will maintain the tool |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low | Internal need is typically already established |
| Architect | High | Access control and data model are critical |
| Build | Very High | Functional depth matters more than visual polish |
| GTM | None | No go-to-market |
| Iterate | High | Internal users give direct feedback for rapid iteration |

**Common Risks:**
1. **Permission model gaps** — Internal tools often handle sensitive data; role-based access must be designed in architecture
2. **UX neglect** — "It's internal" is not an excuse for bad UX; internal users deserve usable tools
3. **Scope creep from stakeholders** — Internal tool requests pile up; enforce feature prioritization
4. **Data integrity issues** — Admin tools can corrupt data if write operations lack validation; qa-test must cover data mutations
5. **No adoption tracking** — Tool gets built but not used; bi-instrumentation reveals if teams actually adopt it

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Architecture, build, test |
| Growth & Marketing Prep | No | No external marketing |
| Quality & Operations | Yes | QA, deployment, permissions testing |
| Brand & Experience | Partial | UX and design system only — no brand positioning |

**Estimated Timeline Range:** 4-10 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome, pm-discovery
  Inputs: internal workflow problem description, stakeholder requirements
  Outputs: outcome.md, initiative-brief.md
  Acceptance:
    - Workflow problem clearly framed
    - Target users (roles) identified
    - Success criteria defined (time saved, errors reduced)
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: de-architecture, de-brainstorm, lc-check, ops-setup
  Inputs: initiative-brief.md
  Outputs: system-design.md, ADRs, permission-model.md, compliance-report.md, CI/CD config
  Acceptance:
    - Data model defined
    - Role-based permission model documented
    - At least 2 ADRs (tech stack, auth/permissions strategy)
    - Internal data access compliance reviewed
    - CI/CD pipeline operational for internal deployment
  Gate: Architecture Review (AC approval required)

Stage 3: Design
  Skills: ux-design, ds-system
  Inputs: initiative-brief.md, system-design.md
  Outputs: wireframes, design-tokens.json, component-specs
  Acceptance:
    - Dashboard layouts, data tables, forms designed
    - Navigation structure defined
    - Design system covers internal UI components
  Gate: none (AC reviews designs inline)

Stage 4: Build (per module)
  Skills: pm-spec, bi-instrumentation, de-implement, de-review, qa-test
  Inputs: wireframes, design-tokens, system-design.md
  Outputs: module-spec.md, instrumentation-plan.md, source code, review-report.md, test-results.md
  Acceptance:
    - Each module passes de-review
    - Permission tests verify role-based access
    - Data mutation operations validated against integrity constraints
    - Usage tracking events instrumented
  Gate: none (per-module acceptance within stage)

Stage 5: Deploy
  Skills: ops-deploy (staging), ops-deploy (production/internal)
  Inputs: source code, CI/CD config
  Outputs: staging URL, production URL
  Acceptance:
    - Staging deployment functional and accessible to pilot users
    - Permission model verified in staging
    - Production deployment accessible to target roles
  Gate: Launch Ready (AC approval required)

Stage 6: Iterate
  Skills: bi-analyze, checkpoint
  Inputs: usage data, internal user feedback
  Outputs: analytics-report.md, checkpoint-report.md
  Acceptance:
    - Adoption metrics tracked (DAU, feature usage)
    - Feedback from pilot users collected and prioritized
  Gate: none (continuous loop)
```

---

## 8. Mobile App (React Native/Flutter)

**Archetype:** A cross-platform mobile application built with React Native, Flutter, or similar framework. Requires the full pipeline with mobile-specific concerns: app store compliance, device testing, push notifications, offline support, and mobile-specific UX patterns.

**Typical Size:** L / XL

**Domains Needed:** AC, BP, PM, UR, UX, DE, QA, BI, OPS, MK, SEO, SL, FN, LC, CS, PB, AN, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Validate mobile app demand |
| `bp-metrics` | Mobile KPIs (DAU, retention, session length, store rating) |
| `fn-model` | Revenue model (subscription, freemium, in-app purchases) |
| `pm-discovery` | Define mobile experience requirements |
| `ur-research` | Mobile user research (device habits, context of use) |
| `de-architecture` | Mobile architecture, API layer, state management, offline support |
| `de-brainstorm` | Requirements per feature |
| `lc-check` | App store policies, data collection transparency, children's privacy (if applicable) |
| `ops-setup` | CI/CD for mobile (build, test, deploy to stores) |
| `pm-spec` | Feature specs for each screen/flow |
| `ux-design` | Mobile UI patterns, gestures, navigation, accessibility |
| `ds-system` | Mobile design system (tokens, components) |
| `bi-instrumentation` | Mobile event tracking (screen views, actions, crashes) |
| `mk-content` | App store listing copy, onboarding copy |
| `de-implement` | Mobile development |
| `de-review` | Code quality, performance review |
| `qa-test` | Device matrix testing, performance testing, offline testing |
| `ops-deploy` | App store submission (TestFlight/Play Console) |
| `mk-strategy` | App launch marketing |
| `mk-email` | User onboarding sequences |
| `seo-strategy` | App Store Optimization (ASO) |
| `sl-funnel` | Conversion funnel (download to activation to retention) |
| `pb-strategy` | Founder/creator brand positioning |
| `pb-post` | Launch announcements |
| `cs-feedback` | App store review analysis |
| `cs-onboard` | In-app onboarding flow design |
| `an-experiment` | A/B tests on onboarding, pricing |
| `bi-analyze` | Post-launch analytics |
| `fn-track` | Revenue tracking |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `seo-audit` | Not applicable — app store, not web |
| `sl-outreach` | No cold outreach for consumer apps |
| `pr-map` | No process mapping needed initially |
| `pr-automate` | No workflow automation |
| `pr-document` | Internal docs embedded in codebase |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | High | App store competition is fierce — validate demand |
| Architect | Very High | Mobile architecture mistakes are expensive to fix |
| Build | Very High | Multiple features with mobile-specific QA |
| GTM | High | App store optimization and launch marketing critical |
| Iterate | Very High | Mobile apps live or die by retention — iterate fast |

**Common Risks:**
1. **App store rejection** — Policy violations delay launch; lc-check must cover both App Store and Play Store guidelines
2. **Performance on low-end devices** — App must work across device spectrum; qa-test must include low-end device testing
3. **Offline mode complexity** — Offline support adds significant architecture complexity; scope offline requirements early
4. **Push notification fatigue** — Over-notifying causes uninstalls; design notification strategy carefully
5. **Platform inconsistencies** — Cross-platform frameworks have platform-specific quirks; qa-test must cover both iOS and Android

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Architecture, build, test |
| Growth & Marketing Prep | Yes | ASO, launch marketing, email onboarding |
| Quality & Operations | Yes | Heavy — device matrix testing, CI/CD for mobile |
| Brand & Experience | Yes | Mobile UX, design system, brand |

**Estimated Timeline Range:** 10-20 weeks

**Pipeline Template:**

```
Stage 1: Validate
  Skills: bp-validate, outcome, bp-metrics, fn-model
  Inputs: app idea, market context, revenue assumptions
  Outputs: validation-report.md, outcome.md, kpi-definitions.md, unit-economics.md
  Acceptance:
    - App demand validated (competitor analysis, user need confirmed)
    - Mobile KPIs defined (DAU, D1/D7/D30 retention, session length)
    - Revenue model defined (subscription tiers, pricing, or free)
    - Unit economics viable after app store commission
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: pm-discovery, ur-research, de-architecture, de-brainstorm, lc-check, ops-setup
  Inputs: outcome.md, validation artifacts
  Outputs: initiative-brief.md, research-synthesis.md, system-design.md, ADRs, compliance-report.md, CI/CD config
  Acceptance:
    - Mobile architecture defined (state management, navigation, API layer)
    - Offline support scope decided
    - App store policy compliance confirmed (iOS + Android)
    - CI/CD builds, tests, and deploys to TestFlight/Play Console
    - At least 3 ADRs (framework, state management, backend/API)
  Gate: Architecture Review (AC approval required)

Stage 3: Build (per feature)
  Skills: pm-spec, ux-design, bi-instrumentation, ds-system, mk-content (copy), de-implement, de-review, qa-test
  Inputs: initiative-brief.md, system-design.md, research-synthesis.md
  Outputs: feature-spec.md, wireframes, instrumentation-plan.md, design-tokens, app copy, source code, review-report.md, test-results.md
  Acceptance:
    - Each feature passes de-review
    - Mobile UX patterns followed (gestures, navigation, accessibility)
    - Device matrix testing passes (at least 3 iOS + 3 Android devices/simulators)
    - Performance acceptable on target low-end device
    - Instrumentation events firing correctly
  Gate: none (per-feature acceptance within stage)

Stage 4: Deploy
  Skills: ops-deploy (TestFlight/internal), ops-deploy (App Store/Play Store)
  Inputs: source code, CI/CD config, app store assets
  Outputs: TestFlight build, store listings
  Acceptance:
    - TestFlight/internal build distributed to beta testers
    - App store listing copy and screenshots prepared
    - App store submission approved (no rejection)
  Gate: Launch Ready (AC approval required)

Stage 5: GTM
  Skills: mk-strategy, seo-strategy (ASO), mk-email, mk-content, sl-funnel, pb-strategy, pb-post, cs-onboard
  Inputs: production app, outcome.md
  Outputs: channel-plan.md, aso-strategy.md, email sequences, content pieces, funnel-design.md, brand-positioning.md, social posts, onboarding-flow.md
  Acceptance:
    - App Store Optimization complete (keywords, description, screenshots)
    - Launch marketing plan covers at least 3 channels
    - In-app onboarding flow designed
    - Email onboarding sequence active
  Gate: GTM Ready (AC approval required)

Stage 6: Iterate
  Skills: cs-feedback (app store reviews), bi-analyze, an-experiment, fn-track, checkpoint
  Inputs: store reviews, usage data, revenue data
  Outputs: feedback-analysis.md, analytics-report.md, experiment-designs, financial-tracking.md
  Acceptance:
    - App store rating monitored
    - Retention cohorts analyzed (D1, D7, D30)
    - At least one experiment designed for onboarding optimization
  Gate: none (continuous loop)
```

---

## 9. Documentation Site

**Archetype:** A dedicated documentation website for a product, library, or internal knowledge base. Content structure, searchability, and maintainability are the primary concerns. Minimal backend complexity.

**Typical Size:** S / M

**Domains Needed:** AC, UX, DE, QA, OPS, SEO, DS, PR

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `de-architecture` | Documentation framework selection, content organization |
| `ux-design` | Navigation, search, information hierarchy, reading experience |
| `ds-system` | Design tokens for consistent documentation styling |
| `seo-strategy` | Documentation SEO (developer searches, long-tail keywords) |
| `de-implement` | Site implementation |
| `de-review` | Code quality, content rendering |
| `qa-test` | Cross-browser, search functionality, link validation |
| `ops-setup` | CI/CD with automatic rebuild on content changes |
| `ops-deploy` | Deployment |
| `pr-document` | Content writing, style guide, contribution guide |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Documentation site serves an existing product |
| `bp-metrics` | Metrics are simple (page views, search queries) — define inline |
| `fn-model` | No revenue model |
| `pm-discovery` | Scope is defined by the product being documented |
| `ur-research` | User needs are known (find answers quickly) |
| `bi-instrumentation` | Basic analytics sufficient |
| `mk-strategy` | Documentation is the marketing |
| `mk-content` | Content creation handled by pr-document |
| `mk-email` | No email campaigns |
| `sl-funnel` | No sales funnel |
| `sl-outreach` | No outreach |
| `pb-strategy` | Not applicable |
| `pb-post` | Not applicable |
| `lc-check` | Minimal legal requirements |
| `cs-feedback` | Feedback via product channels |
| `cs-onboard` | Documentation IS the onboarding |
| `an-experiment` | No A/B testing |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Minimal | Scope is self-evident |
| Architect | Medium | Framework selection and content structure |
| Build | High | Content creation and site implementation |
| GTM | Low | SEO is the primary acquisition channel |
| Iterate | Medium | Ongoing content updates |

**Common Risks:**
1. **Poor information architecture** — Users cannot find what they need; invest in ux-design for navigation and search
2. **Stale content** — Documentation drifts from product; establish update process in pr-document
3. **Broken links** — Content reorganization breaks links; qa-test must validate all internal and external links
4. **Search quality** — Bad search makes docs unusable; test search with real queries
5. **Contributor friction** — If others need to contribute, the authoring experience must be simple (Markdown, Git-based)

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Site architecture and implementation |
| Growth & Marketing Prep | Partial | SEO strategy only |
| Quality & Operations | Yes | QA, CI/CD |
| Brand & Experience | Partial | UX and design system for reading experience |

**Estimated Timeline Range:** 2-5 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome
  Inputs: product/library being documented, audience (developers, end users, internal team)
  Outputs: outcome.md
  Acceptance:
    - Documentation scope defined (what to document, what to exclude)
    - Target audience identified
    - Content structure outlined (sections, hierarchy)
  Gate: none

Stage 2: Architect
  Skills: de-architecture, ux-design, ds-system, seo-strategy, ops-setup
  Inputs: outcome.md, existing product documentation (if any)
  Outputs: system-design.md, wireframes, design-tokens.json, seo-plan.md, CI/CD config
  Acceptance:
    - Documentation framework selected (Docusaurus, MkDocs, Starlight, etc.)
    - Information architecture defined (sidebar, categories, versioning)
    - Design system covers code blocks, callouts, tables, navigation
    - SEO keywords identified for documentation pages
    - CI/CD rebuilds and deploys on content push
  Gate: Architecture Review (AC approval required)

Stage 3: Build
  Skills: pr-document, de-implement, de-review, qa-test
  Inputs: wireframes, design-tokens, content structure, existing docs
  Outputs: documentation content, source code, review-report.md, test-results.md
  Acceptance:
    - All planned documentation sections written
    - Site renders correctly across browsers
    - Search works with relevant results
    - All internal links valid
    - Mobile reading experience acceptable
  Gate: none (section-by-section acceptance)

Stage 4: Deploy
  Skills: ops-deploy
  Inputs: source code, documentation content
  Outputs: production URL
  Acceptance:
    - Documentation site accessible at target URL
    - Sitemap generated and submitted
    - Analytics tracking active
  Gate: Launch Ready (AC approval required)

Stage 5: Iterate
  Skills: pr-document (updates), seo-strategy (refinement), checkpoint
  Inputs: product changes, user questions, search analytics
  Outputs: updated docs, seo-refinements
  Acceptance:
    - Content update process established
    - Style guide for future contributors documented
  Gate: none (continuous updates)
```

---

## 10. Blog / Content Platform

**Archetype:** A blog or content platform where articles, tutorials, or editorial content are the primary product. SEO and content quality drive growth. May include newsletters, categories, and author profiles.

**Typical Size:** M

**Domains Needed:** AC, PM, UX, DE, QA, OPS, MK, SEO, PB, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Define content strategy, audience, and editorial focus |
| `de-architecture` | CMS selection, content model, taxonomy |
| `ux-design` | Reading experience, article layout, navigation |
| `ds-system` | Typography-heavy design system |
| `seo-strategy` | Content SEO is the primary growth driver |
| `mk-strategy` | Content distribution and promotion strategy |
| `mk-content` | Initial content pieces |
| `de-implement` | Blog platform development |
| `de-review` | Code quality |
| `qa-test` | Cross-browser, responsive, performance (Core Web Vitals) |
| `ops-setup` | CI/CD, deployment |
| `ops-deploy` | Deployment |
| `seo-audit` | Post-launch technical SEO |
| `pb-strategy` | Author/brand positioning |
| `pb-post` | Social promotion of content |
| `mk-email` | Newsletter sequences |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Content validates itself through traffic and engagement |
| `bp-metrics` | Metrics are simple (page views, time on page, subscribers) — define inline |
| `fn-model` | Revenue model is typically ads or sponsorships — simple enough to define inline |
| `ur-research` | Audience research embedded in SEO and content strategy |
| `sl-funnel` | No direct sales (unless monetized — add if needed) |
| `sl-outreach` | No outreach |
| `lc-check` | Minimal legal unless user-generated content |
| `bi-instrumentation` | Basic analytics sufficient |
| `cs-feedback` | Feedback through comments or email |
| `cs-onboard` | No onboarding |
| `an-experiment` | Defer to iteration |
| `pr-map` | No process mapping |
| `pr-automate` | No automation |
| `pr-document` | No SOPs initially |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low | Quick scope definition |
| Architect | Medium | CMS and content model decisions |
| Build | High | Platform + initial content |
| GTM | Very High | Content distribution is the entire growth strategy |
| Iterate | Very High | Continuous content creation drives growth |

**Common Risks:**
1. **Content quality inconsistency** — No editorial standards; establish style guide in mk-strategy
2. **SEO neglect** — Writing without keyword research wastes effort; seo-strategy must come before content creation
3. **Poor reading experience** — Typography, whitespace, and mobile layout matter; ux-design must prioritize readability
4. **Slow page speed** — Image-heavy posts hurt Core Web Vitals; optimize images and lazy-load
5. **No distribution strategy** — "Build it and they will come" does not work; mk-strategy must define channels

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Blog platform build |
| Growth & Marketing Prep | Yes | SEO strategy, content distribution, email |
| Quality & Operations | Yes | QA, deployment |
| Brand & Experience | Yes | Reading experience, design system, author brand |

**Estimated Timeline Range:** 3-6 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome, pm-discovery
  Inputs: blog concept, target audience, content focus
  Outputs: outcome.md, initiative-brief.md
  Acceptance:
    - Editorial focus and target audience defined
    - Content pillars identified (3-5 topic categories)
    - Success metrics defined (page views, subscribers, time on page)
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect & Strategy
  Skills: de-architecture, seo-strategy, mk-strategy, ops-setup
  Inputs: initiative-brief.md
  Outputs: system-design.md, seo-plan.md, channel-plan.md, CI/CD config
  Acceptance:
    - CMS or static site generator selected with ADR
    - Content model defined (posts, categories, tags, authors)
    - SEO keyword clusters identified for initial content
    - Distribution strategy covers at least 2 channels beyond organic search
  Gate: Architecture Review (AC approval required)

Stage 3: Design
  Skills: ux-design, ds-system, pb-strategy
  Inputs: system-design.md, brand context
  Outputs: wireframes, design-tokens.json, brand-positioning.md
  Acceptance:
    - Article page layout optimized for readability
    - Homepage, category pages, and archive designed
    - Typography system defined (heading hierarchy, body text, code blocks)
    - Author/brand voice established
  Gate: none (AC reviews designs inline)

Stage 4: Build & Content
  Skills: mk-content, de-implement, de-review, qa-test
  Inputs: wireframes, design-tokens, seo-plan.md, brand-positioning.md
  Outputs: initial articles, source code, review-report.md, test-results.md
  Acceptance:
    - At least 3-5 initial articles written and SEO-optimized
    - Blog platform renders correctly across browsers and devices
    - Core Web Vitals pass (LCP, FID, CLS)
    - RSS feed functional
    - Newsletter signup functional (if applicable)
  Gate: none

Stage 5: Deploy
  Skills: ops-deploy, seo-audit
  Inputs: source code, content
  Outputs: production URL, seo-audit-report.md
  Acceptance:
    - Blog accessible at target URL
    - Technical SEO passes (sitemap, robots.txt, meta tags, structured data)
    - Analytics tracking active
  Gate: Launch Ready (AC approval required)

Stage 6: GTM & Iterate
  Skills: mk-email, pb-post, mk-content (ongoing), seo-strategy (refinement), checkpoint
  Inputs: production URL, channel-plan.md
  Outputs: newsletter, social posts, ongoing articles, seo-updates
  Acceptance:
    - Newsletter active with initial subscribers
    - Social promotion for launch articles
    - Content calendar established for ongoing publishing
  Gate: none (continuous loop)
```

---

## 11. Portfolio / Personal Brand Site

**Archetype:** A personal website showcasing work, skills, and professional identity. Minimal complexity but high design standards. The site IS the personal brand — every pixel matters.

**Typical Size:** S

**Domains Needed:** AC, UX, DE, QA, OPS, SEO, PB, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `ux-design` | Page layout, portfolio showcase, navigation |
| `ds-system` | Personal design system reflecting brand identity |
| `seo-strategy` | Personal SEO (name recognition, portfolio discovery) |
| `pb-strategy` | Personal brand positioning |
| `de-implement` | Frontend development |
| `de-review` | Code quality |
| `qa-test` | Cross-browser, responsive, performance |
| `ops-deploy` | Deployment |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Personal site — no market validation |
| `bp-metrics` | Metrics are simple (visits, contact form submissions) |
| `fn-model` | No revenue model |
| `pm-discovery` | Scope is self-evident |
| `ur-research` | Audience is known (potential employers, clients, peers) |
| `de-architecture` | No complex architecture — static site |
| `de-brainstorm` | No feature brainstorming |
| `lc-check` | No legal requirements |
| `ops-setup` | Minimal ops — static hosting |
| `bi-instrumentation` | Basic analytics sufficient |
| `mk-strategy` | Personal brand IS the marketing |
| `mk-content` | Portfolio pieces are the content |
| `mk-email` | No email campaigns (unless newsletter — add if needed) |
| `sl-funnel` | No sales funnel |
| `sl-outreach` | No outreach |
| `cs-feedback` | No customer support |
| `cs-onboard` | No onboarding |
| `an-experiment` | No A/B testing |
| `pr-map` | Not applicable |
| `pr-automate` | Not applicable |
| `pr-document` | Not applicable |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Minimal | Quick scope only |
| Architect | Low | Static site, minimal architecture |
| Build | Very High | Design quality is everything |
| GTM | Low | Personal brand channels suffice |
| Iterate | Low | Periodic content updates |

**Common Risks:**
1. **Over-engineering** — Personal sites should be simple; resist adding complex features
2. **Design perfection paralysis** — "Good enough" shipped beats "perfect" in draft; set a deadline
3. **Stale portfolio content** — Site with outdated work looks abandoned; plan for periodic updates
4. **Missing contact path** — No clear way to get in touch defeats the purpose; ensure prominent CTA
5. **Poor mobile experience** — Recruiters and clients browse on mobile; test thoroughly

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Build the site |
| Growth & Marketing Prep | Partial | SEO only |
| Quality & Operations | Partial | QA and deployment |
| Brand & Experience | Yes | Primary focus — design and brand |

**Estimated Timeline Range:** 1-3 weeks

**Pipeline Template:**

```
Stage 1: Define & Brand
  Skills: outcome, pb-strategy
  Inputs: personal goals, target audience, portfolio pieces
  Outputs: outcome.md, brand-positioning.md
  Acceptance:
    - Site purpose defined (job search, freelance, thought leadership)
    - Brand voice and visual identity direction established
    - Portfolio pieces selected
  Gate: none

Stage 2: Design
  Skills: ux-design, ds-system, seo-strategy
  Inputs: brand-positioning.md, portfolio pieces
  Outputs: wireframes, design-tokens.json, seo-plan.md
  Acceptance:
    - Page layouts for home, about, portfolio, contact
    - Design system reflects personal brand
    - SEO targets identified (name, skill keywords)
  Gate: AC approval of design direction

Stage 3: Build & Test
  Skills: de-implement, de-review, qa-test
  Inputs: wireframes, design-tokens, portfolio content
  Outputs: source code, review-report.md, test-results.md
  Acceptance:
    - Implementation matches design
    - Responsive across all viewports
    - Performance: page loads in under 2 seconds
    - Contact form or CTA functional
  Gate: none

Stage 4: Deploy
  Skills: ops-deploy
  Inputs: source code
  Outputs: production URL
  Acceptance:
    - Site live at target domain
    - SSL active
    - Analytics tracking active
  Gate: Launch Ready (AC approval required)
```

---

## 12. Marketplace / Platform

**Archetype:** A two-sided marketplace connecting buyers and sellers (or supply and demand). The most complex archetype — requires solving the chicken-and-egg problem, managing two distinct user experiences, handling transactions, and maintaining trust and safety systems.

**Typical Size:** XL

**Domains Needed:** AC, BP, PM, UR, UX, DE, QA, BI, OPS, MK, SEO, SL, FN, LC, PR, CS, PB, AN, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Critical — must validate both supply and demand sides |
| `bp-metrics` | Two-sided metrics (liquidity, match rate, GMV) |
| `fn-model` | Unit economics with take rate, payment processing costs |
| `pm-discovery` | Frame both buyer and seller experiences |
| `ur-research` | Research both user types |
| `de-architecture` | Complex: matching, transactions, payments, reviews, trust |
| `de-brainstorm` | Requirements per feature area |
| `lc-check` | Payment processing, marketplace liability, consumer protection |
| `lc-privacy` | Two-sided data handling, cross-party data sharing |
| `ops-setup` | CI/CD, deployment, monitoring |
| `pm-spec` | Feature specs for both sides |
| `ux-design` | Two distinct UX flows (buyer + seller) |
| `ds-system` | Shared design system across both experiences |
| `bi-instrumentation` | Two-sided funnel tracking |
| `mk-content` | Copy for both user types |
| `de-implement` | Platform development |
| `de-review` | Code quality, security review |
| `qa-test` | Transaction flow testing, edge cases |
| `ops-deploy` | Staging and production |
| `mk-strategy` | Marketing for both sides (often different channels) |
| `mk-email` | Onboarding sequences for both user types |
| `seo-strategy` | SEO for listings/catalog |
| `sl-funnel` | Conversion funnel for both sides |
| `sl-outreach` | Supply-side recruitment outreach |
| `pb-strategy` | Platform brand positioning |
| `pb-post` | Launch announcements |
| `cs-feedback` | Feedback from both user types |
| `cs-onboard` | Onboarding for both user types |
| `an-experiment` | Matching algorithm optimization, pricing experiments |
| `pr-map` | Trust and safety process, dispute resolution |
| `fn-track` | GMV, take rate, payment tracking |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `pr-automate` | Defer until processes are established |
| `pr-document` | SOPs come after processes stabilize |
| `seo-audit` | Defer to post-launch iteration |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Very High | Must validate both sides — chicken-and-egg problem |
| Architect | Very High | Transaction system, matching, trust — complex infrastructure |
| Build | Very High | Two user experiences, many features |
| GTM | Very High | Must acquire both sides simultaneously |
| Iterate | Very High | Marketplace quality improves with network effects |

**Common Risks:**
1. **Chicken-and-egg problem** — No sellers without buyers, no buyers without sellers; seed one side first with manual effort
2. **Trust and safety gaps** — Fraud, disputes, bad actors; build trust system (reviews, verification) early
3. **Payment complexity** — Split payments, refunds, holds, escrow; de-architecture must address payment flow in detail
4. **Regulatory exposure** — Marketplace liability varies by jurisdiction; lc-check must cover marketplace-specific regulations
5. **Matching quality** — Poor matching drives both sides away; invest in matching algorithm and bi-analyze to measure quality

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Platform build for both sides |
| Growth & Marketing Prep | Yes | Must acquire both supply and demand |
| Quality & Operations | Yes | Trust, safety, payment processing |
| Brand & Experience | Yes | Two distinct experiences unified by one brand |

**Estimated Timeline Range:** 14-24 weeks

**Pipeline Template:**

```
Stage 1: Validate
  Skills: bp-validate, outcome, bp-metrics, fn-model
  Inputs: marketplace concept, supply/demand description
  Outputs: validation-report.md, outcome.md, kpi-definitions.md, unit-economics.md
  Acceptance:
    - Both supply and demand sides validated independently
    - Two-sided KPIs defined (liquidity, match rate, GMV, take rate)
    - Unit economics viable with realistic take rate
    - Chicken-and-egg strategy documented
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: pm-discovery, ur-research, de-architecture, de-brainstorm, lc-check, lc-privacy, ops-setup
  Inputs: outcome.md, validation artifacts
  Outputs: initiative-brief.md, research-synthesis.md, system-design.md, ADRs, compliance-report.md, privacy-assessment.md, CI/CD config
  Acceptance:
    - Both buyer and seller journeys mapped
    - Transaction system designed (payments, escrow, refunds)
    - Matching algorithm approach documented
    - Trust and safety system designed (reviews, verification, dispute resolution)
    - Legal compliance for marketplace operations confirmed
    - Privacy assessment covers cross-party data sharing
  Gate: Architecture Review (AC approval required)

Stage 3: Design
  Skills: ux-design, ds-system
  Inputs: initiative-brief.md, research-synthesis.md, system-design.md
  Outputs: wireframes (buyer + seller), design-tokens.json
  Acceptance:
    - Buyer experience: browse, search, purchase, review
    - Seller experience: listing, dashboard, analytics, payouts
    - Shared components: messaging, profiles, reviews
    - Mobile-responsive design for both experiences
  Gate: Design Review (AC approval required)

Stage 4: Build (phased)
  Phase 4a — Core Platform:
    Skills: pm-spec, bi-instrumentation, mk-content, de-implement, de-review, qa-test
    Focus: User auth, profiles, listing creation, search, basic matching
  Phase 4b — Transaction Layer:
    Skills: pm-spec, de-implement, de-review, qa-test
    Focus: Payment processing, checkout, escrow, payouts
  Phase 4c — Trust & Communication:
    Skills: pm-spec, de-implement, de-review, qa-test
    Focus: Reviews, messaging, verification, dispute resolution
  Acceptance:
    - End-to-end flow works: list → search → match → transact → review
    - Payment flow tested with test transactions
    - Trust system functional (reviews posted, verification works)
    - Two-sided instrumentation verified
  Gate: none (per-phase acceptance)

Stage 5: Deploy
  Skills: ops-deploy (staging), ops-deploy (production)
  Inputs: source code, CI/CD config
  Outputs: staging URL, production URL
  Acceptance:
    - Full marketplace flow works in staging
    - Production deployment with real payment processing
    - Monitoring dashboards for both sides
  Gate: Launch Ready (AC approval required)

Stage 6: GTM
  Skills: mk-strategy, seo-strategy, mk-email, sl-funnel, sl-outreach, pb-strategy, pb-post, cs-onboard, pr-map
  Inputs: production URL, outcome.md
  Outputs: channel-plan.md (per side), seo-plan.md, email sequences (per side), funnel-design.md, outreach sequences, brand-positioning.md, social posts, onboarding-flows (per side), dispute-resolution-process.md
  Acceptance:
    - Marketing strategy covers supply-side acquisition
    - Marketing strategy covers demand-side acquisition
    - Onboarding flows designed for both user types
    - Dispute resolution process documented
    - Supply-side outreach sequences ready
  Gate: GTM Ready (AC approval required)

Stage 7: Iterate
  Skills: cs-feedback, bi-analyze, an-experiment, fn-track, checkpoint
  Inputs: marketplace data, user feedback from both sides
  Outputs: feedback-analysis.md, analytics-report.md, experiment-designs, financial-tracking.md
  Acceptance:
    - Liquidity metrics tracked and analyzed
    - Matching quality measured
    - Both sides' satisfaction tracked
    - At least one experiment designed for matching optimization
  Gate: none (continuous loop)
```

---

## 13. Chrome Extension / Browser Plugin

**Archetype:** A browser extension that enhances web browsing with additional functionality. Has unique constraints: browser API limitations, extension store policies, cross-browser compatibility, and limited UI real estate (popup, sidebar, content scripts).

**Typical Size:** M

**Domains Needed:** AC, PM, UX, DE, QA, OPS, MK, LC, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Define extension purpose and target users |
| `de-architecture` | Extension architecture (background scripts, content scripts, popup, storage) |
| `de-brainstorm` | Requirements per feature |
| `lc-check` | Extension store policies, data collection transparency, permissions justification |
| `pm-spec` | Feature specs |
| `ux-design` | Extension popup, options page, content script UI overlays |
| `ds-system` | Compact design system for extension UI |
| `de-implement` | Extension development |
| `de-review` | Code quality, security review (extension has elevated permissions) |
| `qa-test` | Cross-browser testing, permission testing, performance impact testing |
| `ops-setup` | CI/CD for extension builds |
| `ops-deploy` | Extension store submission |
| `mk-strategy` | Extension store optimization, launch strategy |
| `mk-content` | Store listing copy, screenshots |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Validate through extension store research — quick competitive check inline |
| `bp-metrics` | Metrics are installs, DAU, ratings — define inline |
| `fn-model` | No complex financial model unless premium tier |
| `ur-research` | User research embedded in pm-discovery |
| `bi-instrumentation` | Extension analytics are limited; basic tracking inline |
| `seo-strategy` | Extension discovery is store-based, not SEO |
| `seo-audit` | No website |
| `sl-funnel` | No sales funnel |
| `sl-outreach` | No outreach |
| `pb-strategy` | Not applicable unless building personal brand around extension |
| `pb-post` | Add for launch announcement |
| `mk-email` | No email campaigns |
| `cs-feedback` | Feedback through extension reviews |
| `cs-onboard` | Onboarding embedded in extension UX |
| `an-experiment` | Limited A/B testing in extensions |
| `pr-map` | Not applicable |
| `pr-automate` | Not applicable |
| `pr-document` | Add if open source |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low | Quick competitive check |
| Architect | Very High | Extension architecture has unique constraints |
| Build | Very High | Implementation with browser API constraints |
| GTM | Medium | Extension store optimization |
| Iterate | High | Store reviews drive rapid iteration |

**Common Risks:**
1. **Store rejection** — Policy violations (unnecessary permissions, misleading description); lc-check must cover store policies
2. **Performance impact** — Extensions that slow browsing get uninstalled; qa-test must measure page load impact
3. **Permission over-request** — Requesting broad permissions triggers user distrust; request minimum necessary permissions
4. **Cross-browser incompatibility** — Chrome, Firefox, Edge have API differences; test on all target browsers
5. **Content Security Policy conflicts** — Content scripts may conflict with website CSPs; test on diverse websites

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Extension architecture and build |
| Growth & Marketing Prep | Partial | Store listing optimization |
| Quality & Operations | Yes | Cross-browser QA, store submission |
| Brand & Experience | Partial | Extension UI design |

**Estimated Timeline Range:** 3-8 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome, pm-discovery
  Inputs: extension idea, target users, target browsers
  Outputs: outcome.md, initiative-brief.md
  Acceptance:
    - Extension purpose and value proposition defined
    - Target browsers identified (Chrome, Firefox, Edge, Safari)
    - Required browser permissions listed and justified
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: de-architecture, de-brainstorm, lc-check, ops-setup
  Inputs: initiative-brief.md
  Outputs: system-design.md, ADRs, compliance-report.md, CI/CD config
  Acceptance:
    - Extension architecture defined (background, content, popup, options)
    - Storage strategy documented (local, sync, external API)
    - Permission model documented with justification for each permission
    - Store policies compliance confirmed
    - CI/CD builds extension for all target browsers
  Gate: Architecture Review (AC approval required)

Stage 3: Design & Build
  Skills: ux-design, ds-system, pm-spec, de-implement, de-review, qa-test
  Inputs: system-design.md, ADRs
  Outputs: wireframes, design-tokens, source code, review-report.md, test-results.md
  Acceptance:
    - Extension UI designed for compact form factor
    - Implementation works on all target browsers
    - No measurable page load impact (< 50ms)
    - Security review confirms no data leaks
    - Content scripts tested on top-50 websites
  Gate: none (per-feature acceptance)

Stage 4: Deploy
  Skills: ops-deploy (store submission), mk-content (store listing)
  Inputs: extension package, screenshots, store listing copy
  Outputs: store listing URLs
  Acceptance:
    - Extension submitted to target stores
    - Store listing copy optimized (title, description, screenshots)
    - Extension approved (no rejection)
  Gate: Launch Ready (AC approval required)

Stage 5: Iterate
  Skills: mk-strategy (store optimization), qa-test (regression), checkpoint
  Inputs: store reviews, usage data
  Outputs: optimization-plan.md, test-results, checkpoint-report.md
  Acceptance:
    - Store reviews monitored
    - Critical bugs addressed promptly
    - Store listing optimized based on search data
  Gate: none (continuous loop)
```

---

## 14. CLI Tool

**Archetype:** A command-line interface tool for developers or system administrators. No visual UI beyond terminal output. Focus is on argument parsing, help text, error messages, performance, and documentation.

**Typical Size:** S / M

**Domains Needed:** AC, PM, DE, QA, OPS, PR

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Define the CLI's purpose and target users |
| `de-architecture` | Command structure, argument parsing, config file format |
| `de-brainstorm` | Requirements per command group |
| `pm-spec` | Command specifications |
| `de-implement` | CLI development |
| `de-review` | Code quality, error handling, help text quality |
| `qa-test` | Command testing, edge case testing, error path testing |
| `ops-setup` | CI/CD, cross-platform builds, release pipeline |
| `ops-deploy` | Publishing (Homebrew, npm, pip, cargo, etc.) |
| `pr-document` | README, man pages, command reference |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | CLI validates through developer adoption |
| `bp-metrics` | Metrics are downloads and GitHub stars |
| `fn-model` | No revenue model (usually) |
| `ur-research` | Users are developers — feedback through issues |
| `ux-design` | No visual UI — terminal output is "UX" and is handled in de-implement |
| `ds-system` | No design system |
| `mk-strategy` | No marketing campaigns |
| `mk-content` | README is the marketing |
| `mk-email` | No email |
| `seo-strategy` | Not applicable |
| `seo-audit` | Not applicable |
| `sl-funnel` | No sales |
| `sl-outreach` | No outreach |
| `pb-strategy` | Optional for maintainer brand |
| `pb-post` | Optional for launch announcement |
| `bi-instrumentation` | No product analytics |
| `lc-check` | Add if the tool handles sensitive data |
| `cs-feedback` | Feedback via GitHub issues |
| `cs-onboard` | Onboarding via --help and README |
| `an-experiment` | No A/B testing |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low | Quick scope definition |
| Architect | High | Command structure and argument design |
| Build | Very High | Implementation + testing + documentation |
| GTM | Low | README and release notes suffice |
| Iterate | Medium | Bug fixes, new commands based on feedback |

**Common Risks:**
1. **Poor error messages** — CLI tools must give actionable error messages; qa-test must verify error paths
2. **Inconsistent argument naming** — Flags and arguments must follow conventions (--flag, -f); define in architecture
3. **Missing help text** — Every command and flag needs --help output; pr-document must cover all commands
4. **Cross-platform incompatibility** — File paths, line endings, shell escaping vary; test on target platforms
5. **Breaking changes in updates** — Semver violations frustrate users; design CLI interface carefully

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Architecture, build, test |
| Growth & Marketing Prep | No | README serves as marketing |
| Quality & Operations | Yes | CI/CD, cross-platform testing, release pipeline |
| Brand & Experience | No | No visual brand elements |

**Estimated Timeline Range:** 2-6 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome, pm-discovery
  Inputs: CLI idea, target users, target platforms
  Outputs: outcome.md, initiative-brief.md
  Acceptance:
    - CLI purpose and target audience defined
    - Target platforms identified (macOS, Linux, Windows)
    - Competing tools analyzed
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: de-architecture, de-brainstorm, ops-setup
  Inputs: initiative-brief.md
  Outputs: system-design.md, ADRs, command-tree.md, CI/CD config
  Acceptance:
    - Command structure defined (commands, subcommands, flags)
    - Argument naming conventions documented
    - Config file format specified (if applicable)
    - CI/CD builds for all target platforms
    - Release pipeline configured
  Gate: Architecture Review (AC approval required)

Stage 3: Build
  Skills: pm-spec, de-implement, de-review, qa-test
  Inputs: command-tree.md, system-design.md
  Outputs: source code, review-report.md, test-results.md
  Acceptance:
    - All commands implemented per spec
    - Help text complete for all commands and flags
    - Error messages are actionable (tell user what to do)
    - Tests cover happy paths, edge cases, and error paths
    - Cross-platform testing passes
  Gate: none (per-command acceptance)

Stage 4: Document & Publish
  Skills: pr-document, ops-deploy
  Inputs: source code, command-tree.md
  Outputs: README.md, command-reference.md, published package
  Acceptance:
    - README covers installation, quick start, all commands
    - Man page or command reference generated
    - Package published to target registries
    - Installation instructions verified on all target platforms
  Gate: Launch Ready (AC approval required)

Stage 5: Iterate
  Skills: de-review (contributions), qa-test (regression), checkpoint
  Inputs: user issues, feature requests
  Outputs: review-reports, test-results, changelog
  Acceptance:
    - Issues triaged and prioritized
    - Regression tests pass after changes
  Gate: none (continuous loop)
```

---

## 15. Data Pipeline / ETL

**Archetype:** A system that extracts data from sources, transforms it, and loads it into destinations. No user-facing UI. Focus is on data integrity, reliability, monitoring, error handling, and operational excellence.

**Typical Size:** M / L

**Domains Needed:** AC, PM, DE, QA, BI, OPS, LC, PR

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Define data sources, transformations, and destinations |
| `de-architecture` | Pipeline architecture (batch vs. streaming, orchestration, schema management) |
| `de-brainstorm` | Requirements per pipeline stage |
| `lc-check` | Data governance, PII handling, retention policies |
| `lc-privacy` | Privacy assessment for data being processed |
| `ops-setup` | CI/CD, orchestration tool setup (Airflow, Prefect, etc.) |
| `pm-spec` | Pipeline stage specifications |
| `bi-instrumentation` | Pipeline health metrics (throughput, latency, errors) |
| `de-implement` | Pipeline development |
| `de-review` | Code quality, data integrity review |
| `qa-test` | Data quality tests, schema validation, idempotency tests |
| `ops-deploy` | Pipeline deployment |
| `ops-monitor` | Pipeline health monitoring, alerting |
| `pr-map` | Data flow documentation |
| `pr-document` | Operational runbooks for pipeline failures |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Data pipeline serves an existing business need |
| `bp-metrics` | Pipeline metrics defined inline (throughput, latency, error rate) |
| `fn-model` | No revenue model |
| `ur-research` | No end users |
| `ux-design` | No visual UI |
| `ds-system` | No design system |
| `mk-strategy` | No marketing |
| `mk-content` | No content |
| `mk-email` | No email |
| `seo-strategy` | Not applicable |
| `seo-audit` | Not applicable |
| `sl-funnel` | No sales |
| `sl-outreach` | No outreach |
| `pb-strategy` | Not applicable |
| `pb-post` | Not applicable |
| `cs-feedback` | No customer feedback |
| `cs-onboard` | No onboarding |
| `an-experiment` | No A/B testing |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low | Quick scope definition |
| Architect | Very High | Pipeline architecture drives everything — batch vs. streaming, idempotency, error handling |
| Build | Very High | Data transformations, quality checks, error handling |
| GTM | None | No go-to-market |
| Iterate | High | Pipelines require ongoing maintenance and optimization |

**Common Risks:**
1. **Data quality issues** — Bad data in, bad data out; qa-test must validate data quality at each stage
2. **Schema drift** — Source schemas change without notice; build schema validation and alerting
3. **Idempotency failures** — Re-running a pipeline should not duplicate data; test idempotency explicitly
4. **Silent failures** — Pipeline appears healthy but produces wrong output; bi-instrumentation must track data completeness
5. **PII leakage** — Sensitive data flowing through transformations without masking; lc-privacy must audit data flow

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Pipeline architecture and build |
| Growth & Marketing Prep | No | Not applicable |
| Quality & Operations | Yes | Very heavy — data quality, monitoring, alerting |
| Brand & Experience | No | No UI or brand elements |

**Estimated Timeline Range:** 4-10 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome, pm-discovery
  Inputs: data sources, transformation requirements, destinations
  Outputs: outcome.md, initiative-brief.md
  Acceptance:
    - Data sources identified with access methods
    - Transformation requirements documented
    - Destination schemas defined
    - SLAs defined (freshness, completeness, accuracy)
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: de-architecture, de-brainstorm, lc-check, lc-privacy, ops-setup
  Inputs: initiative-brief.md
  Outputs: system-design.md, ADRs, compliance-report.md, privacy-assessment.md, CI/CD config
  Acceptance:
    - Pipeline architecture selected (batch/streaming, orchestration tool)
    - Schema management strategy defined
    - Error handling and retry strategy documented
    - Idempotency approach documented
    - PII handling and masking requirements identified
    - CI/CD configured for pipeline testing and deployment
  Gate: Architecture Review (AC approval required)

Stage 3: Build
  Skills: pm-spec, bi-instrumentation, de-implement, de-review, qa-test, pr-map
  Inputs: system-design.md, ADRs
  Outputs: pipeline-spec.md, instrumentation-plan.md, source code, review-report.md, test-results.md, data-flow-map.md
  Acceptance:
    - Each pipeline stage implemented and tested independently
    - Data quality tests pass at each transformation step
    - Idempotency verified (re-run produces same output)
    - Pipeline health metrics instrumented
    - Data flow documented with lineage
  Gate: none (per-stage acceptance)

Stage 4: Deploy & Monitor
  Skills: ops-deploy, ops-monitor, pr-document
  Inputs: source code, CI/CD config
  Outputs: deployed pipeline, monitoring dashboards, operational-runbook.md
  Acceptance:
    - Pipeline deployed and executing on schedule
    - Monitoring dashboards show throughput, latency, error rate
    - Alerting configured for SLA violations
    - Operational runbook covers common failure scenarios
  Gate: Launch Ready (AC approval required)

Stage 5: Iterate
  Skills: bi-analyze, ops-monitor, checkpoint
  Inputs: pipeline metrics, data quality reports
  Outputs: analytics-report.md, optimization-plan.md
  Acceptance:
    - Pipeline meeting SLAs
    - Data quality trends analyzed
    - Optimization opportunities identified
  Gate: none (continuous loop)
```

---

## 16. Incident Response / Hotfix

**Archetype:** An emergency fix to a production issue. Skips nearly all pipeline stages — goes directly to diagnosis, implementation, review, test, and deploy. Speed is critical; process is minimal but non-zero (review and test still mandatory).

**Typical Size:** XS / S

**Domains Needed:** AC, DE, QA, OPS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `de-debug` | Root cause analysis |
| `de-implement` | Fix implementation |
| `de-review` | Fix review (still mandatory — hotfixes are high-risk changes) |
| `qa-test` | Regression testing (targeted, not full suite) |
| `ops-deploy` | Emergency deployment |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Emergency — no validation needed |
| `bp-metrics` | Not applicable |
| `fn-model` | Not applicable |
| `pm-discovery` | Issue is already known |
| `ur-research` | Not applicable |
| `de-architecture` | Not applicable for a fix |
| `de-brainstorm` | Issue is already diagnosed |
| `lc-check` | Not applicable unless fix involves legal-sensitive area |
| `ops-setup` | Infrastructure exists |
| `pm-spec` | Not applicable |
| `ux-design` | Not applicable |
| `ds-system` | Not applicable |
| `bi-instrumentation` | Not applicable |
| `mk-strategy` | Not applicable |
| `mk-content` | Not applicable |
| `mk-email` | Not applicable |
| `seo-strategy` | Not applicable |
| `seo-audit` | Not applicable |
| `sl-funnel` | Not applicable |
| `sl-outreach` | Not applicable |
| `pb-strategy` | Not applicable |
| `pb-post` | Not applicable |
| `cs-feedback` | Not applicable |
| `cs-onboard` | Not applicable |
| `an-experiment` | Not applicable |
| `pr-map` | Not applicable |
| `pr-automate` | Not applicable |
| `pr-document` | Add post-incident report after resolution |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | None | Skip entirely |
| Architect | None | Skip entirely |
| Build | Very High | Debug, fix, review, test — compressed into one stage |
| GTM | None | Skip entirely |
| Iterate | Low | Post-incident review only |

**Common Risks:**
1. **Skipping review under pressure** — Hotfixes are the most dangerous changes; de-review is NOT optional
2. **Incomplete root cause analysis** — Fixing symptoms instead of causes leads to repeat incidents
3. **Missing regression tests** — Fix causes new bug; qa-test must verify no regressions
4. **Communication gap** — Stakeholders unaware of incident status; communicate status early and often
5. **No post-incident follow-up** — Same issue recurs; write post-incident report and add preventive measures

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Debug and fix only |
| Growth & Marketing Prep | No | Not applicable |
| Quality & Operations | Yes | Targeted testing and emergency deployment |
| Brand & Experience | No | Not applicable |

**Estimated Timeline Range:** Hours to 2 days

**Pipeline Template:**

```
Stage 1: Diagnose
  Skills: de-debug
  Inputs: incident report, error logs, reproduction steps
  Outputs: root-cause-analysis.md
  Acceptance:
    - Root cause identified with evidence
    - Impact scope understood (which users, which features)
    - Fix approach proposed
  Gate: none (speed is critical)

Stage 2: Fix & Verify
  Skills: de-implement, de-review, qa-test
  Inputs: root-cause-analysis.md
  Outputs: fix code, review-report.md, test-results.md
  Acceptance:
    - Fix addresses root cause (not just symptoms)
    - Code review completed (mandatory even for hotfix)
    - Targeted regression tests pass
    - Original issue no longer reproducible
  Gate: none (but de-review is mandatory)

Stage 3: Deploy
  Skills: ops-deploy (production)
  Inputs: fix code, test results
  Outputs: deployment confirmation
  Acceptance:
    - Fix deployed to production
    - Issue confirmed resolved in production
    - Monitoring confirms no new errors
  Gate: none (emergency deployment)

Stage 4: Follow-Up
  Skills: pr-document (post-incident report)
  Inputs: incident timeline, root cause, fix details
  Outputs: post-incident-report.md
  Acceptance:
    - Post-incident report documents timeline, cause, fix, and prevention measures
    - Preventive measures added to backlog
  Gate: none
```

---

## 17. Migration / Replatforming

**Archetype:** Moving an existing system from one technology, platform, or architecture to another. The existing functionality is known — validation is unnecessary, but architecture and QA are critical. Focus is on feature parity, data migration, zero-downtime cutover, and rollback planning.

**Typical Size:** L / XL

**Domains Needed:** AC, PM, DE, QA, BI, OPS, LC, PR

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Document existing system capabilities for migration scope |
| `de-architecture` | New architecture design, migration strategy (big bang vs. strangler fig) |
| `de-brainstorm` | Requirements per migration module |
| `lc-check` | Data migration compliance, SLA obligations during transition |
| `ops-setup` | CI/CD for new platform, parallel environment setup |
| `pm-spec` | Feature parity specifications |
| `bi-instrumentation` | Parity metrics (old system vs. new system) |
| `de-implement` | Migration implementation |
| `de-review` | Code quality, parity review |
| `qa-test` | Feature parity testing, data integrity testing, performance comparison |
| `ops-deploy` | Parallel deployment, cutover, rollback |
| `ops-monitor` | Monitoring during and after cutover |
| `pr-map` | Cutover process mapping (steps, timing, rollback triggers) |
| `pr-document` | Migration runbook, rollback procedures |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | System already validated — migration is a technical decision |
| `bp-metrics` | KPIs are parity metrics, defined inline |
| `fn-model` | Cost comparison done before migration decision |
| `ur-research` | No new user research — maintaining existing experience |
| `ux-design` | No UI redesign (unless explicitly included) |
| `ds-system` | No design changes (unless explicitly included) |
| `mk-strategy` | No marketing |
| `mk-content` | No content |
| `mk-email` | No email |
| `seo-strategy` | Not applicable (URL redirects handled in ops) |
| `seo-audit` | Not applicable |
| `sl-funnel` | No sales |
| `sl-outreach` | No outreach |
| `pb-strategy` | Not applicable |
| `pb-post` | Not applicable |
| `cs-feedback` | Add if user-facing migration (e.g., UI changes) |
| `cs-onboard` | Not applicable |
| `an-experiment` | Not applicable |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | None | Existing system — skip validation |
| Architect | Very High | Migration strategy determines success or failure |
| Build | Very High | Implementation with continuous parity testing |
| GTM | None | No go-to-market |
| Iterate | High | Post-cutover monitoring and stabilization |

**Common Risks:**
1. **Data migration corruption** — Data lost or corrupted during migration; test data migration on production-size dataset
2. **Feature parity gaps** — Undocumented features missed; thorough pm-discovery of existing system is critical
3. **Performance regression** — New system slower than old; qa-test must include performance comparison
4. **Failed cutover** — Cutover fails and rollback needed; plan rollback procedure and test it
5. **Extended parallel operation costs** — Running two systems doubles infrastructure cost; set deadline for decommissioning old system

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Migration implementation |
| Growth & Marketing Prep | No | Not applicable |
| Quality & Operations | Yes | Very heavy — parity testing, deployment, monitoring |
| Brand & Experience | No | No brand changes |

**Estimated Timeline Range:** 6-16 weeks

**Pipeline Template:**

```
Stage 1: Assess
  Skills: outcome, pm-discovery, de-architecture
  Inputs: existing system documentation, migration rationale
  Outputs: outcome.md, existing-system-inventory.md, migration-strategy.md, ADRs
  Acceptance:
    - Existing system capabilities inventoried (features, integrations, data schemas)
    - Migration strategy selected (big bang, strangler fig, parallel run)
    - Rollback strategy documented
    - New architecture designed
    - Risk assessment complete
  Gate: Migration Plan Review (AC approval required)

Stage 2: Setup
  Skills: ops-setup, lc-check, bi-instrumentation
  Inputs: migration-strategy.md, system-design.md
  Outputs: new environment, compliance-report.md, parity-metrics-plan.md
  Acceptance:
    - New platform environment provisioned
    - CI/CD configured for new platform
    - Compliance requirements met for data migration
    - Parity metrics defined (how to measure old vs. new)
  Gate: none

Stage 3: Migrate (per module)
  Skills: pm-spec, de-implement, de-review, qa-test
  Inputs: existing-system-inventory.md, migration-strategy.md
  Outputs: migrated code, review-report.md, test-results.md
  Acceptance:
    - Each module achieves feature parity with old system
    - Data migration tested with production-size dataset
    - Performance comparison shows no regression (or acceptable trade-off)
    - Integration points verified
  Gate: none (per-module acceptance)

Stage 4: Cutover
  Skills: pr-map, pr-document, ops-deploy, ops-monitor
  Inputs: migrated system, cutover plan
  Outputs: cutover-process.md, rollback-runbook.md, production deployment, monitoring dashboards
  Acceptance:
    - Cutover process documented step by step
    - Rollback procedure documented and tested
    - Cutover executed successfully
    - Monitoring confirms system healthy post-cutover
    - Data integrity verified post-cutover
  Gate: Cutover Go/No-Go (AC approval required)

Stage 5: Stabilize
  Skills: ops-monitor, bi-analyze, qa-test (ongoing), checkpoint
  Inputs: production metrics, user reports
  Outputs: monitoring-reports, parity-analysis.md, checkpoint-report.md
  Acceptance:
    - System stable for defined stabilization period (e.g., 2 weeks)
    - Parity metrics confirm equivalent or better performance
    - No critical issues reported
    - Old system decommission plan created
  Gate: Decommission Approval (AC approval required)
```

---

## 18. Design System / Component Library

**Archetype:** A reusable design system with tokens, components, documentation, and integration guides. Consumed by other projects. Focus is on design consistency, developer experience, accessibility, and comprehensive documentation.

**Typical Size:** M / L

**Domains Needed:** AC, PM, UX, DE, QA, OPS, PR, DS

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Define design system scope, consumers, and principles |
| `ux-design` | Component interaction patterns, accessibility guidelines |
| `ds-system` | Core deliverable — design tokens, component specs |
| `de-architecture` | Component architecture, package structure, versioning |
| `de-brainstorm` | Requirements per component group |
| `pm-spec` | Component specifications |
| `de-implement` | Component development |
| `de-review` | Code quality, accessibility review, API consistency |
| `qa-test` | Visual regression testing, accessibility testing, cross-browser |
| `ops-setup` | CI/CD, Storybook or equivalent, publishing pipeline |
| `ops-deploy` | Package publishing |
| `pr-document` | Component documentation, usage guidelines, migration guides |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | Design system serves internal needs — no market validation |
| `bp-metrics` | Adoption metrics tracked by package downloads |
| `fn-model` | No revenue model |
| `ur-research` | Users are internal developers — interview directly |
| `bi-instrumentation` | No product analytics |
| `mk-strategy` | No marketing |
| `mk-content` | Documentation serves as marketing |
| `mk-email` | No email |
| `seo-strategy` | Not applicable |
| `seo-audit` | Not applicable |
| `sl-funnel` | No sales |
| `sl-outreach` | No outreach |
| `pb-strategy` | Not applicable |
| `pb-post` | Not applicable |
| `lc-check` | Add if open source (license selection) |
| `cs-feedback` | Feedback from consuming teams directly |
| `cs-onboard` | Onboarding via documentation |
| `an-experiment` | No A/B testing |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Low | Quick scope — what components, what consumers |
| Architect | Very High | Component API design determines adoption |
| Build | Very High | Components + tokens + documentation |
| GTM | None | No go-to-market — internal adoption |
| Iterate | High | Continuous improvement based on consumer feedback |

**Common Risks:**
1. **Over-engineering components** — Components too complex for actual use; start simple, add features on demand
2. **Inconsistent component API** — Each component has different prop patterns; establish API conventions in architecture
3. **Accessibility gaps** — Design system must be accessible by default; qa-test must include WCAG testing
4. **Poor documentation** — Developers cannot adopt components they cannot understand; pr-document is critical
5. **Version management complexity** — Breaking changes affect all consumers; use semver strictly, provide migration guides

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Component architecture and build |
| Growth & Marketing Prep | No | Not applicable |
| Quality & Operations | Yes | Visual regression, accessibility testing, publishing |
| Brand & Experience | Yes | Core deliverable — design is the product |

**Estimated Timeline Range:** 4-10 weeks

**Pipeline Template:**

```
Stage 1: Define
  Skills: outcome, pm-discovery
  Inputs: brand guidelines, target consumers (projects), tech stack requirements
  Outputs: outcome.md, initiative-brief.md
  Acceptance:
    - Design system scope defined (tokens, components, patterns, documentation)
    - Consumer projects identified
    - Design principles established
    - Tech stack selected (React, Vue, Web Components, etc.)
  Gate: Go/No-Go (AC approval required)

Stage 2: Architect
  Skills: de-architecture, ds-system (tokens and foundation), ops-setup
  Inputs: initiative-brief.md, brand guidelines
  Outputs: system-design.md, ADRs, design-tokens.json, color-system.md, typography-system.md, CI/CD config
  Acceptance:
    - Component API conventions documented
    - Package structure defined (monorepo vs. single package)
    - Versioning and release strategy documented
    - Design tokens generated (colors, typography, spacing, breakpoints)
    - Storybook or equivalent configured
    - CI/CD runs visual regression tests on push
  Gate: Architecture Review (AC approval required)

Stage 3: Build (per component group)
  Skills: ux-design, pm-spec, de-implement, de-review, qa-test
  Inputs: design-tokens, system-design.md, component API conventions
  Outputs: component-spec.md, source code, review-report.md, test-results.md
  Acceptance:
    - Each component matches design spec
    - Component API consistent with conventions
    - Accessibility tested (keyboard navigation, screen reader, WCAG AA)
    - Visual regression tests pass
    - Cross-browser testing passes
    - Storybook stories complete with variants and states
  Gate: none (per-group acceptance)

Stage 4: Document & Publish
  Skills: pr-document, ops-deploy (publish package)
  Inputs: source code, Storybook, component specs
  Outputs: documentation site, published package, migration-guide.md
  Acceptance:
    - Every component documented with usage examples, props/API reference, and do/don't guidelines
    - Getting started guide covers installation, setup, and first component usage
    - Contribution guide for adding new components
    - Package published to registry
    - Storybook deployed as living documentation
  Gate: Launch Ready (AC approval required)

Stage 5: Iterate
  Skills: de-review (contributions), qa-test (regression), pr-document (updates), checkpoint
  Inputs: consumer feedback, new design requirements
  Outputs: review-reports, test-results, updated docs
  Acceptance:
    - Consumer feedback collected and prioritized
    - New components follow established conventions
    - Regression tests pass after changes
    - Documentation updated for new components
  Gate: none (continuous loop)
```

---

## 19. Website / App Refactor & Redesign

**Archetype:** Improving an existing website or application — visual refresh, content restructure, UX improvement, performance optimization, or a combination. The system exists and is live; the goal is to make it better without starting from scratch. Covers website redesigns, landing-page refreshes, docs-site overhauls, and public app UX refreshes. Differs from Migration (#17) because the platform/tech may stay the same, and from Content/Marketing Website (#3) or SaaS MVP (#1) because the system already exists.

**Typical Size:** M / L

**Domains Needed:** AC, PM, UX, DE, QA, OPS, SEO, DS, MK

**Skills to Run:**
| Skill | Rationale |
|-------|-----------|
| `pm-discovery` | Audit existing system: what works, what doesn't, what's missing, current pain points |
| `de-brainstorm` | Requirements gathering per refactor area, grounded in codebase analysis |
| `pm-spec` | Feature specs with archetype-aware NFRs (SEO, accessibility, performance, content) |
| `ux-design` | Redesign affected pages, navigation, user flows (if visual refresh in scope) |
| `ds-system` | Update or create design tokens (if visual refresh in scope) |
| `seo-strategy` | Preserve existing SEO equity; plan for improvements (public web) |
| `de-architecture` | Evaluate if tech stack changes are needed; plan refactor scope |
| `mk-content` | Rewrite or update page copy (if content restructure in scope) |
| `de-implement` | Implementation |
| `de-review` | Code quality + visual parity with approved designs |
| `qa-test` | Cross-browser, responsive, accessibility, visual parity with production (regression) |
| `ops-deploy` | Staging and production deployment |
| `seo-audit` | Post-refactor SEO audit — ensure no ranking loss (public web) |

**Skills to Skip:**
| Skill | Rationale |
|-------|-----------|
| `bp-validate` | System already exists and serves a purpose — validation is about improvement targets, not market fit |
| `bp-metrics` | KPIs are improvement metrics (before/after), defined inline during outcome |
| `fn-model` | No new revenue model — existing economics apply |
| `ur-research` | Defer unless major UX overhaul — existing analytics serve as proxy |
| `lc-check` | Add if changing data collection (new forms, new tracking, new third-party integrations) |
| `bi-instrumentation` | Add if current analytics are insufficient for measuring improvement |
| `mk-strategy` | Not launching a new product — relaunch marketing is lighter |
| `mk-email` | Add if email list exists and relaunch warrants announcement |
| `sl-funnel` | No new sales process |
| `sl-outreach` | No outbound |
| `pb-strategy` | Add if personal brand site |
| `pb-post` | Add if relaunch warrants social announcement |
| `an-experiment` | Defer to iteration stage |

**Stage Emphasis:**
| Stage | Emphasis | Rationale |
|-------|----------|-----------|
| Validate | Medium | Must audit current state and define what "better" means with measurable targets |
| Architect | Medium | Tech stack decision (keep or change) and refactor scope boundary |
| Build | Very High | Design + content + implementation is the core work |
| GTM | Low | Relaunch is lighter than launch — SEO audit is the critical step |
| Iterate | Medium | Monitor for regressions, continue improvements |

**Common Risks:**
1. **Scope creep** — "refactor" expands from visual refresh to full rebuild; lock scope in outcome definition
2. **SEO regression** — changing URLs, content, or structure can tank rankings; seo-audit must compare before/after
3. **Visual regression** — changes break pages that were not in scope; visual-parity-checker must compare production vs staging
4. **Content gaps** — redesigned pages missing content that existed before; audit content inventory before implementation
5. **Migration / routing regressions** — URL structure or navigation changes break existing links and bookmarks

**Parallel Tracks:**
| Track | Active | Notes |
|-------|--------|-------|
| Core Product | Yes | Architecture decisions, implementation |
| Growth & Marketing Prep | Partial | SEO audit and content updates |
| Quality & Operations | Yes | QA, visual parity, deployment |
| Brand & Experience | Yes if visual refresh | UX redesign, design system updates |

**Estimated Timeline Range:** 3-8 weeks

**Pipeline Template:**

```
Stage 1: Audit & Define
  Skills: outcome, pm-discovery, seo-strategy (baseline)
  Inputs: existing site/app URL, AC's pain points, analytics data (if available)
  Outputs: outcome.md, site-audit.md, seo-baseline.md
  Acceptance:
    - Current system audited: content inventory, UX issues, performance baseline, SEO baseline
    - Outcome defines measurable improvement targets
    - Scope explicitly defined: which pages/sections are in scope, what is out of scope
    - Archetype-specific concerns addressed: design expectations, SEO intent, content ownership, audience
  Gate: Go/No-Go (AC approval required)

Stage 2: Design & Architect
  Skills: de-architecture, ux-design, ds-system (if visual refresh), mk-content (content plan)
  Inputs: site-audit.md, outcome.md, brand context
  Outputs: refactor-plan.md, wireframes (for changed pages), design-tokens (if updated), content-plan.md
  Acceptance:
    - Technical approach decided: refactor-in-place vs partial rebuild
    - Wireframes for all changed pages approved (if visual refresh)
    - Content changes identified and planned
    - Design system updates specified (if visual refresh)
    - SEO migration plan if URL/structure changes
  Gate: Architecture Review (AC approval required)

Stage 3: Build & Test (per area)
  Skills: mk-content, de-implement, de-review, qa-test
  Inputs: wireframes, refactor-plan.md, content-plan.md
  Outputs: updated code, review-report.md, test-results.md
  Acceptance:
    - Implementation matches approved wireframes
    - Visual parity checker confirms no unintended regressions on unchanged pages
    - Cross-browser and responsive testing passes
    - Content updates complete and SEO-optimized
    - Accessibility audit passes WCAG 2.1 AA
  Gate: none (per-area acceptance)

Stage 4: Deploy & Verify
  Skills: ops-deploy (staging), ops-deploy (production), seo-audit (post-refactor)
  Inputs: updated code, seo-baseline.md
  Outputs: staging URL, production URL, seo-comparison-report.md
  Acceptance:
    - Staging passes visual review (full site, not just changed pages)
    - Production deployment healthy
    - SEO audit confirms no ranking regression (URL redirects, meta tags, schema intact)
    - Performance targets met (Core Web Vitals)
  Gate: Launch Ready (AC approval required)

Stage 5: Monitor & Iterate
  Skills: bi-analyze, seo-audit (periodic), qa-test (regression), checkpoint
  Inputs: production metrics, seo-baseline.md
  Outputs: performance-comparison.md, seo-tracking.md
  Acceptance:
    - Performance metrics meet or exceed targets from outcome
    - SEO rankings maintained or improved within 4 weeks
    - No critical visual or functional regressions reported
  Gate: none (continuous monitoring)
```
