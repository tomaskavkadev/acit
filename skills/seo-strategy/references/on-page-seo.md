# On-Page SEO Reference

## Title Tags

### Rules
- Length: 50-60 characters (Google truncates at ~60)
- Primary keyword near the front
- Unique per page — no duplicates across the site
- Include brand name at the end for branded queries: `Primary Keyword | Brand`
- Avoid keyword stuffing — one primary, one secondary max

### Common Issues
- Missing title tag
- Duplicate titles across pages
- Too long (truncated in SERP)
- Too short (wasted ranking opportunity)
- Generic ("Home", "Page 1")
- Keyword absent from title

## Meta Descriptions

### Rules
- Length: 120-160 characters
- Include primary keyword naturally
- Compelling call-to-action or value proposition
- Unique per page
- Match search intent — informational queries get "Learn...", transactional get "Buy..." or "Get..."

### Common Issues
- Missing meta description (Google auto-generates, often poorly)
- Duplicate descriptions
- Too long or too short
- No keyword inclusion
- Not compelling (no reason to click)

## Heading Hierarchy (H1-H6)

### Structure Rules
- **H1:** Exactly one per page. Contains primary keyword. Matches page topic.
- **H2:** Major sections. Use secondary keywords and topic variants.
- **H3-H4:** Subsections. Use long-tail keywords and questions.
- **H5-H6:** Rarely needed. Fine-grained structure for long content.

### Hierarchy Validation
```
H1: Main Topic (exactly 1)
  H2: Section A
    H3: Subsection A.1
    H3: Subsection A.2
  H2: Section B
    H3: Subsection B.1
```

No skipping levels (H1 directly to H3 is an error). Each heading should be meaningful, not decorative.

### Common Issues
- Multiple H1 tags
- Missing H1
- Skipped heading levels (H1 -> H3)
- Headings used for styling rather than structure
- No keywords in headings
- Heading text identical to title tag (wasted opportunity for variant)

## Schema Markup (Structured Data)

### Priority Schema Types

| Schema Type | When to Use | SEO Benefit |
|-------------|-------------|-------------|
| `Organization` | Homepage | Knowledge panel, brand SERP |
| `WebSite` + `SearchAction` | Homepage | Sitelinks search box |
| `BreadcrumbList` | All pages | Breadcrumb SERP display |
| `Article` / `BlogPosting` | Blog/news content | Rich results, date display |
| `Product` | Product pages | Price, availability, reviews in SERP |
| `FAQPage` | FAQ sections | Expanded SERP with Q&A |
| `HowTo` | Tutorial content | Step-by-step SERP display |
| `LocalBusiness` | Local businesses | Maps, local pack |

### JSON-LD Implementation Templates

#### Organization Schema
```json
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "Company Name",
  "url": "https://example.com",
  "logo": "https://example.com/logo.png",
  "sameAs": [
    "https://twitter.com/example",
    "https://linkedin.com/company/example"
  ],
  "contactPoint": {
    "@type": "ContactPoint",
    "telephone": "+1-555-555-5555",
    "contactType": "customer service"
  }
}
```

#### Article Schema
```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "Article Title",
  "author": {
    "@type": "Person",
    "name": "Author Name",
    "url": "https://example.com/author"
  },
  "datePublished": "2025-01-15",
  "dateModified": "2025-03-01",
  "publisher": {
    "@type": "Organization",
    "name": "Publisher Name",
    "logo": { "@type": "ImageObject", "url": "https://example.com/logo.png" }
  },
  "image": "https://example.com/article-image.jpg",
  "description": "Brief article description"
}
```

#### FAQPage Schema
```json
{
  "@context": "https://schema.org",
  "@type": "FAQPage",
  "mainEntity": [
    {
      "@type": "Question",
      "name": "What is the question?",
      "acceptedAnswer": {
        "@type": "Answer",
        "text": "The answer to the question."
      }
    }
  ]
}
```

#### BreadcrumbList Schema
```json
{
  "@context": "https://schema.org",
  "@type": "BreadcrumbList",
  "itemListElement": [
    { "@type": "ListItem", "position": 1, "name": "Home", "item": "https://example.com" },
    { "@type": "ListItem", "position": 2, "name": "Category", "item": "https://example.com/category" },
    { "@type": "ListItem", "position": 3, "name": "Page Title" }
  ]
}
```

