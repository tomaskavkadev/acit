# Technical SEO Audit Checklist

50+ point checklist organized by category. Each item includes what to check, how to evaluate it, and severity if it fails.

---

## 1. Crawlability & Indexation

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 1.1 | **robots.txt exists** | Fetch `<origin>/robots.txt` — should return 200 with valid directives | High |
| 1.2 | **robots.txt not blocking important pages** | Parse Disallow rules — ensure key pages (homepage, product pages, blog) are not blocked | Critical |
| 1.3 | **XML sitemap exists** | Fetch `<origin>/sitemap.xml` — should return 200 with valid XML | High |
| 1.4 | **Sitemap referenced in robots.txt** | Check robots.txt for `Sitemap:` directive | Medium |
| 1.5 | **Sitemap URLs are accessible** | Spot-check 3-5 URLs from sitemap — all should return 200 | High |
| 1.6 | **Canonical tags present** | Every page should have `<link rel="canonical">` pointing to itself or the preferred version | High |
| 1.7 | **No conflicting canonicals** | Canonical URL should not itself point to a different canonical | Critical |
| 1.8 | **No noindex on important pages** | Check `<meta name="robots">` — key pages should not have `noindex` | Critical |
| 1.9 | **HTTP status codes** | All audited pages return 200. Flag 3xx, 4xx, 5xx | High |
| 1.10 | **No redirect chains** | Pages should resolve in one redirect hop maximum | Medium |

## 2. Page Speed & Performance

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 2.1 | **Reasonable resource count** | Count `<script>` and `<link rel="stylesheet">` tags — flag if >15 scripts or >10 stylesheets | Medium |
| 2.2 | **No render-blocking resources in head** | Check for synchronous `<script>` tags without `async`/`defer` in `<head>` | High |
| 2.3 | **Images have explicit dimensions** | `<img>` tags should have `width` and `height` attributes to prevent layout shift | Medium |
| 2.4 | **Images use modern formats** | Check `src` extensions — prefer WebP/AVIF over PNG/JPG for photographic content | Low |
| 2.5 | **Lazy loading on below-fold images** | Images not in the initial viewport should have `loading="lazy"` | Medium |
| 2.6 | **No excessive inline styles** | Flag pages with >50 inline `style` attributes — indicates missing CSS architecture | Low |
| 2.7 | **No console errors on load** | Capture `agent-browser errors` — JavaScript errors degrade experience and may block rendering | High |

## 3. Mobile Friendliness

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 3.1 | **Viewport meta tag present** | `<meta name="viewport" content="width=device-width, initial-scale=1">` or similar | Critical |
| 3.2 | **Viewport not disabling zoom** | Viewport should not set `maximum-scale=1` or `user-scalable=no` | Medium |
| 3.3 | **No horizontal scroll indicators** | Check if content width declarations exceed viewport — fixed-width containers >1024px | High |
| 3.4 | **Readable font sizes** | No `font-size` declarations below 12px in critical content areas | Medium |
| 3.5 | **Touch target sizing** | Interactive elements (links, buttons) should be at least 44x44px for tap targets | Medium |
| 3.6 | **Mobile content parity** | Use `agent-browser set device` to verify mobile version has same content as desktop | High |
| 3.7 | **Mobile structured data parity** | JSON-LD and meta tags present in mobile-rendered version | High |

## 4. On-Page SEO

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 4.1 | **Title tag present and unique** | Every page has `<title>` with content. No two audited pages share the same title | Critical |
| 4.2 | **Title tag length** | Between 30-60 characters. Flag if outside range | Medium |
| 4.3 | **Meta description present** | Every page has `<meta name="description">` with content | High |
| 4.4 | **Meta description length** | Between 120-160 characters. Flag if outside range | Medium |
| 4.5 | **Exactly one H1 per page** | Each page should have exactly one `<h1>`. Flag zero or multiple | High |
| 4.6 | **H1 matches/complements title** | H1 content should be related to the title tag — not identical, but thematically aligned | Low |
| 4.7 | **Logical heading hierarchy** | Headings should follow order (H1 > H2 > H3). Flag skipped levels (H1 directly to H3) | Medium |
| 4.8 | **URL structure is clean** | URLs should be lowercase, hyphen-separated, without query parameters for content pages | Medium |
| 4.9 | **No duplicate titles across pages** | Compare title tags across all audited pages — each should be unique | High |
| 4.10 | **No duplicate meta descriptions** | Compare descriptions across all audited pages — each should be unique | Medium |

