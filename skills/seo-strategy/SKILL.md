---
name: seo-strategy
description: >
  Use when the user needs a comprehensive SEO strategy — keyword research, on-page
  optimization, technical audit, and AI search readiness. Also use when the user
  says "improve our SEO", "keyword strategy", or "how do we rank higher".
  Triggers on /acit:seo-strategy <domain>.
disable-model-invocation: true
argument-hint: "<domain>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: seo
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# seo-strategy — SEO Strategy Generator


## Overview

Analyzes a domain's SEO landscape and produces a comprehensive, prioritized strategy document covering keyword opportunities, on-page optimization, technical health, and AI search readiness.

```
/acit:seo-strategy <domain>
```

Where `<domain>` is a root domain (e.g., `example.com`) or subdomain to analyze.

---


## When NOT to Use

- **Technical audit only** → use `/acit:seo-audit`
- **Content creation** → use `/acit:mk-content`
- **Broader marketing strategy** → use `/acit:mk-strategy`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Domain Analysis** | Autonomous | Crawl sitemap, assess current state, identify top pages and competitors |
| 2 | **Criteria Proposal** | Interactive | Propose acceptance criteria for the strategy; AC approves or adjusts |
| 3 | **Keyword Research** | Autonomous | Seed keywords, long-tail expansion, intent mapping, clustering |
| 4 | **On-Page Audit** | Autonomous | Title tags, meta descriptions, headings, schema, internal links |
| 5 | **Technical Audit** | Autonomous | Core Web Vitals, crawlability, indexing, mobile-first, speed |
| 6 | **GEO Assessment** | Autonomous | AI search optimization for ChatGPT, Perplexity, Google AI Overviews |
| 7 | **Strategy Document** | Autonomous | Synthesize all phases into prioritized, actionable strategy |

---

## Phase 1: Domain Analysis

**Goal:** Establish baseline understanding of the domain's SEO posture.

### Steps

1. **Fetch sitemap** — Request `$0/sitemap.xml` and `/robots.txt` via WebFetch
2. **Identify top pages** — Parse sitemap for URL structure, content clusters, page count
3. **Competitor identification** — Use WebSearch to find 3-5 direct competitors in the same space
4. **Current state snapshot** — Fetch 3-5 representative pages to assess existing SEO signals
5. **Document findings** — Record domain profile: page count, content types, URL patterns, competitor list

### Output

A domain profile summary covering: site structure, content themes, competitor landscape, and initial observations.

---

## Phase 2: Criteria Proposal

**Goal:** Agree on what "done" looks like before deep analysis begins.

For the acceptance criteria template, see [references/acceptance-criteria-template.md](references/acceptance-criteria-template.md).

## Phase 3: Keyword Research

**Goal:** Build a comprehensive keyword map with intent classification, topic clustering, and SERP feature targeting.

Spawn the **[keyword-researcher](../../agents/keyword-researcher.md)** agent. For detailed methodology, read [references/keyword-research.md](references/keyword-research.md).

### Steps

1. Generate seed keywords from domain content and competitor analysis
2. Expand to long-tail and LSI variations
3. Classify intent (informational, navigational, commercial, transactional)
4. Estimate relative volume/difficulty tiers (high/medium/low)
5. Cluster keywords into topic groups aligned with site structure
6. Build pillar-cluster content architecture mapping pillar pages to supporting content
7. Identify SERP feature opportunities (featured snippets, PAA, knowledge panels)

### Topic Cluster Architecture

See [references/topic-cluster-architecture.md](references/topic-cluster-architecture.md) for details.
### Output

See [references/output.md](references/output.md) for details.
## Phase 4: On-Page Audit

**Goal:** Audit existing pages for on-page SEO factors and produce fix recommendations.

For detailed audit checklist, read [references/on-page-seo.md](references/on-page-seo.md).

### Steps

See [references/steps.md](references/steps.md) for details.
### Content SEO Assessment

Evaluate each page against content quality signals:

- **Topical authority** — Does the page demonstrate deep expertise? Are supporting cluster pages present?
- **E-E-A-T signals** — Experience, Expertise, Authoritativeness, Trustworthiness markers visible on page
- **Content depth** — Comprehensive coverage vs. thin content, unique value-add
- **Freshness** — Publish/update dates visible, content currency

### Output

Per-page audit cards with: current state, issues found, fix recommendations, priority.

