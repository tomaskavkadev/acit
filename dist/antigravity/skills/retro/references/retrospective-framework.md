# Retrospective Framework

Structured format for evaluating completed outcomes, finding root causes, and extracting reusable knowledge.

## Metric Evaluation

### Building the Evaluation Table

For each success criterion defined in the outcome:

1. **State the criterion** — what was supposed to happen, in measurable terms
2. **Gather evidence** — files created, test results, metrics, user feedback, deliverables
3. **Compare** — expected vs. actual
4. **Verdict** — one of:
   - **Met** — criterion fully satisfied with evidence
   - **Partially met** — some aspects satisfied, gaps identified
   - **Not met** — criterion failed or was skipped

If the outcome didn't define explicit success criteria, infer them from the original goal and pipeline definition. Note that these are inferred so the user can correct them.

### Quantitative vs. Qualitative

| Type | How to evaluate | Example |
|------|----------------|---------|
| **Quantitative** | Compare numbers directly | "Target: <100ms latency. Actual: 87ms. Met." |
| **Qualitative** | Gather evidence, present to user for judgment | "Target: clean API design. Evidence: 3 endpoints, consistent naming. User confirms: Met." |

For qualitative criteria, present the evidence and let the user make the final call rather than judging unilaterally.

## Root Cause Analysis

When something didn't work, drill past the symptom to the cause. Use the "5 Whys" technique:

1. **State the problem** — what went wrong, concretely
2. **Ask "Why?"** — identify the immediate cause
3. **Ask "Why?" again** — what caused that cause?
4. **Repeat** — until you reach a root cause that is actionable (usually 3-5 levels)
5. **Verify** — confirm with the user that the root cause rings true

### Example

```
Problem: Deployment failed on staging
  Why? → Config file had wrong database URL
  Why? → URL was hardcoded instead of using env vars
  Why? → No convention existed for config management in this project
  Root cause: Missing config management convention
  → Anti-pattern: "Hardcoded config in deployment artifacts"
  → Action: Establish env-var-based config pattern
```

### Common Root Cause Categories

| Category | Signs | Example |
|----------|-------|---------|
| **Missing context** | Decisions made without full information | Chose library X without knowing constraint Y |
| **Unclear scope** | Work expanded or contracted unexpectedly | "Quick fix" turned into refactor |
| **Tool/process gap** | Manual steps that should be automated | Forgot to run linter before commit |
| **Communication** | Assumptions not validated | Built feature A when user meant feature B |
| **Technical debt** | Existing code made the work harder | Had to work around legacy API |

## Playbook Format

Playbooks capture strategies that worked and can be reused. Each playbook file follows this structure:

```markdown
---
source-outcome: "<outcome-directory-name>"
date: "<YYYY-MM-DD>"
tags: ["<domain>", "<technique>", "<context>"]
---

# Playbook: <Descriptive Title>

## When to Use
<1-2 sentences describing the situation where this playbook applies>

## Strategy
<Step-by-step approach that worked. Be specific enough to follow, general enough to transfer.>

1. <Step>
2. <Step>
3. <Step>

## Why It Works
<Brief explanation of why this approach is effective — helps future readers judge applicability>

## Watch Out For
<Conditions where this playbook might NOT apply or needs adaptation>

## Evidence
<What outcome demonstrated this? What were the results?>
```

### Playbook Quality Checklist

- Title is descriptive and searchable (not "Database Playbook" but "Migrating live databases with zero downtime")
- "When to Use" is specific enough to match against, broad enough to transfer
- Strategy steps are concrete and ordered
- At least one "Watch Out For" condition is listed
- Evidence references the source outcome

## Anti-Pattern Format

Anti-patterns capture approaches that failed so they can be avoided. Each anti-pattern file follows this structure:

```markdown
---
source-outcome: "<outcome-directory-name>"
date: "<YYYY-MM-DD>"
tags: ["<domain>", "<mistake-type>", "<context>"]
---

# Anti-Pattern: <Descriptive Title>

## The Pattern
<What was done — describe the approach that seemed reasonable but failed>

## Why It Fails
<Root cause analysis — why this approach doesn't work>

## Symptoms
<How to recognize this anti-pattern is happening before it's too late>
- <Observable sign 1>
- <Observable sign 2>

## Better Alternative
<What to do instead — link to a playbook if one exists>

## Evidence
<What outcome demonstrated this failure? What was the impact?>
```

### Anti-Pattern Quality Checklist

- Title names the bad pattern, not the outcome ("Skipping integration tests" not "Auth system failure")
- "The Pattern" describes what was done without blame — focus on the approach
- "Why It Fails" traces to a root cause, not just "it broke"
- "Symptoms" lists observable early-warning signs
- "Better Alternative" provides a concrete path forward

---

## Worked Example

A completed retrospective for a landing page project, with what worked, what didn't, extracted playbook, and extracted anti-pattern.

```markdown
# Retrospective: SaaS Landing Page for CloudSync

## Outcome Summary
- **Goal:** Launch a conversion-optimized landing page that achieves 4% visitor-to-trial conversion rate within 60 days
- **Date range:** 2026-01-15 — 2026-03-10
- **Verdict:** Partially succeeded

## Metrics Evaluation
| Criterion | Expected | Actual | Verdict |
|-----------|----------|--------|---------|
| Visitor-to-trial conversion rate | 4% | 3.1% | Partially met |
| Page load time (LCP) | <2.5s | 1.8s | Met |
| Lighthouse Performance score | >90 | 97 | Met |
| Lighthouse Accessibility score | >90 | 100 | Met |
| Organic search impressions (60 days) | 5,000 | 8,200 | Met |
| Bounce rate | <45% | 52% | Not met |

## Decision Review
| Decision | Assumption | Held? | Actual Outcome |
|----------|-----------|-------|----------------|
| D1: Skip ur-research (AC has existing persona data) | Existing persona data is still accurate | PARTIAL | Personas were accurate for demographics but missed a new pain point: teams now care about SOC 2 compliance, which the landing page didn't address. This likely contributed to the conversion gap. |
| D2: Use Astro with static generation | Static site will be fast enough for SEO and UX | YES | LCP of 1.8s, Lighthouse 97. Performance was excellent. |
| D3: Skip ds-system (use Tailwind defaults) | Default styling is professional enough for an MVP landing page | NO | The page looked generic. Multiple user feedback comments mentioned it "looks like every other SaaS site." Bounce rate of 52% may be partly attributable to lack of visual differentiation. |
| D4: Add interactive pricing calculator | Calculator will improve engagement and reduce bounce | YES | Users who interacted with the calculator had 6.2% conversion rate vs. 2.1% for those who didn't. Calculator was the highest-engagement element on the page. |

## What Worked
1. **Technical SEO implementation from day one**
   - Evidence: 8,200 organic impressions in 60 days (64% above target). Structured data, meta descriptions, Open Graph tags, and XML sitemap were implemented during the build stage, not bolted on afterward. The seo-strategy skill identified 12 long-tail keywords that now rank on page 1-2.
   - Transferable: Yes — the approach of implementing SEO during build (not after launch) consistently outperforms post-launch SEO retrofitting.

2. **Interactive pricing calculator drove conversions**
   - Evidence: Users who engaged the calculator converted at 6.2% vs. 2.1% for non-engagers. The calculator answered the #1 objection ("how much will this cost for my team size?") without requiring a sales call.
   - Transferable: Yes — interactive tools that answer pricing/ROI objections on the page reduce friction to trial signup.

3. **Astro static generation for performance**
   - Evidence: LCP 1.8s, Lighthouse Performance 97, zero JavaScript shipped for non-interactive sections. Build time under 5 seconds. The framework choice directly delivered the performance targets with minimal optimization effort.
   - Transferable: Yes — for content-heavy landing pages with isolated interactive widgets, Astro's island architecture is a strong default.

## What Didn't Work
1. **Skipping design system (ds-system) resulted in generic appearance**
   - Root cause analysis:
     - Problem: Bounce rate 52% (target <45%), user feedback: "looks like every other SaaS site"
     - Why? → Page used Tailwind default spacing, colors, and typography
     - Why? → ds-system was skipped to save time
     - Why? → AC assumed Tailwind defaults were "good enough" for an MVP
     - Root cause: Conflating "fast to build" with "good enough quality." Tailwind provides utility classes, not design decisions. Without deliberate design tokens (color palette, typography scale, spacing system, component patterns), the output inherits Tailwind's defaults, which thousands of other sites also use.
   - Impact: The conversion rate gap (3.1% vs. 4% target) is partially attributable to the generic appearance failing to build trust and differentiation. Users who bounce in the first 10 seconds (38% of visitors) never reach the high-converting pricing calculator.

2. **Not testing mobile viewport before staging approval**
   - Root cause analysis:
     - Problem: Mobile conversion rate was 1.2% vs. 4.1% on desktop. Mobile traffic was 44% of total visitors.
     - Why? → Hero section CTA was below the fold on mobile (required scrolling)
     - Why? → Desktop-first design review didn't catch the mobile layout issue
     - Why? → No mobile viewport testing was included in the experience review
     - Root cause: The experience review checklist didn't explicitly require mobile viewport testing. The review was performed only on a desktop browser. The CTA placement was fine on desktop (above fold) but broke on mobile due to a large hero image pushing content down.
   - Impact: If mobile conversion matched desktop (4.1%), the blended rate would have been ~3.7% — much closer to the 4% target. Mobile viewport testing would have caught this in 5 minutes.

## Factor Attribution: Conversion Rate (3.1% vs. 4% target)

### Internal Factors
- Interactive pricing calculator — contribution level: HIGH
  Evidence: Calculator users converted at 6.2%. The calculator was the strongest internal factor driving conversions.
- Generic visual design (ds-system skipped) — contribution level: MEDIUM (negative)
  Evidence: Bounce rate 52% vs. 45% target; user feedback cited generic appearance
- Mobile CTA placement bug — contribution level: MEDIUM (negative)
  Evidence: Mobile conversion 1.2% vs. desktop 4.1%; CTA below fold on mobile

### External Factors
- Competitor launched a similar landing page with free tier during our campaign — contribution level: LOW
  Evidence: Competitor launched on 2026-02-20. Our traffic and conversion data don't show a measurable dip at that date. Likely minimal overlap in audience.

### Chance
- Hacker News post by an unrelated user mentioned CloudSync positively — impact: POSITIVE
  Was this predictable? NO. Drove ~800 visitors in 2 days with 5.1% conversion rate. This inflated our overall numbers; without it, blended conversion would have been ~2.8%.

### Control Question Answers
- Mediocre solution test: No — the pricing calculator was the key differentiator. A static page without it would have converted at ~2.1%.
- External factor dominance: The HN mention was a significant positive externality, but it was temporary (2 days). The sustained organic traffic (SEO) was the reliable driver.
- Luck vs. skill: The HN mention was luck. The SEO performance was skill (deliberate technical SEO implementation). The pricing calculator success was skill.

### Honest Assessment
The outcome partially succeeded primarily due to strong SEO implementation and the pricing calculator. The conversion gap was caused by two internal mistakes: skipping the design system (generic appearance increased bounce rate) and not testing mobile viewport (lost ~44% of traffic to a below-fold CTA). The HN mention was pure luck and inflated the numbers — without it, the true conversion rate was closer to 2.8%, making the gap more significant than the final 3.1% suggests.

## AI Quality Assessment
| Domain/Agent | Quality | Efficiency | Reliability | Key Feedback |
|-------------|---------|------------|-------------|-------------|
| de-architecture | GOOD | HIGH | HIGH | Clean Astro setup with correct island configuration. No rework needed. |
| seo-strategy | EXCELLENT | HIGH | HIGH | Keyword research was thorough. 12 long-tail keywords, all now ranking page 1-2. Best-performing agent in this project. |
| mk-content | GOOD | MEDIUM | MEDIUM | Landing page copy was solid but required 2 revision cycles for tone (too formal initially). |
| de-implement | GOOD | HIGH | HIGH | Clean implementation, atomic commits, proper testing. No issues. |
| qa-test | ADEQUATE | MEDIUM | LOW | Automated tests passed but missed the mobile viewport issue entirely. Lighthouse 100 does not catch UX layout problems. Improvement needed: require mobile screenshot comparison in qa-test. |

## Key Decisions
- Skipping ds-system saved 2 days but cost conversion rate (estimated 0.5-1% blended rate impact from generic design)
- Adding the pricing calculator (D4) was the best decision of the project — highest ROI feature

## Extracted Knowledge
- Playbook: "Technical SEO checklist for static sites" -> `.acit/knowledge/playbooks/technical-seo-static-sites.md`
- Anti-pattern: "Skipping mobile viewport testing" -> `.acit/knowledge/patterns/skipping-mobile-viewport-testing.md`

## Action Items
- [ ] Add mobile viewport testing as a mandatory step in the experience review checklist (not optional, not "if applicable")
- [ ] For future landing pages, never skip ds-system — the 2-day investment prevents the generic appearance problem
- [ ] Investigate A/B testing the hero section to reduce bounce rate
- [ ] Add SOC 2 compliance messaging to the landing page (discovered gap from decision review D1)
```

