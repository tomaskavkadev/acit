# SEO Writing & Conversion Optimization

Practical reference for optimizing marketing content for search engines and conversion. Covers keyword placement, meta elements, header structure, internal linking, schema markup, and readability scoring.

---

## Keyword Placement

### Primary Keyword Rules

Place the primary keyword in these locations, in order of importance:

| Location | Priority | Guideline |
|----------|----------|-----------|
| Title tag (`<title>`) | Required | Within the first 60 characters; front-load when possible |
| H1 heading | Required | Exact or close variant; one H1 per page |
| First paragraph | Required | Within the first 100 words, ideally the first sentence |
| URL slug | Required | Hyphen-separated, lowercase: `/primary-keyword-here` |
| Meta description | Recommended | Natural inclusion; Google bolds matching terms in SERPs |
| H2/H3 subheadings | Recommended | Use variants and related terms, not forced repetitions |
| Image alt text | Recommended | Descriptive and keyword-relevant; not stuffed |
| Final paragraph / CTA | Optional | Reinforces relevance without forced repetition |

### Keyword Density

- Aim for 1-2% density for the primary keyword (roughly 10-20 mentions per 1000 words)
- Use semantic variants and related terms naturally — search engines understand synonyms
- If a keyword feels forced in a sentence, rewrite the sentence or drop it; readability always wins

### Secondary Keywords

- Identify 3-5 secondary/related keywords
- Distribute them across H2s, body paragraphs, and image alt text
- Do not target multiple high-competition primary keywords on a single page

---

## Meta Descriptions

### Format

```
[Benefit-focused summary of the page content]. [CTA or value prop]. [150-160 characters total]
```

### Rules

- **Length:** 150-160 characters (Google truncates beyond ~160)
- **Include the primary keyword** — it gets bolded in search results
- **Write for humans** — this is ad copy, not a keyword dump
- **Unique per page** — never duplicate meta descriptions across pages
- **Include a micro-CTA** — "Learn how", "See examples", "Get started"

### Examples

| Weak | Strong |
|------|--------|
| "Welcome to our blog about marketing tips and strategies for businesses." | "5 proven cold email templates that booked 47 demos last quarter. Copy them free — no signup needed." |
| "Our landing page builder is the best tool for creating pages." | "Build high-converting landing pages in 15 minutes. Drag-and-drop editor, 200+ templates, free plan available." |

---

## Title Tags

### Rules

- **Length:** 50-60 characters (Google truncates beyond ~60)
- **Front-load the keyword** — "Content Marketing Guide" not "A Guide to Content Marketing"
- **Include a power word** — proven, free, ultimate, step-by-step, fast
- **Separate brand name with a pipe or dash at the end** — "Keyword Topic | Brand"
- **Match search intent** — if the query is "how to X", the title should promise to teach X

### Formula

```
[Primary Keyword]: [Benefit/Hook] | [Brand]
```

Example: `Cold Email Templates: 5 Scripts That Booked 47 Demos | Outreach Pro`

---

## Header Structure

### Hierarchy Rules

```
H1 — Page title (one per page, contains primary keyword)
  H2 — Major sections (contains secondary keywords / topic facets)
    H3 — Subsections within an H2
      H4 — Rare; use only when H3 content needs subdivision
```

### Best Practices

- **One H1 per page** — always; it signals the primary topic to crawlers
- **H2s as a table of contents** — if you list the H2s, they should tell the full story
- **Question-format H2s** — match "People Also Ask" queries: "How do you write a meta description?"
- **Front-load keywords in headers** — "Email Subject Lines That Convert" not "How to Write Subject Lines for Your Emails That Convert Better"
- **Keep headers under 70 characters** — for readability and SERP display

### Featured Snippet Optimization

To win featured snippets (position zero):

1. Use an H2 that exactly matches a common question
2. Immediately follow it with a concise 40-60 word answer (paragraph snippet) or a bulleted/numbered list (list snippet)
3. Use a definition pattern for "What is X?" queries: "[X] is [concise definition]."

---

## Internal Linking

### Strategy

- **Link to related content** from within the body text using descriptive anchor text
- **Anchor text rules:**
  - Use the target page's primary keyword or a natural variant
  - Never use "click here" or "read more" as anchor text
  - Vary anchor text across different linking pages (avoid exact-match anchor overuse)
- **Link depth:** aim for every page to be reachable within 3 clicks from the homepage
- **Link volume:** 3-5 internal links per 1000 words is a reasonable baseline

### Placement

| Position | Purpose |
|----------|---------|
| First mention of a related concept | Natural context; high click probability |
| "Related reading" callout box | Structured navigation for scanners |
| End-of-post "Next steps" section | Guides the reader deeper into the funnel |

### Placeholder Format

When drafting content where the link targets are unknown, use this placeholder:

```markdown
[anchor text](INTERNAL_LINK: target-page-topic)
```

This signals to the publisher that an internal link should be inserted here with the specified anchor text pointing to a page about the given topic.

---

## Schema Markup

### When to Use

Schema (structured data) helps search engines understand and display content richly. Use it for:

