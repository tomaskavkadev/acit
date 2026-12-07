# Technical SEO Reference

## Page Speed

### Key Metrics
- **Time to First Byte (TTFB):** < 200ms (server responsiveness)
- **First Contentful Paint (FCP):** < 1.8s (first visible content)
- **Largest Contentful Paint (LCP):** < 2.5s (main content loaded)
- **Total Blocking Time (TBT):** < 200ms (main thread responsiveness)

### Common Speed Issues
- Uncompressed assets (enable gzip/brotli)
- Render-blocking CSS/JS in `<head>`
- Large unoptimized images
- No browser caching headers
- Too many HTTP requests
- No CDN for static assets
- Unminified CSS/JS
- Excessive DOM size (> 1500 nodes)

### Speed Proxy Signals (from HTML inspection)
When direct performance testing is unavailable, inspect the HTML for:
- Inline critical CSS presence
- Defer/async on script tags
- Image lazy loading attributes
- Preconnect/preload hints
- Resource hint usage (`dns-prefetch`, `preconnect`)

## Crawlability

### Robots.txt Audit
- File exists and is accessible at `/robots.txt`
- Not blocking important pages/resources
- Not blocking CSS/JS (prevents rendering)
- Sitemap URL declared
- No conflicting directives across user-agents

### Crawl Budget Optimization
- Minimize redirect chains (max 1 hop)
- Fix or remove 404 pages
- Block low-value pages (filters, sorts, session URLs)
- Use canonical tags to consolidate duplicates
- Avoid infinite crawl traps (calendar pages, faceted navigation)

## Indexing

### Index Coverage Checks
- `site:domain.com` query to estimate indexed pages
- Check for `noindex` meta tags or headers on pages that should be indexed
- Verify canonical tags point to the correct URL
- Check for conflicting signals (canonical says X, but noindex on X)

### Common Indexing Issues

| Issue | Detection | Fix |
|-------|-----------|-----|
| Accidental noindex | Meta tag or X-Robots-Tag header | Remove noindex directive |
| Canonical conflicts | Canonical points to different URL | Align canonical with preferred URL |
| Duplicate content | Multiple URLs with same content | Canonical tag or 301 redirect |
| Thin content | Pages with < 200 words, no unique value | Expand or consolidate |
| Soft 404s | Pages returning 200 but showing error content | Return proper 404 status |

## Mobile-First

### Requirements
- Responsive design or separate mobile site (responsive preferred)
- Same content on mobile and desktop (Google indexes mobile version)
- Tap targets at least 48x48px with adequate spacing
- Text readable without zooming (16px minimum base font)
- No horizontal scrolling
- Viewport meta tag present: `<meta name="viewport" content="width=device-width, initial-scale=1">`

### Mobile Audit Signals
- Viewport meta tag present
- Responsive CSS (media queries or fluid layout)
- Touch-friendly navigation
- No fixed-width elements exceeding viewport
- Font sizes readable on small screens

### Mobile-First Indexing Verification

Google primarily uses the mobile version of a page for indexing and ranking. Verify:

| Check | What to Verify | Impact |
|-------|---------------|--------|
| **Content parity** | Mobile page has same text content as desktop | Critical — missing content is not indexed |
| **Structured data parity** | JSON-LD present on both mobile and desktop versions | High — schema missing on mobile is ignored |
| **Meta tag parity** | Title, description, robots meta same on mobile | Critical — mobile meta is what Google uses |
| **Image accessibility** | Images load on mobile with proper alt text | High — lazy loading must not break for bots |
| **Internal links** | Same internal links available on mobile version | Medium — links missing on mobile reduce crawlability |

## Core Web Vitals

### LCP (Largest Contentful Paint) — Loading
- **Good:** < 2.5s
- **Needs Improvement:** 2.5-4.0s
- **Poor:** > 4.0s
- **Common LCP elements:** Hero images, large text blocks, video poster images
- **Fixes:** Optimize images, preload LCP element, reduce server response time, remove render-blocking resources, use CDN, implement responsive images with srcset

### INP (Interaction to Next Paint) — Interactivity
- **Good:** < 200ms
- **Needs Improvement:** 200-500ms
- **Poor:** > 500ms
- **Note:** INP replaced FID (First Input Delay) as a Core Web Vital in March 2024
- **Fixes:** Break up long tasks, reduce JavaScript execution, use web workers, optimize event handlers, defer non-critical JavaScript, reduce main thread work

