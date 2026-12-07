---
name: seo-audit
description: >
  Use when the user needs a technical SEO audit of a website — crawlability,
  page speed, mobile optimization, or structured data. Also use when the user says
  "audit my site's SEO", "check technical SEO", or "SEO issues".
  Triggers on /acit:seo-audit <url>.
argument-hint: "<url>"
license: MIT
compatibility: Claude Code, Codex CLI, Antigravity CLI. Optional tools are used when installed.
metadata:
  acit-domain: seo
  acit-tier: balanced
  acit-side-effects: none
effort: medium
---

# seo-audit — Technical SEO Site Audit

## Overview

Crawls a target website and evaluates it against a 50+ point technical SEO checklist. Produces a scored report organized by category with prioritized fixes. Uses `agent-browser` for live page crawling and inspection.

## Quick Start

```
/acit:seo-audit https://example.com
```


## When NOT to Use

- **SEO strategy and keywords** → use `/acit:seo-strategy`
- **Content creation** → use `/acit:mk-content`
- **Marketing strategy** → use `/acit:mk-strategy`

## Workflow

| Phase | Name | Mode | Description |
|-------|------|------|-------------|
| 1 | **Setup** | Autonomous | Validate URL, create output directory, plan crawl scope |
| 2 | **Crawl** | Autonomous | Navigate site pages via agent-browser, collect page data |
| 3 | **Audit** | Autonomous | Run checklist against collected data, score each item |
| 4 | **Score** | Autonomous | Calculate category and overall scores, rank issues by impact |
| 5 | **Report** | Autonomous | Generate structured report with priorities and recommendations |

---

## Phase 1: Setup

1. Validate that `<url>` is a reachable HTTP/HTTPS URL.
2. Create the output directory: `.seo-audit/<domain>-<YYYYMMDD-HHMMSS>/`.
3. Determine crawl scope:
   - **Default**: Homepage + up to 10 internal pages discovered via links (representative sample).
   - If the user specifies a page count or "full site", adjust accordingly.
   - Exclude external links, anchor-only links, and non-HTML resources (PDFs, images, etc.).
4. Save `audit-config.json` with: target URL, crawl scope, timestamp, pages to visit.

## Phase 2: Crawl

Use `agent-browser` to visit each page in scope. For agent-browser command templates (page data collection, rendered HTML verification, mobile-first checks, JS rendering audit), read [references/browser-audit-commands.md](references/browser-audit-commands.md).

Additionally check:
- **robots.txt**: `agent-browser open <origin>/robots.txt` and capture content.
- **sitemap.xml**: `agent-browser open <origin>/sitemap.xml` and check if it exists and is valid.
- **HTTPS redirect**: Check if HTTP version redirects to HTTPS.
- **Page load behavior**: Note any console errors via `agent-browser errors`.

Save raw crawl data per page as `crawl-data/<slug>.json` inside the output directory.

<audit_category>

## Phase 3: Audit

Load the full audit checklist from [references/audit-checklist.md](references/audit-checklist.md) and evaluate every item against the crawled data.

For each checklist item, record:
- **Status**: Pass / Fail / Warning / N/A
- **Evidence**: The specific data point that supports the verdict (e.g., "Missing alt text on 4/12 images on /about")
- **Pages affected**: Which URLs exhibit the issue

Do not guess or assume. If the crawled data does not contain enough information to evaluate an item, mark it N/A with an explanation. Every Pass/Fail/Warning verdict must cite evidence from the crawl data.

When hreflang tags or multi-language signals are detected, additionally evaluate international SEO items (section 10) from the audit checklist.

</audit_category>

## Phase 4: Score

Calculate scores using this framework:

| Category | Weight | Description |
|----------|--------|-------------|
| Crawlability & Indexation | 20% | robots.txt, sitemap, canonical, noindex handling |
| Page Speed & Performance | 15% | Resource count, render-blocking assets, image optimization |
| Mobile Friendliness | 10% | Viewport meta, responsive signals, tap targets |
| On-Page SEO | 20% | Titles, descriptions, headings, keyword signals |
| Structured Data | 10% | Schema.org markup, Open Graph, validity |
| Security | 10% | HTTPS, mixed content, security headers |
| Accessibility | 5% | Alt text, lang attribute, heading hierarchy, ARIA |
| Internal Linking | 5% | Link structure, orphan pages, anchor text quality |
| Content Quality | 5% | Thin content, duplicate titles, content-to-code ratio |

For page-level SEO scoring factors and weights, see [references/audit-checklist.md](references/audit-checklist.md).

**Scoring per item:**
- Pass = 100% of item weight
- Warning = 50% of item weight
- Fail = 0%
- N/A = excluded from denominator

**Overall score** = weighted sum across categories, presented as a letter grade:

| Score | Grade |
|-------|-------|
| 90-100 | A |
| 80-89 | B |
| 70-79 | C |
| 60-69 | D |
| Below 60 | F |

## Phase 5: Report

Generate the final report as `report.md` in the output directory. Structure:

```markdown
# SEO Audit Report: <domain>
**Date:** <date>
**Pages audited:** <count>
**Overall score:** <score>/100 (Grade <letter>)

## Executive Summary
<3-5 sentences: overall health, biggest strengths, most critical issues>

## Category Scores
| Category | Score | Grade | Issues |
|----------|-------|-------|--------|
| ... | ... | ... | ... |

## Page-Level Scores
| Page URL | Score | Grade | Top Issue |
|----------|-------|-------|-----------|
| ... | ... | ... | ... |

## Critical Issues (Fix Immediately)
<Issues that directly harm indexation or rankings, with specific fix instructions>

## High Priority (Fix Soon)
<Issues with significant impact on SEO performance>

## Medium Priority (Improve When Possible)
<Quality improvements that strengthen overall SEO>

## Low Priority (Nice to Have)
<Minor optimizations and polish>

## Detailed Findings by Category
### Crawlability & Indexation
| Check | Status | Evidence | Pages |
|-------|--------|----------|-------|
| ... | ... | ... | ... |

### [Repeat for each category]

### International SEO (if applicable)
| Check | Status | Evidence | Pages |
|-------|--------|----------|-------|
| ... | ... | ... | ... |

## JavaScript Rendering Assessment
<Summary of JS rendering dependency, client-side rendering risks, SSR status>

## Mobile-First Indexing Assessment
<Comparison of desktop vs mobile rendered content, mobile-specific issues>

## Recommendations Summary
<Ordered list of top 10 actions, with expected impact>
```
Also save `scores.json` with machine-readable category scores and item-level results.

Present the report to the user with the overall grade and top 3 priorities highlighted.

## Constraints

- **Read-only operation** — this skill inspects sites, it does not modify anything.
- **Crawl responsibly** — add a 1-second delay between page loads to avoid hammering the server. Respect robots.txt directives.
- **Evidence-based verdicts** — every audit finding must cite specific data from the crawl. No assumptions or generic advice.
- **Scope management** — default to a representative sample (up to 10 pages). Only crawl more if the user explicitly requests it.
- **No authentication** — audits the publicly accessible version of the site. If the user needs authenticated crawling, they should set up agent-browser state beforehand.
- **Output directory** — all files go to `.seo-audit/<domain>-<timestamp>/`. Do not write outside this directory.
- **Length follows the reader** — no filler sections and no repeated summaries; the document is as long as the AC needs to act on it.
---

## Rationalization Resistance

### Core rules