### Extracted Playbook

```markdown
---
source-outcome: "20260115-cloudsync-landing-page"
date: "2026-03-10"
tags: ["seo", "static-sites", "technical-seo", "astro"]
---

# Playbook: Technical SEO Checklist for Static Sites

## When to Use
When building a static or mostly-static website (landing page, documentation site, blog, marketing site) where organic search is a meaningful traffic channel. Apply during the build stage, not after launch.

## Strategy

1. **During de-architecture:** Choose a framework with built-in SEO support (Astro, Next.js, Eleventy). Ensure server-side rendering or static generation for all content pages.
2. **During mk-content:** Write meta descriptions (150-160 chars) for every page. Include primary keyword in the first sentence. Write Open Graph titles and descriptions for social sharing.
3. **During de-implement:**
   - Add structured data (JSON-LD) for the primary content type (Organization, Product, Article, FAQ)
   - Generate XML sitemap automatically (most frameworks have plugins)
   - Add canonical URLs to every page
   - Implement proper heading hierarchy (single H1, logical H2-H4 nesting)
   - Add alt text to all images (descriptive, not keyword-stuffed)
   - Configure robots.txt with sitemap reference
   - Add hreflang tags if multi-language
4. **During qa-test:** Validate structured data with Google Rich Results Test. Check sitemap is accessible. Verify meta descriptions render correctly in search preview tools.
5. **During ops-deploy:** Submit sitemap to Google Search Console on launch day. Verify indexing within 48 hours.

## Why It Works
Search engines crawl and index static sites quickly because the content is pre-rendered. Implementing SEO during build (not as a post-launch bolt-on) ensures every page is optimized from the first crawl. The first crawl establishes the baseline ranking signal — retrofitting SEO after initial indexing means competing against your own initial low-quality signal.

## Watch Out For
- **Dynamic content loaded via JavaScript**: If critical content is client-rendered, search engines may not see it. Use SSR or SSG for SEO-critical content.
- **Thin content pages**: Pages with <300 words of unique content may be flagged as thin. Ensure every indexed page has substantive content.
- **Over-optimization**: Keyword stuffing in meta descriptions or alt text triggers penalties. Write for humans first.

## Evidence
CloudSync landing page achieved 8,200 organic impressions in 60 days (64% above 5,000 target). 12 long-tail keywords ranked page 1-2 within 45 days. All SEO was implemented during the build stage using this checklist.
```

