# Edge Cases — seo-strategy

## Edge Cases

| Scenario | Handling |
|----------|----------|
| **Brand-new domain with no content** | Skip on-page audit; focus on keyword research, technical setup recommendations, and content strategy from scratch; note zero baseline in strategy |
| **Single-page application (SPA)** | Flag as critical technical issue; assess server-side rendering status; focus GEO assessment on whether AI can extract content; recommend SSR/SSG implementation |
| **Domain with 10,000+ pages** | Sample top 20 pages by traffic proxy (linked from homepage, internal link count); extrapolate patterns; recommend full crawl tool for complete audit |
| **Internationalized site (multiple languages)** | Audit hreflang implementation; check each language version separately for a sample set; assess geo-targeting strategy; evaluate content parity |
| **Recently migrated domain** | Check for redirect completeness; compare old vs new URL patterns; assess if migration caused indexing issues; prioritize redirect chain cleanup |
| **Domain behind CDN/WAF** | Note potential false positives from CDN caching; verify content freshness; adjust crawl behavior for rate limiting; document CDN-specific findings |