### CLS (Cumulative Layout Shift) — Visual Stability
- **Good:** < 0.1
- **Needs Improvement:** 0.1-0.25
- **Poor:** > 0.25
- **Common causes:** Images without dimensions, dynamically injected ads, web fonts causing FOIT/FOUT
- **Fixes:** Set image/video dimensions, reserve ad space, avoid injecting content above viewport, use `transform` for animations, use `font-display: swap` with size-adjust

### Core Web Vitals Proxy Assessment

When CrUX data or Lighthouse is unavailable, assess CWV risk via HTML inspection:

| CWV | Proxy Signal | How to Check | Risk Level |
|-----|-------------|--------------|------------|
| **LCP** | Large hero image without preload | Check for `<link rel="preload">` on hero image | High if missing |
| **LCP** | Render-blocking resources | Count synchronous scripts/styles in `<head>` | High if > 5 |
| **INP** | Heavy JavaScript | Count total `<script>` tags and estimated JS size | Medium if > 20 scripts |
| **INP** | No deferred scripts | Scripts without `defer` or `async` | High if in `<head>` |
| **CLS** | Images without dimensions | `<img>` without `width`/`height` attributes | High — causes layout shift |
| **CLS** | Dynamic content injection | Ads, banners, or notifications injected above fold | High if detected |

## JavaScript Rendering

### Search Engine Rendering Considerations

Search engine crawlers handle JavaScript differently:

| Engine | JS Rendering | Notes |
|--------|-------------|-------|
| **Googlebot** | Renders JS (with delay) | May take days to render JS; first pass is HTML-only |
| **Bingbot** | Limited JS rendering | Relies more on initial HTML; JS content may be missed |
| **AI Search** | Varies by platform | Generally prefer server-rendered content |

### JavaScript Rendering Audit

| Check | What to Verify | Severity |
|-------|---------------|----------|
| **Initial HTML has content** | View source shows meaningful text content, not empty `<div id="root">` | Critical |
| **Meta tags in initial HTML** | Title, description, canonical present without JS execution | Critical |
| **Structured data in initial HTML** | JSON-LD blocks present in source HTML | High |
| **Noscript fallback** | `<noscript>` content provides fallback for non-JS crawlers | Medium |
| **SSR/SSG indicators** | Framework-specific indicators of server rendering (Next.js `__NEXT_DATA__`, Nuxt `__NUXT__`) | Informational |

### Recommendations by Rendering Type

| Rendering Type | SEO Risk | Recommendation |
|----------------|----------|----------------|
| **Static HTML** | Low | Best for SEO — all content immediately available |
| **SSR (Server-Side Rendering)** | Low | Good — content available on first request |
| **SSG (Static Site Generation)** | Low | Good — pre-rendered HTML |
| **CSR (Client-Side Rendering)** | High | Risky — content may not be indexed; implement SSR or prerendering |
| **Hybrid** | Medium | Ensure critical pages use SSR; less critical can be CSR |

## Structured Data Validation

### Schema.org Types for SEO

| Schema Type | Required Properties | Common Errors |
|-------------|-------------------|---------------|
| `Organization` | name, url | Missing logo, sameAs links |
| `WebSite` | name, url, potentialAction (SearchAction) | Missing search action |
| `Article` | headline, author, datePublished, publisher | Missing dateModified, author URL |
| `Product` | name, offers (price, currency, availability) | Missing reviews, invalid price format |
| `FAQPage` | mainEntity (array of Question/Answer) | Answers too short, FAQ not visible on page |
| `HowTo` | name, step (array of HowToStep) | Missing step names, no images |
| `BreadcrumbList` | itemListElement (ListItem array) | Incorrect position values, missing items |
| `LocalBusiness` | name, address, telephone | Inconsistent NAP data |

### Validation Checklist
- [ ] JSON-LD is valid JSON (no parse errors)
- [ ] Every object has `@context` and `@type`
- [ ] Data matches visible page content
- [ ] No deprecated schema types used
- [ ] Required properties present for each type
- [ ] URLs in schema are absolute and accessible
- [ ] Images referenced in schema exist and load

## Sitemap

