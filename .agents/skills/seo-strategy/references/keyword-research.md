# Keyword Research Reference

## Keyword Types

### Seed Keywords
Root terms that define the domain's core topics. Derived from:
- Homepage and main navigation labels
- Product/service category names
- Competitor ranking terms
- Industry terminology

### Long-Tail Keywords
3-5+ word phrases with lower volume but higher conversion intent:
- Question-based: "how to", "what is", "best way to"
- Comparison: "X vs Y", "X alternative", "best X for Y"
- Location-modified: "X in [city]", "X near me"
- Modifier-rich: "affordable", "enterprise", "free", "open source"

### LSI (Latent Semantic Indexing) Keywords
Semantically related terms that signal topic depth:
- Synonyms and close variants
- Co-occurring terms from top-ranking pages
- Related entities and concepts
- Technical terminology within the topic cluster

## Intent Classification

| Intent | Signal Words | Content Type | Funnel Stage |
|--------|-------------|--------------|--------------|
| **Informational** | how, what, why, guide, tutorial | Blog posts, guides, FAQs | Top |
| **Navigational** | [brand], login, pricing page | Brand pages, product pages | Mid |
| **Commercial** | best, review, comparison, vs | Comparison pages, reviews | Mid-Bottom |
| **Transactional** | buy, price, discount, coupon, sign up | Product/landing pages | Bottom |

### Intent Mapping Process

1. Analyze SERP features for each keyword (featured snippets = informational, shopping = transactional)
2. Look at top 3 ranking pages — what type of content are they?
3. Check for mixed intent (some queries serve multiple intents)
4. Assign primary and secondary intent

### Search Intent Classification Framework

For each keyword, apply this structured assessment:

| Signal | Informational | Navigational | Commercial | Transactional |
|--------|---------------|--------------|------------|---------------|
| **SERP features** | Featured snippets, PAA, knowledge panel | Sitelinks, brand carousel | Reviews, comparison tables | Shopping ads, product listings |
| **Top results type** | Blog posts, Wikipedia, guides | Brand homepage, specific page | Review sites, comparison articles | Product pages, checkout flows |
| **User goal** | Learn or understand | Find specific page/site | Evaluate options | Complete an action |
| **Content format** | How-to, explainer, tutorial | Direct navigation | Side-by-side comparison | CTA, pricing, add-to-cart |

### Mixed Intent Handling

Some keywords serve multiple intents. When detected:
1. Identify primary intent (what 60%+ of SERP results serve)
2. Note secondary intent as opportunity (can you serve both?)
3. Consider creating separate pages for each intent if volume warrants it
4. Flag mixed intent keywords in the keyword map for AC review

## Volume and Difficulty Assessment

Without access to paid tools, use proxy signals:

### Volume Proxies (Relative Tiers)
- **High:** Generic 1-2 word terms, high SERP competition, many ads
- **Medium:** 2-3 word phrases, moderate competition, some featured snippets
- **Low:** 4+ word phrases, fewer competitors, niche topics

### Difficulty Proxies
- **Easy:** Few authoritative domains ranking, thin content in results, no featured snippets
- **Medium:** Mix of authority and smaller sites, decent content quality in results
- **Hard:** Dominated by major brands, rich SERP features, deep content in results

### Keyword Difficulty Assessment Framework

Evaluate difficulty systematically using SERP analysis:

| Factor | Easy (Score 1-3) | Medium (Score 4-6) | Hard (Score 7-10) |
|--------|-------------------|--------------------|--------------------|
| **Domain authority of top 5** | Small/niche sites dominate | Mix of brands and smaller sites | Major brands (DR 70+) dominate |
| **Content quality in top 5** | Thin, outdated, or poorly structured | Decent quality, some gaps | Comprehensive, well-maintained |
| **SERP features** | No special features | Some featured snippets, PAA | Rich results, knowledge panels, shopping |
| **Backlink signals** | Few backlinks on ranking pages | Moderate backlinks | Extensive backlink profiles |
| **Content freshness** | Old/undated content ranking | Mixed freshness | Recently updated content |

Overall difficulty = average of factor scores:
- **Easy:** Average 1-3 (good target for new/small sites)
- **Medium:** Average 4-6 (achievable with quality content and time)
- **Hard:** Average 7-10 (requires significant authority and investment)

### Assessment Method

1. WebSearch the keyword
2. Note who ranks on page 1 (brands vs. smaller sites)
3. Check SERP features (ads, featured snippets, People Also Ask)
4. Estimate relative tier based on competition signals