| Content Type | Schema Type | Benefit |
|--------------|-------------|---------|
| Blog post | `Article` or `BlogPosting` | Authorship, date, thumbnail in SERPs |
| FAQ section | `FAQPage` | Expandable Q&A directly in search results |
| How-to guide | `HowTo` | Step-by-step display with images in SERPs |
| Product page | `Product` | Price, availability, rating stars |
| Landing page with reviews | `Review` / `AggregateRating` | Star ratings in SERPs |

### Blog Post Schema Template (JSON-LD)

```json
{
  "@context": "https://schema.org",
  "@type": "BlogPosting",
  "headline": "[Title — max 110 chars]",
  "description": "[Meta description]",
  "author": {
    "@type": "Person",
    "name": "[Author Name]"
  },
  "datePublished": "[YYYY-MM-DD]",
  "dateModified": "[YYYY-MM-DD]",
  "image": "[Featured image URL]",
  "publisher": {
    "@type": "Organization",
    "name": "[Brand]",
    "logo": {
      "@type": "ImageObject",
      "url": "[Logo URL]"
    }
  }
}
```

### FAQ Schema Template (JSON-LD)

```json
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "[Question text]",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "[Answer text]"
      }
    }
  ]
}
```

### Guidelines

- Use **JSON-LD** format (Google's recommended format), not Microdata or RDFa
- Place the `<script type="application/ld+json">` block in the `<head>` or end of `<body>`
- Validate with Google Rich Results Test before publishing
- Only mark up content that is **visible on the page** — hidden schema violates guidelines

---

## Readability Scoring

### Scoring Systems

| System | Formula Basis | Target Range |
|--------|--------------|-------------|
| **Flesch-Kincaid Grade Level** | Sentence length + syllables per word | Grade 6-10 (lower for B2C, higher for B2B) |
| **Gunning Fog Index** | Sentence length + complex words (3+ syllables) | 8-12 (lower for general audience, higher for technical) |
| **Flesch Reading Ease** | Inverse of Flesch-Kincaid | 50-70 (higher = easier to read) |

### Target Ranges by Content Type

| Content Type | Flesch-Kincaid Grade | Gunning Fog | Flesch Reading Ease |
|-------------|---------------------|-------------|-------------------|
| Blog post (general) | 8-10 | 10-12 | 55-65 |
| Blog post (technical) | 10-12 | 12-14 | 45-55 |
| Landing page | 6-8 | 8-10 | 60-70 |
| Social post | 5-7 | 6-8 | 65-80 |
| Newsletter | 7-9 | 9-11 | 55-65 |
| Email (marketing) | 6-8 | 8-10 | 60-70 |

### Improving Readability

| Problem | Fix |
|---------|-----|
| Long sentences (> 25 words) | Split into two sentences; use periods instead of semicolons |
| Complex words (3+ syllables) | Replace with simpler synonyms when possible without losing precision |
| Passive voice | Rewrite in active voice ("We built X" not "X was built") |
| Long paragraphs (> 4 sentences) | Break into shorter paragraphs; use subheadings |
| Dense jargon clusters | Explain jargon on first use; limit to 1 technical term per paragraph |
| Missing transitions | Add connecting phrases between paragraphs for flow |

---

## SEO Writing Integration Checklist

For every content piece, verify:

- [ ] Primary keyword in title tag, H1, first paragraph, URL slug, and meta description
- [ ] 3-5 secondary keywords distributed across H2s and body text
- [ ] Meta description: 150-160 chars, benefit-focused, includes primary keyword
- [ ] Title tag: 50-60 chars, front-loaded keyword, includes power word
- [ ] H2s structured as table of contents; question-format where appropriate
- [ ] 3-5 internal links per 1000 words with descriptive anchor text
- [ ] Image alt text is descriptive and keyword-relevant
- [ ] Featured snippet optimization for at least one H2
- [ ] Schema markup appropriate to content type
- [ ] Readability score within target range for the content type
- [ ] No keyword stuffing; density at 1-2%

---

## Content-Type-Specific Optimization

### Blog Posts

- Target one primary keyword per post
- Aim for 1000-2000 words for competitive keywords (long-form ranks better for informational intent)
- Include a table of contents for posts over 1500 words
- Add an FAQ section at the end targeting "People Also Ask" queries
- Use images every 300-500 words to break up text and support alt-text optimization

### Landing Pages

- Primary keyword in H1 and above-the-fold copy
- Keep above-the-fold focused: headline, subheadline, one CTA, hero image
- Use benefit-driven H2s, not feature labels ("Save 10 Hours a Week" not "Time Tracking Feature")
- Social proof (logos, testimonials, stats) near the CTA to reduce friction
- Page load speed matters — recommend compressed images and minimal scripts

### Social Posts

- Front-load the hook: first 125 characters are visible before "See more"
- Use line breaks for readability; walls of text get scrolled past
- Hashtags: 3-5 relevant tags on Instagram/LinkedIn; 1-2 on Twitter/X
- End with a question or CTA to drive engagement

### Newsletters

- Subject line: 40-60 characters, benefit-focused, personalized if possible
- Preview text: complements (not repeats) the subject line; 40-90 characters
- Single-column layout for mobile readability
- Primary CTA above the fold; secondary CTA after the main content
- Plain-text version for deliverability
