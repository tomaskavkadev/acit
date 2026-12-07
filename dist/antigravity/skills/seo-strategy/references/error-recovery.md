# Error Recovery — seo-strategy

## Rationalization Resistance

### Core rules

1. **Base the strategy on keyword research**, because a strategy without keywords is guesswork.
2. **Include GEO (AI search optimization)**, because a growing share of discovery happens inside AI answers.

### Rationalization Table

| Excuse the Model Generates | Reality |
|---|---|
| "We know our keywords" | Research validates or finds new opportunities. |
| "AI search doesn't matter yet" | GEO is the future. Include it now. |

### Red Flags

- Skipping keyword research → do it first; keywords are foundational.
- Omitting GEO → add the AI search readiness assessment.


## Integration

| Direction | Skills |
|-----------|--------|
| **Called By** | `run` (Stage 4) |
| **Calls** | `keyword-researcher` (agent), `competitor-seo-analyst` (agent), `technical-seo-auditor` (agent) |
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