#### HowTo Schema
```json
{
  "@context": "https://schema.org",
  "@type": "HowTo",
  "name": "How to Do Something",
  "step": [
    { "@type": "HowToStep", "name": "Step 1", "text": "Description of step 1" },
    { "@type": "HowToStep", "name": "Step 2", "text": "Description of step 2" }
  ]
}
```

#### Product Schema
```json
{
  "@context": "https://schema.org",
  "@type": "Product",
  "name": "Product Name",
  "image": "https://example.com/product.jpg",
  "description": "Product description",
  "offers": {
    "@type": "Offer",
    "price": "29.99",
    "priceCurrency": "USD",
    "availability": "https://schema.org/InStock"
  }
}
```

### Validation
- Must be valid JSON-LD (preferred) or Microdata
- Test with Google Rich Results Test
- No errors or warnings
- Data matches visible page content (no hidden/misleading markup)

## E-E-A-T Signals

### Experience
- First-person accounts and case studies
- Original research, data, screenshots, or examples
- Product/service reviews based on actual use

### Expertise
- Author bios with credentials and qualifications
- Author pages linking to published work
- Technical depth appropriate to the topic

### Authoritativeness
- Citations to authoritative sources
- Backlinks from reputable sites in the same niche
- Industry recognition, awards, certifications

### Trustworthiness
- Contact information clearly visible
- Privacy policy and terms of service
- HTTPS enabled
- Transparent editorial process
- Accurate, well-sourced claims

### E-E-A-T Audit Checklist
- [ ] Author name and bio visible on content pages
- [ ] Author page exists with credentials and expertise proof
- [ ] Content includes citations to primary sources
- [ ] Publish and last-updated dates visible
- [ ] Contact information accessible from all pages
- [ ] Privacy policy and terms pages present and linked
- [ ] Editorial standards or methodology described (for YMYL content)
- [ ] Organization schema includes complete information

## Image Optimization

### Alt Text Rules
- Descriptive: what is in the image, in context
- Include keyword when natural, not forced
- Length: 5-15 words
- Empty alt (`alt=""`) only for decorative images
- No "image of" or "picture of" prefix

### Image SEO Checklist
- [ ] Descriptive filename (not `IMG_1234.jpg`)
- [ ] Alt text present and descriptive
- [ ] Compressed file size (WebP preferred)
- [ ] Appropriate dimensions (not scaled by CSS from oversized source)
- [ ] Lazy loading for below-fold images
- [ ] Width and height attributes set (prevents layout shift)

## Internal Linking

### Strategy
- Every page should be reachable within 3 clicks from homepage
- Use descriptive anchor text (not "click here")
- Link contextually from relevant content
- Distribute link equity to priority pages
- Create topic clusters with hub-and-spoke linking

### Audit Checks
- **Orphan pages:** Pages with zero internal links pointing to them
- **Dead ends:** Pages with no outbound internal links
- **Deep pages:** Pages requiring 4+ clicks from homepage
- **Broken links:** Internal links returning 404
- **Redirect chains:** Internal links passing through 2+ redirects
- **Anchor text:** Over-optimized or generic anchors

## Audit Output Format

```markdown
## Page: [URL]

**Score:** [0-100]

| Factor | Status | Finding | Recommendation | Priority |
|--------|--------|---------|----------------|----------|
| Title Tag | [pass/warn/fail] | [current state] | [fix] | [H/M/L] |
| Meta Description | [pass/warn/fail] | [current state] | [fix] | [H/M/L] |
| H1 | [pass/warn/fail] | [current state] | [fix] | [H/M/L] |
| Headings | [pass/warn/fail] | [current state] | [fix] | [H/M/L] |
| Schema | [pass/warn/fail] | [current state] | [fix] | [H/M/L] |
| Images | [pass/warn/fail] | [current state] | [fix] | [H/M/L] |
| Internal Links | [pass/warn/fail] | [current state] | [fix] | [H/M/L] |
| E-E-A-T Signals | [pass/warn/fail] | [current state] | [fix] | [H/M/L] |
```