</seo_dimension>

---

<seo_dimension>

## Phase 5: Technical Audit

**Goal:** Identify technical SEO issues affecting crawlability, indexing, and performance.

Spawn the **[technical-seo-auditor](../../agents/technical-seo-auditor.md)** agent. For detailed audit criteria, read [references/technical-seo.md](references/technical-seo.md).

### Steps

1. Analyze robots.txt directives and sitemap completeness
2. Check for indexing issues (noindex, canonical conflicts, duplicate content)
3. Assess mobile-friendliness signals
4. Evaluate page speed indicators from fetched pages
5. Check Core Web Vitals proxy signals (DOM size, render-blocking resources)
6. Identify crawl budget concerns (redirect chains, 404s, parameter URLs)
7. Validate structured data markup (JSON-LD validity, schema.org types)
8. Check international SEO elements (hreflang tags, geo-targeting, language declarations)

### Output

Technical issue inventory with: issue description, affected URLs, severity (critical/high/medium/low), fix guidance.

</seo_dimension>

---

<seo_dimension>

## Phase 6: GEO Assessment

**Goal:** Evaluate and improve the domain's visibility in AI-powered search engines.

Spawn the **[geo-researcher](../../agents/geo-researcher.md)** agent. For GEO methodology, read [references/geo-ai-search.md](references/geo-ai-search.md).

### Steps

1. Test domain citation in AI search queries relevant to its niche
2. Evaluate content structure for AI retrieval (clear answers, structured data)
3. Assess authority signals that AI engines weight (citations, expertise markers)
4. Check content format compatibility with AI extraction patterns
5. Identify gaps between current content and AI-preferred formats
6. Optimize for knowledge panel inclusion and entity recognition
7. Evaluate structured answer formatting for direct AI extraction

### Output

GEO scorecard with: current AI visibility, content structure gaps, citation optimization opportunities, priority actions.

</seo_dimension>

---

## Phase 7: Strategy Document

**Goal:** Synthesize all phases into a single, prioritized strategy document.

### Structure

```markdown
# SEO Strategy: <domain>

## Executive Summary
<Key findings and top 5 priorities>

## Domain Profile
<Phase 1 findings>

## Keyword Strategy
<Phase 3 clusters, targets, content gaps, pillar-cluster architecture>

## Content SEO
<Topical authority model, E-E-A-T recommendations, content calendar>

## On-Page Recommendations
<Phase 4 fixes, grouped by priority>

## Technical Fixes
<Phase 5 issues, grouped by severity, Core Web Vitals status>

## International SEO
<hreflang, geo-targeting, and localization recommendations (if applicable)>

## Structured Data Roadmap
<JSON-LD implementation plan: Article, Product, FAQ, HowTo, Organization, BreadcrumbList>

## GEO Optimization
<Phase 6 AI search recommendations>

## 30/60/90-Day Roadmap
### Days 1-30: Critical fixes and quick wins
### Days 31-60: Content optimization and keyword targeting
### Days 61-90: Authority building and GEO optimization

## Acceptance Criteria Verification
<Check each criterion from Phase 2 — pass/fail with evidence>
```
For the verification process, see [references/verification.md](references/verification.md).

## Constraints

- **Evidence over claims** — Every recommendation must cite specific data from the audits
- **Max 3 attempts** per subtask before escalating to AC
- **No implementation** — This skill produces strategy, not code changes
- **Prioritization required** — Every recommendation needs a severity/impact rating
- **AC gate** — Phase 2 approval required before deep analysis begins
---

## Rationalization Resistance

### Iron Laws

1. **NEVER skip keyword research. Strategy without keywords is guesswork.**
2. **NEVER ignore GEO (AI search optimization).**

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "We know our keywords" | Research validates or finds new opportunities. |
| "AI search doesn't matter yet" | GEO is the future. Include it now. |

### Red Flags