## 5. Structured Data

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 5.1 | **Schema.org markup present** | At least one `<script type="application/ld+json">` block on the homepage | High |
| 5.2 | **JSON-LD is valid JSON** | Parse each LD+JSON block — should not throw parse errors | Critical |
| 5.3 | **Schema includes @type** | Each JSON-LD object has a `@type` property | High |
| 5.4 | **Organization/WebSite schema on homepage** | Homepage should have Organization or WebSite schema at minimum | Medium |
| 5.5 | **Open Graph tags present** | `og:title`, `og:description`, `og:image` should be set on all pages | Medium |
| 5.6 | **Open Graph image accessible** | `og:image` URL should be an absolute URL with a valid image extension | Medium |
| 5.7 | **Twitter Card meta tags** | Check for `twitter:card`, `twitter:title`, `twitter:description` | Low |
| 5.8 | **Schema types match page purpose** | Article pages have Article/BlogPosting schema, product pages have Product schema, FAQ sections have FAQPage schema | Medium |
| 5.9 | **BreadcrumbList schema present** | Navigation breadcrumbs represented in JSON-LD for breadcrumb SERP display | Low |

## 6. Security

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 6.1 | **HTTPS enabled** | Site should load over HTTPS | Critical |
| 6.2 | **HTTP redirects to HTTPS** | Loading the HTTP version should 301-redirect to HTTPS | High |
| 6.3 | **No mixed content** | All resources (images, scripts, stylesheets) should load over HTTPS. Check console for mixed content warnings | High |
| 6.4 | **No insecure form actions** | `<form>` elements should not submit to HTTP URLs | High |
| 6.5 | **Valid SSL certificate** | Page loads without certificate errors (agent-browser will flag these) | Critical |

## 7. Accessibility (SEO-Relevant)

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 7.1 | **All images have alt text** | Every `<img>` should have a non-empty `alt` attribute. Decorative images may use `alt=""` | High |
| 7.2 | **Lang attribute on HTML** | `<html>` tag should have a `lang` attribute (e.g., `lang="en"`) | High |
| 7.3 | **Heading hierarchy is logical** | Same as 4.7 — no skipped heading levels | Medium |
| 7.4 | **Links have descriptive text** | Flag links with text like "click here", "read more", "link" without surrounding context | Medium |
| 7.5 | **ARIA landmarks present** | At least `<main>`, `<nav>`, or equivalent ARIA roles on primary content areas | Low |
| 7.6 | **Form inputs have labels** | `<input>` elements should have associated `<label>` elements or `aria-label` | Medium |

## 8. Internal Linking

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 8.1 | **Homepage links to key pages** | Homepage should contain links to the most important sections/pages | High |
| 8.2 | **No orphan pages in sample** | Every audited page (except homepage) should be linked from at least one other audited page | Medium |
| 8.3 | **Reasonable internal link count** | Each page should have between 10-150 internal links. Flag extremes | Medium |
| 8.4 | **No broken internal links** | Internal links should not point to 404 pages (check href values against audited pages) | High |
| 8.5 | **Anchor text is descriptive** | Internal links should use meaningful text, not just "here" or bare URLs | Medium |
| 8.6 | **Navigation is consistent** | Primary navigation should be present on all pages with the same structure | Medium |