### XML Sitemap Requirements
- Located at `/sitemap.xml` or declared in robots.txt
- Contains all indexable pages (and only indexable pages)
- Excludes noindexed, redirected, and 404 pages
- Includes `<lastmod>` dates (accurate, not auto-generated)
- Under 50,000 URLs per file (use sitemap index for larger sites)
- Under 50MB uncompressed per file
- Valid XML format

### XML Sitemap Best Practices
- Use sitemap index file to organize large sites by section
- Include image sitemaps for media-heavy sites
- Include video sitemaps if video content is present
- Submit sitemap in Google Search Console and Bing Webmaster Tools
- Update `<lastmod>` only when content actually changes (not on every build)
- Include `<changefreq>` and `<priority>` as hints (search engines may ignore)
- Monitor sitemap for coverage: indexed URLs vs. submitted URLs

### Sitemap Audit Checks
- [ ] Sitemap exists and is accessible
- [ ] Declared in robots.txt
- [ ] URLs match canonical versions
- [ ] No non-200 URLs included
- [ ] No noindex URLs included
- [ ] Lastmod dates are meaningful
- [ ] Coverage: key pages are included

## Robots.txt

### Structure
```
User-agent: *
Allow: /
Disallow: /admin/
Disallow: /api/
Disallow: /search?

Sitemap: https://example.com/sitemap.xml
```

### Common Robots.txt Patterns

| Pattern | Purpose | Risk |
|---------|---------|------|
| `Disallow: /` | Block entire site | Critical — prevents all indexing |
| `Disallow: /admin/` | Block admin area | Safe — standard practice |
| `Disallow: /api/` | Block API endpoints | Safe — not meant for indexing |
| `Disallow: /search?` | Block search result pages | Recommended — prevents thin content indexing |
| `Disallow: /*?sort=` | Block sorted versions | Recommended — prevents duplicate content |
| `Disallow: /tag/` | Block tag pages | Depends — may have value as landing pages |
| `Allow: /api/public/` | Override broader disallow | Use when specific paths should be crawlable |

### Audit Checks
- [ ] File exists at domain root
- [ ] Not blocking important content pages
- [ ] Not blocking CSS/JS files needed for rendering
- [ ] Sitemap location declared
- [ ] No overly broad Disallow rules
- [ ] Specific rules for known crawlers if needed

## International SEO

### hreflang Implementation

hreflang tags tell search engines which language/region version to show for different users:

```html
<link rel="alternate" hreflang="en" href="https://example.com/page" />
<link rel="alternate" hreflang="es" href="https://example.com/es/page" />
<link rel="alternate" hreflang="fr-CA" href="https://example.com/fr-ca/page" />
<link rel="alternate" hreflang="x-default" href="https://example.com/page" />
```

### hreflang Rules
- Every page must include hreflang self-reference
- Reciprocity required: if A points to B, B must point back to A
- Include `x-default` for users not matching any specified language/region
- Use valid ISO 639-1 language codes and optional ISO 3166-1 country codes
- Place in `<head>`, HTTP headers, or XML sitemap (not mixed)

### URL Structure for International Sites

| Strategy | Example | Pros | Cons |
|----------|---------|------|------|
| **ccTLD** | `example.de`, `example.fr` | Strong geo-targeting signal, user trust | Expensive, separate domain authority |
| **Subdirectory** | `example.com/de/`, `example.com/fr/` | Shared domain authority, easy to manage | Weaker geo signal |
| **Subdomain** | `de.example.com`, `fr.example.com` | Separate hosting possible | Split domain authority, complex setup |

Recommendation: Subdirectory approach for most sites — best balance of SEO benefit and management complexity.

### Geo-Targeting Checklist
- [ ] hreflang tags correctly implemented with reciprocity
- [ ] x-default fallback specified
- [ ] Content genuinely localized (not just machine-translated)
- [ ] Local currency, phone formats, and address formats used
- [ ] Country-specific structured data (LocalBusiness, address)
- [ ] Google Search Console geo-targeting configured (for subdirectories)

## Technical Issue Output Format

```markdown
## Issue: [Issue Name]

**Severity:** [Critical / High / Medium / Low]
**Category:** [Speed / Crawlability / Indexing / Mobile / CWV / Sitemap / Robots / JS Rendering / International]
**Affected URLs:** [count or list]

**Description:** [What the issue is]
**Impact:** [How it affects SEO performance]
**Fix:** [Specific steps to resolve]
**Effort:** [Low / Medium / High]
```
