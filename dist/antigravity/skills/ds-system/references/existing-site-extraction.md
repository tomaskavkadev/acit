# Existing Site Extraction Protocol — ds-system

Used in Phase 1 (Context Gathering) when the project redesigns, refactors, or refreshes an existing live website or application. The extraction runs before any token or component decisions, because it is the factual foundation for them.

**Detection:** This protocol activates when any of these are true:
- The outcome references an existing URL (e.g., "redesign sportresort.cz")
- The runbook is #19 (Website / App Refactor & Redesign) or #17 (Migration / Replatforming)
- The AC mentions "keep the brand", "same colors", "keep the logo", or similar preservation intent
- An existing site URL was provided during intake/disambiguation

**Extraction Protocol:**

1. **Open the existing site** using `agent-browser open <URL>`
2. **Extract the actual color palette** from the site's CSS:
   - Use `agent-browser` JS evaluation to read computed styles on key elements (headings, buttons, links, backgrounds, accents)
   - Download and read external CSS files referenced by the page
   - Record every brand color as an exact hex value: `Primary: #4E9C00, Secondary: #333333, ...`
   - Record colors exactly rather than inventing or approximating them: `#3D8B37` is not `#4E9C00`.
3. **Extract typography:**
   - Read computed `font-family` from body, headings, and navigation
   - Identify the exact font names (e.g., "Museo Sans Rounded", not "a rounded sans-serif")
   - Record font weights used (check multiple elements: body, h1, h2, bold text, nav items)
   - Check if web fonts are loaded via Google Fonts, Adobe Fonts, or self-hosted @font-face
4. **Download the actual logo:**
   - Locate the logo element (usually `<img>`, `<svg>`, or background-image on a header element)
   - Download the actual file (SVG preferred, PNG/WebP as fallback). Use `curl` or `agent-browser` to save it.
   - If the logo is an inline SVG, extract the SVG markup
   - Use the actual logo file rather than recreating the logo as styled text, because a text approximation changes the brand mark.
5. **Download font files** (if self-hosted):
   - Read @font-face declarations from the site's CSS
   - Download each referenced font file (woff2, woff, ttf)
   - If fonts are from a service (Google Fonts, Adobe Fonts), document the font name and service for proper inclusion
6. **Extract spacing and layout patterns:**
   - Measure section padding, grid gaps, card padding on 3-5 key pages
   - Document the spacing scale the site uses
7. **Capture reference screenshots:**
   - Screenshot the homepage, one interior page, and one feature page on desktop (1440px) and mobile (375px)
   - These screenshots become the reference baseline for visual verification throughout the build

**Output:** An `existing-site-extraction.md` document with:
- Color palette (exact hex values, labeled by usage)
- Typography (font names, weights, sizes)
- Logo file path (downloaded to project assets)
- Font file paths (downloaded or service reference)
- Spacing patterns
- Reference screenshot file paths

This document is a required input for Phase 3 (Foundation Tokens). Token decisions that contradict the extracted values need explicit AC approval.