### Extracted Anti-Pattern

```markdown
---
source-outcome: "20260115-cloudsync-landing-page"
date: "2026-03-10"
tags: ["testing", "mobile", "ux", "qa"]
---

# Anti-Pattern: Skipping Mobile Viewport Testing

## The Pattern
The experience review and QA testing were performed only on desktop browsers. Mobile viewport was not tested before staging approval. The team assumed that responsive CSS (Tailwind) would handle mobile layout correctly without explicit verification.

## Why It Fails
Responsive CSS frameworks handle basic reflow but do not guarantee UX quality on mobile. Critical issues that only appear on mobile viewports:
- CTAs pushed below the fold by large hero images or videos
- Touch targets too small or too close together (mobile requires 44x44px minimum)
- Horizontal scroll caused by fixed-width elements
- Text truncation in components designed for wider screens
- Navigation patterns that work with hover but fail with touch

Desktop-only testing creates a blind spot for 40-60% of typical web traffic. A site can score Lighthouse 100 on desktop and still have critical UX failures on mobile.

## Symptoms
- Bounce rate significantly higher on mobile than desktop (>10% gap)
- Conversion rate on mobile is less than half of desktop conversion rate
- User feedback mentioning "hard to use on my phone" or "couldn't find the button"
- Experience review report has no mention of mobile testing

## Better Alternative
Add mobile viewport testing as a mandatory (not optional) step in the experience review before staging approval:
1. Open the staging URL on a mobile device or responsive mode at 375px width
2. Walk through every primary user journey on mobile
3. Verify: all CTAs visible without scrolling on their respective pages, touch targets meet 44x44px minimum, no horizontal scroll, text is readable without zooming
4. Screenshot each key page at mobile width and compare against desktop layout
5. Block staging approval if any mobile UX issue affects primary conversion paths

## Evidence
CloudSync landing page: mobile conversion was 1.2% vs. 4.1% on desktop. The hero section CTA was below the fold on mobile due to a large hero image. Mobile traffic was 44% of total visitors. If mobile conversion matched desktop, the blended conversion rate would have been ~3.7% instead of 3.1%.
```