## SERP Feature Targeting

### Feature Types and Targeting Strategy

| SERP Feature | Content Format Needed | Targeting Priority |
|--------------|----------------------|-------------------|
| **Featured Snippet (paragraph)** | Direct answer in 40-60 words, preceded by the question as a heading | High — significant CTR boost |
| **Featured Snippet (list)** | Ordered/unordered list with H2/H3 headings | High — dominates above fold |
| **Featured Snippet (table)** | HTML table with clear headers and data | Medium — good for comparisons |
| **People Also Ask (PAA)** | FAQ format with concise answers (2-3 sentences) | High — multiple positions possible |
| **Knowledge Panel** | Organization schema, Wikipedia presence, consistent entity data | Medium — brand queries only |
| **Image Pack** | Optimized images with descriptive alt text, proper dimensions | Medium — visual queries |
| **Video Carousel** | Video content with schema markup, descriptive titles | Low — requires video content |
| **Local Pack** | LocalBusiness schema, Google Business Profile | High — local queries only |

### Featured Snippet Optimization

To target featured snippets for a keyword:
1. Identify if the keyword currently triggers a snippet (WebSearch and check)
2. Structure content with the query as an H2/H3 heading
3. Follow immediately with a concise answer (40-60 words for paragraph snippets)
4. Use structured format: lists for "how to" queries, tables for comparisons
5. Include the answer within the first 200 words of the section

## Topic Cluster Architecture

### Pillar-Cluster Model

Organize keywords into a topical authority structure:

```
Pillar Topic: [broad head keyword]
├── Cluster 1: [subtopic keyword group]
│   ├── Supporting: [long-tail 1] → /blog/subtopic-detail-1
│   ├── Supporting: [long-tail 2] → /blog/subtopic-detail-2
│   └── Supporting: [question keyword] → /blog/subtopic-faq
├── Cluster 2: [subtopic keyword group]
│   ├── Supporting: [long-tail 3] → /blog/another-detail
│   └── Supporting: [comparison keyword] → /blog/comparison-page
└── Cluster 3: [subtopic keyword group]
    ├── Supporting: [long-tail 4] → /guides/specific-guide
    └── Supporting: [long-tail 5] → /guides/another-guide
```

### Cluster Formation Rules

1. **Topic clusters** — Group by parent topic (one pillar page + supporting pages)
2. **Intent alignment** — Keywords within a cluster should share primary intent
3. **SERP overlap** — If two keywords show similar top results, they belong together
4. **Content mapping** — Each cluster maps to one page or content hub

### Internal Linking Within Clusters

- Every cluster page links back to its pillar page
- Pillar page links to all cluster pages
- Related cluster pages link to each other where contextually relevant
- Anchor text uses natural variations of target keywords
- No orphan pages — every page has at least one internal link

### Topical Authority Signals

Building topical authority requires:
- **Breadth** — Cover all major subtopics within a topic area
- **Depth** — Each subtopic has thorough, expert-level content
- **Freshness** — Regular updates and new content additions
- **Internal linking** — Dense interconnection signals topical cohesion
- **E-E-A-T markers** — Author expertise, citations, credentials visible

### Cluster Structure

```
Pillar Topic: [main keyword]
├── Supporting: [long-tail variant 1] → maps to /page-1
├── Supporting: [long-tail variant 2] → maps to /page-2
├── Supporting: [question keyword] → maps to /faq or blog post
└── Supporting: [comparison keyword] → maps to /comparison-page
```

### Prioritization Matrix

| | High Volume | Low Volume |
|---|---|---|
| **Low Difficulty** | Priority 1: Quick wins | Priority 3: Long-tail captures |
| **High Difficulty** | Priority 2: Strategic targets | Priority 4: Niche authority |

Focus on Priority 1 first, then build authority for Priority 2 over time.

## Output Format

```markdown
## Keyword Cluster: [Cluster Name]

**Pillar keyword:** [term] | Intent: [type] | Volume: [tier] | Difficulty: [tier]
**Cluster type:** Pillar / Supporting
**SERP features:** [features present for this cluster]

| Keyword | Intent | Volume | Difficulty | Target Page | Status | SERP Feature Target |
|---------|--------|--------|------------|-------------|--------|---------------------|
| [term] | [info/nav/comm/trans] | [H/M/L] | [H/M/L] | [URL or "new"] | [existing/gap] | [snippet/PAA/none] |
```