- "If you find yourself skipping keyword research, STOP." → Keywords are foundational.
- "If you find yourself omitting GEO, STOP." → AI search readiness is mandatory.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Stage 4) |
| **Calls** | [`keyword-researcher`](../../agents/keyword-researcher.md) (agent), [`competitor-seo-analyst`](../../agents/competitor-seo-analyst.md) (agent), [`technical-seo-auditor`](../../agents/technical-seo-auditor.md) (agent) |
| **Consumes** | Domain, `.acit/outcomes/<slug>/outcome.md` |
| **Produces** | SEO strategy document, keyword targets, topic clusters |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| WebFetch fails on target domain | HTTP error or timeout on domain pages | Retry with alternative URL patterns (www vs non-www, HTTP vs HTTPS); try WebSearch as fallback for cached content | After 3 failures, escalate to AC with error details for manual URL verification |
| WebSearch returns empty results | Zero results for seed keyword queries | Broaden search terms, try alternative keyword formulations, check if domain is too new/niche | After 3 empty result sets, escalate to AC for manual seed keyword input |
| Conflicting SEO signals | Canonical says X but noindex on X; hreflang loops; contradictory robots directives | Document all conflicting signals with evidence; present as findings rather than assumptions | Flag to AC when conflicts prevent clear recommendations |
| AC rejects criteria in Phase 2 | User provides explicit rejection or modification requests | Revise criteria based on feedback, re-present adjusted proposal | If 3 rounds of revision fail to reach agreement, ask AC for priority areas to focus on |
| Agent fails to complete analysis | Agent returns incomplete data or errors out | Re-spawn agent with narrowed scope; attempt analysis on subset of pages | After 3 agent failures, proceed with available data and note gaps in strategy document |
| Domain blocks automated access | 403/429 responses, CAPTCHA challenges, IP blocking | Reduce request frequency; try alternative access methods; note limitations | Escalate to AC for manual data collection or alternative analysis approach |
---

## Edge Cases

| Scenario | Handling |
|----------|----------|
| **Brand-new domain with no content** | Skip on-page audit; focus on keyword research, technical setup recommendations, and content strategy from scratch; note zero baseline in strategy |
| **Single-page application (SPA)** | Flag as critical technical issue; assess server-side rendering status; focus GEO assessment on whether AI can extract content; recommend SSR/SSG implementation |
| **Domain with 10,000+ pages** | Sample top 20 pages by traffic proxy (linked from homepage, internal link count); extrapolate patterns; recommend full crawl tool for complete audit |
| **Internationalized site (multiple languages)** | Audit hreflang implementation; check each language version separately for a sample set; assess geo-targeting strategy; evaluate content parity |
| **Recently migrated domain** | Check for redirect completeness; compare old vs new URL patterns; assess if migration caused indexing issues; prioritize redirect chain cleanup |
| **Domain behind CDN/WAF** | Note potential false positives from CDN caching; verify content freshness; adjust crawl behavior for rate limiting; document CDN-specific findings |
---

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Domain profile summary | `.acit/outcomes/<outcome-id>/domain-profile.md` | Phase 1 (Domain Analysis) | All subsequent phases |
| Acceptance criteria | `.acit/outcomes/<outcome-id>/acceptance-criteria.md` | Phase 2 (Criteria Proposal) | Phase 7 (Verification) |
| Keyword map | `.acit/outcomes/<outcome-id>/keyword-map.md` | Phase 3 (keyword-researcher agent) | Phase 4, Phase 6, Phase 7 |
| On-page audit cards | `.acit/outcomes/<outcome-id>/on-page-audit.md` | Phase 4 (On-Page Audit) | Phase 7 |
| Technical issue inventory | `.acit/outcomes/<outcome-id>/technical-audit.md` | Phase 5 (technical-seo-auditor agent) | Phase 7 |
| GEO scorecard | `.acit/outcomes/<outcome-id>/geo-scorecard.md` | Phase 6 (geo-researcher agent) | Phase 7 |
| Final strategy document | `.acit/outcomes/<outcome-id>/seo-strategy.md` | Phase 7 (Strategy Document) | AC review, downstream implementation |

## References

- **[Keyword Research](references/keyword-research.md)** — Keyword types, intent classification, volume/difficulty assessment, clustering methodology, topic cluster architecture
- **[On-Page SEO](references/on-page-seo.md)** — Title tags, meta descriptions, heading hierarchy, schema markup, image optimization, internal linking, E-E-A-T signals
- **[Technical SEO](references/technical-seo.md)** — Page speed, crawlability, indexing, mobile-first, Core Web Vitals (INP/LCP/CLS), sitemap, robots.txt, international SEO
- **[GEO & AI Search](references/geo-ai-search.md)** — Generative Engine Optimization for ChatGPT, Perplexity, Google AI Overviews, citation optimization, knowledge panel optimization