## Alternative Retro Formats

### Start/Stop/Continue Template

```markdown
## Start
- <new practice or approach to adopt>
  Evidence: <what in this outcome suggests this would help>

## Stop
- <current practice to discontinue>
  Evidence: <what in this outcome showed this is harmful or wasteful>

## Continue
- <current practice to maintain>
  Evidence: <what in this outcome showed this works well>
```

### 4Ls Template

```markdown
## Liked
- <positive aspect with evidence>

## Learned
- <new knowledge gained with context>

## Lacked
- <missing resource or information with impact>

## Longed For
- <wished-for change with rationale>
```

## Factor Attribution

For each key outcome (success or failure), explicitly separate what contributed to the result. A solo AC is especially vulnerable to attribution bias — there's no team to challenge self-assessment. This framework forces honest evaluation.

### Attribution Categories

For each significant outcome, classify contributing factors:

| Category | What to identify | Example |
|----------|-----------------|---------|
| **Internal factors** | Solution quality, delivery speed, decision quality, effort invested | "Clean architecture enabled fast iteration" |
| **External factors** | Market conditions, competition moves, timing, platform changes | "Competitor X shut down, driving users to us" |
| **Chance** | Unpredictable events that helped or hurt, uncontrollable circumstances | "HN front page post by an unrelated user" |

### Control Questions

The AI asks these questions for each key outcome. They don't need definitive answers — they push toward honest evaluation:

1. **"Would this result have happened with a mediocre solution?"**
   - If yes → external factors or luck drove the result, not solution quality
   - If no → internal quality was a genuine contributor

2. **"Was there an external factor more influential than your work?"**
   - Forces identification of market/timing advantages that are easy to overlook
   - If yes → the lesson is about positioning/timing, not execution

3. **"Were you lucky, or was this predictable?"**
   - Separates skill from circumstance
   - If lucky → don't build strategy on unrepeatable conditions

### Attribution Template

