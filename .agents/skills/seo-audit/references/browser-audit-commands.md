# Browser Audit Commands Reference

Agent-browser command templates for SEO data collection. Use these during Phase 2 (Crawl) to extract structured data from each page.

---

## Page Data Collection

Open each page and gather core SEO data:

```bash
# Open each page and gather data
agent-browser open <page-url>
agent-browser snapshot -i --json       # DOM structure, interactive elements
agent-browser get text body --json     # Page text content
agent-browser execute "JSON.stringify({
  title: document.title,
  metaDescription: document.querySelector('meta[name=description]')?.content || '',
  canonical: document.querySelector('link[rel=canonical]')?.href || '',
  h1s: [...document.querySelectorAll('h1')].map(e => e.textContent.trim()),
  h2s: [...document.querySelectorAll('h2')].map(e => e.textContent.trim()),
  images: [...document.querySelectorAll('img')].map(e => ({src: e.src, alt: e.alt})),
  links: [...document.querySelectorAll('a[href]')].map(e => ({href: e.href, text: e.textContent.trim()})),
  scripts: document.querySelectorAll('script').length,
  stylesheets: document.querySelectorAll('link[rel=stylesheet]').length,
  viewport: document.querySelector('meta[name=viewport]')?.content || '',
  charset: document.characterSet,
  lang: document.documentElement.lang,
  robots: document.querySelector('meta[name=robots]')?.content || '',
  ogTitle: document.querySelector('meta[property=\"og:title\"]')?.content || '',
  ogDescription: document.querySelector('meta[property=\"og:description\"]')?.content || '',
  ogImage: document.querySelector('meta[property=\"og:image\"]')?.content || '',
  structuredData: [...document.querySelectorAll('script[type=\"application/ld+json\"]')].map(e => e.textContent),
  hreflang: [...document.querySelectorAll('link[rel=alternate][hreflang]')].map(e => ({lang: e.hreflang, href: e.href}))
})"
```

---

## Rendered HTML Verification

Verify that meta tags and structured data are present in the rendered DOM (not just source HTML). This catches JavaScript rendering issues:

```bash
# Extract meta tags from rendered page
agent-browser open <page-url>
agent-browser eval "JSON.stringify({
  renderedTitle: document.title,
  renderedMeta: document.querySelector('meta[name=description]')?.content || 'MISSING',
  renderedCanonical: document.querySelector('link[rel=canonical]')?.href || 'MISSING',
  renderedSchemas: [...document.querySelectorAll('script[type=\"application/ld+json\"]')].map(e => {
    try { return JSON.parse(e.textContent)['@type']; } catch(e) { return 'INVALID_JSON'; }
  }),
  renderedH1: document.querySelector('h1')?.textContent?.trim() || 'MISSING',
  bodyTextLength: document.body?.innerText?.length || 0
})"
```

---

## Mobile-First Indexing Verification

Use device emulation to verify mobile rendering:

```bash
# Switch to mobile device for mobile-first checks
agent-browser set device "iPhone 14"
agent-browser open <page-url>
agent-browser eval "JSON.stringify({
  viewportWidth: window.innerWidth,
  viewportHeight: window.innerHeight,
  mobileTitle: document.title,
  mobileMeta: document.querySelector('meta[name=description]')?.content || 'MISSING',
  mobileH1: document.querySelector('h1')?.textContent?.trim() || 'MISSING',
  mobileBodyText: document.body?.innerText?.length || 0,
  mobileSchemas: [...document.querySelectorAll('script[type=\"application/ld+json\"]')].length,
  horizontalOverflow: document.documentElement.scrollWidth > window.innerWidth
})"
# Reset to desktop after mobile checks
agent-browser set device "Desktop"
```

---

## JavaScript Rendering Audit

Check if content requires JavaScript to render (critical for search engine crawling):

```bash
# Compare initial HTML content vs rendered content
agent-browser open <page-url>
agent-browser eval "JSON.stringify({
  jsDisabledContent: document.querySelector('noscript')?.textContent?.length || 0,
  totalScripts: document.querySelectorAll('script').length,
  deferredScripts: document.querySelectorAll('script[defer]').length,
  asyncScripts: document.querySelectorAll('script[async]').length,
  bodyTextLength: document.body?.innerText?.length || 0,
  hasReactRoot: !!document.getElementById('root') || !!document.getElementById('__next'),
  hasVueApp: !!document.getElementById('app') && document.querySelectorAll('[data-v-]').length > 0,
  dynamicContent: document.querySelectorAll('[data-reactroot], [ng-app], [data-v-]').length > 0
})"
```

---

## Supplemental Checks

```bash
# robots.txt
agent-browser open <origin>/robots.txt

# sitemap.xml
agent-browser open <origin>/sitemap.xml

# Console errors
agent-browser errors
```