## 9. Content Quality

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 9.1 | **No thin content pages** | Each page should have at least 300 words of meaningful text content (excluding nav, footer, boilerplate) | High |
| 9.2 | **Content-to-code ratio** | Text content should represent a reasonable portion of the page. Flag pages where body text is <10% of total HTML | Medium |
| 9.3 | **No duplicate content across pages** | Compare body text across audited pages. Flag pages with >80% text similarity | High |
| 9.4 | **Proper text formatting** | Content should use paragraphs, lists, and headings — not one giant text block | Low |
| 9.5 | **No keyword stuffing signals** | Flag if any single word (excluding stop words) appears in >5% of the body text | Medium |
| 9.6 | **Image content supports text** | Pages with substantial content should include at least one relevant image | Low |

## 10. International SEO

Evaluate these items when hreflang tags or multi-language signals are detected during crawl.

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 10.1 | **hreflang tags present** | Check for `<link rel="alternate" hreflang="x">` tags on pages serving multiple languages/regions | High |
| 10.2 | **hreflang reciprocity** | If page A declares hreflang to page B, page B must declare hreflang back to page A | Critical |
| 10.3 | **hreflang x-default present** | At least one version should have `hreflang="x-default"` as the fallback | Medium |
| 10.4 | **hreflang URLs accessible** | Spot-check hreflang target URLs — all should return 200 | High |
| 10.5 | **Language consistency** | Page content language matches the declared hreflang language code | High |
| 10.6 | **Geo-targeting signals** | Check for country-specific structured data, currency, phone formats appropriate to declared region | Medium |
| 10.7 | **No hreflang in mixed locations** | hreflang should be in one place only: HTML head, HTTP headers, or sitemap — not mixed | Medium |

## 11. JavaScript Rendering

Evaluate these items to assess client-side rendering risks for search engine indexing.

| # | Check | How to Evaluate | Severity |
|---|-------|-----------------|----------|
| 11.1 | **Initial HTML contains meaningful content** | View page source (not rendered DOM) — should contain text content, not just empty `<div id="root">` | Critical |
| 11.2 | **Meta tags in initial HTML** | Title, description, and canonical should be present in source HTML without JS execution | Critical |
| 11.3 | **Structured data in initial HTML** | JSON-LD blocks present in source HTML, not injected by JavaScript | High |
| 11.4 | **Noscript fallback** | `<noscript>` tag provides meaningful fallback content or message | Medium |
| 11.5 | **CSR framework detection** | Detect React (`#root`, `__NEXT_DATA__`), Vue (`#app`, `data-v-`), Angular (`ng-app`) — flag if no SSR indicators present | High |
| 11.6 | **Content renders within 5 seconds** | Compare body text immediately after load vs. after 5-second wait — content should be available quickly | High |

---

## Page-Level SEO Scoring

In addition to site-wide category scores, produce a per-page score for each audited page:

| Factor | Weight | Description |
|--------|--------|-------------|
| Title & Meta | 25% | Title tag quality, meta description, uniqueness |
| Content Quality | 25% | Word count, heading structure, keyword presence, originality |
| Structured Data | 15% | JSON-LD presence and validity, Open Graph tags |
| Technical Health | 15% | Load signals, mobile rendering, canonical correctness |
| Internal Links | 10% | Inbound/outbound internal links, anchor text quality |
| Media Optimization | 10% | Image alt text, dimensions, lazy loading, modern formats |

Page score = weighted sum, presented alongside the page URL in the report.

---

## Severity Reference

| Severity | Meaning | Report Section |
|----------|---------|----------------|
| **Critical** | Directly blocks indexation or causes major ranking damage. Fix immediately. | Critical Issues |
| **High** | Significant impact on SEO performance. Fix within a week. | High Priority |
| **Medium** | Noticeable improvement to SEO health. Fix when possible. | Medium Priority |
| **Low** | Minor optimization or polish. Nice to have. | Low Priority |

## Scoring

Each item is scored based on its status:

- **Pass** = full weight
- **Warning** = half weight (partially correct, minor issues)
- **Fail** = zero weight
- **N/A** = excluded from calculation

Category score = (earned points / possible points) * 100, then weighted per the category weights defined in the main workflow.