1. **Base every score on an actual crawl of the site**, because scores without crawl data are guesses.
2. **Assess all 10 audit categories** (mark N/A where one doesn't apply), because a skipped category hides its issues from the report.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "Just check the homepage" | Crawl the full site. Issues hide on inner pages. |
| "Skip international SEO" | Assess all categories. Mark N/A if not applicable. |

### Red Flags

- Scoring without crawling → crawl first.
- Skipping categories → assess all 10, marking N/A where needed.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `seo-strategy` (Phase 5), user directly |
| **Calls** | [`technical-seo-auditor`](../../agents/technical-seo-auditor.md) (agent) |
| **Consumes** | Website URL |
| **Produces** | Scored audit report with prioritized recommendations |

## Error Recovery

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| agent-browser fails to open page | Timeout or navigation error from agent-browser | Retry with 5-second delay; try with/without www prefix; try HTTP if HTTPS fails | After 3 failures on same URL, mark page as unreachable, continue with remaining pages |
| Site blocks automated crawling | 403 Forbidden, CAPTCHA challenge, or rate limiting (429) | Increase delay between requests to 3 seconds; reduce crawl scope; try alternative user agent | Escalate to AC with blocking details; suggest manual verification or proxy configuration |
| Empty or malformed crawl data | JSON parse error or empty response from agent-browser eval | Re-navigate to page and retry data extraction; try simplified extraction query | After 3 failures, mark affected audit items as N/A with explanation in report |
| robots.txt blocks audit paths | robots.txt Disallow rules prevent accessing key pages | Document the restriction; audit only accessible pages; note blocked areas in report | Notify AC that audit scope is limited by robots.txt; recommend manual review of blocked sections |
| JavaScript rendering prevents data extraction | bodyTextLength is 0 or very low despite page loading | Wait additional 3 seconds for JS rendering; use `agent-browser eval` to check for SPA indicators | Flag as critical finding in report: "Content requires JavaScript rendering — search engines may not index" |
| SSL certificate errors | agent-browser reports certificate warnings | Document as Critical security finding; attempt to proceed with audit if possible | If site is completely inaccessible due to SSL, escalate to AC for alternative access method |
---

## Edge Cases

| Scenario | Handling |
|----------|----------|
| **Single-page application (SPA)** | Check for client-side rendering indicators (React root, Vue app, Angular); verify if content appears in initial HTML or only after JS execution; flag as critical if search engines cannot see content without JS |
| **Site behind authentication** | Detect login redirects; audit only publicly accessible pages; note in report that authenticated content was not auditable; recommend separate authenticated audit |
| **Extremely large site (1000+ pages in sitemap)** | Stick to 10-page sample unless user overrides; select pages from different site sections for representative coverage; note total sitemap size and recommend full crawl tool |
| **Site with aggressive rate limiting** | Detect 429 responses; increase delay to 5 seconds; reduce scope to 5 pages if needed; document rate limiting in report |
| **Internationalized site** | Activate international SEO audit items; test hreflang reciprocity; check content parity across language versions for sampled pages |
| **Newly launched site (< 1 month old)** | Note that indexing may be incomplete; skip index coverage checks that rely on `site:` queries; focus on technical readiness and on-page fundamentals |
---

## Session Artifacts

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| Audit configuration | `.seo-audit/<domain>-<timestamp>/audit-config.json` | Phase 1 (Setup) | All subsequent phases |
| Raw crawl data (per page) | `.seo-audit/<domain>-<timestamp>/crawl-data/<slug>.json` | Phase 2 (Crawl) | Phase 3 (Audit) |
| Audit results (per item) | `.seo-audit/<domain>-<timestamp>/audit-results.json` | Phase 3 (Audit) | Phase 4 (Score) |
| Category and page scores | `.seo-audit/<domain>-<timestamp>/scores.json` | Phase 4 (Score) | Phase 5 (Report), seo-strategy Phase 5 |
| Final audit report | `.seo-audit/<domain>-<timestamp>/report.md` | Phase 5 (Report) | AC review, seo-strategy Phase 5 & 7 |

## References

- **[Audit Checklist](references/audit-checklist.md)** — Complete 50+ point technical SEO checklist organized by category, including international SEO items, page-level scoring
- **[Browser Audit Commands](references/browser-audit-commands.md)** — Agent-browser command templates for page data collection, rendered HTML verification, mobile-first checks, JS rendering audit