```markdown
## Factor Attribution: [Outcome/Result]

### Internal Factors
- [Factor] — contribution level: HIGH/MEDIUM/LOW
  Evidence: [what specifically from your work contributed]

### External Factors
- [Factor] — contribution level: HIGH/MEDIUM/LOW
  Evidence: [what market/timing/competitive factor contributed]

### Chance
- [Event] — impact: POSITIVE/NEGATIVE
  Was this predictable? YES/NO

### Control Question Answers
- Mediocre solution test: [answer]
- External factor dominance: [answer]
- Luck vs. skill: [answer]

### Honest Assessment
[1-2 sentences: what actually drove this result, with all biases considered]
```

---

## AI Quality Assessment

Rate how well AI agents performed during the project. This creates a record of which agents are reliable and where they need improvement — the feedback loop that makes agents better over time.

### Per-Domain Rating

For each domain where AI agents were used:

| Dimension | Rating | Evidence |
|-----------|--------|----------|
| **Quality** — Did the AI produce good output? | EXCELLENT / GOOD / ADEQUATE / POOR | [specific output quality observations] |
| **Efficiency** — Did the AI save time vs. doing it manually? | HIGH / MEDIUM / LOW / NEGATIVE | [time saved or wasted] |
| **Reliability** — Did the AI complete tasks without significant rework? | HIGH / MEDIUM / LOW | [rework instances] |

### AI Assessment Template

```markdown
## AI Quality Assessment

### [Domain/Agent Name]
- **Quality:** [rating] — [evidence]
- **Efficiency:** [rating] — [evidence]
- **Reliability:** [rating] — [evidence]
- **Key failure:** [where the agent failed or needed significant rework, if applicable]
- **Improvement feedback:** [what would make this agent better]

### [Domain/Agent Name]
...

### Overall AI Contribution
- Domains where AI excelled: [list]
- Domains where AI struggled: [list]
- Net impact on delivery speed: [faster/same/slower]
- Net impact on quality: [higher/same/lower]
```

---

## Deciding: Playbook vs. Anti-Pattern vs. Neither

| Signal | Classification |
|--------|---------------|
| Strategy worked, is transferable to other contexts | **Playbook** |
| Approach failed, failure mode is common enough to warn about | **Anti-pattern** |
| Outcome-specific lesson with no broader applicability | **Note in retrospective only** |
| Obvious mistake (typo, wrong command) | **Skip** — not worth documenting |
| Existing playbook/pattern already covers this | **Update existing** — add new evidence |

---

## Retrospective Output Template

The `retrospective.md` file written in Phase 5 follows this structure:

```markdown
# Retrospective: <Outcome Name>

## Outcome Summary
- **Goal:** <original goal>
- **Date range:** <start> — <end>
- **Verdict:** <succeeded / partially succeeded / failed>

## Metrics Evaluation
| Criterion | Expected | Actual | Verdict |
|-----------|----------|--------|---------|
| ... | ... | ... | ... |

## Decision Review
| Decision | Assumption | Held? | Actual Outcome |
|----------|-----------|-------|----------------|
| D1: <decision> | <assumption> | YES/NO/PARTIAL | <what actually happened> |

## What Worked
- <finding with evidence>

## What Didn't Work
- <finding with root cause>

## Factor Attribution
For each key result:
- **Internal factors:** <what your work quality/decisions contributed>
- **External factors:** <what market/timing/competition contributed>
- **Chance:** <unpredictable events that helped or hurt>
- **Honest assessment:** <what actually drove this result>

## AI Quality Assessment
| Domain/Agent | Quality | Efficiency | Reliability | Key Feedback |
|-------------|---------|------------|-------------|-------------|
| <agent> | GOOD | HIGH | MEDIUM | <improvement note> |

## Key Decisions
- <decision and its impact>

## Extracted Knowledge
- Playbook: <name> -> `.acit/knowledge/playbooks/<slug>.md`
- Anti-pattern: <name> -> `.acit/knowledge/patterns/<slug>.md`

## Action Items
- [ ] <concrete next step>
```
