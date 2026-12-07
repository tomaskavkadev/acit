# Edge Cases — ds-system

| Scenario | Handling |
|----------|----------|
| No brand guidelines exist | Use sensible defaults (neutral palette, Inter/system font stack) and document as "starter tokens — replace when brand is defined" |
| AC requests only tokens, no components | Run Phases 1-4 and 6 only; skip Phase 5 and adjust Phase 7 audit scope accordingly |
| Project uses multiple tech stacks (e.g., React + static site) | Generate all required output formats; document which format is canonical for each sub-project |
| Existing hard-coded values need migration to tokens | Read migration strategies in design-tokens.md; produce a migration map (old value -> new token) alongside the token files |
| AC requests a single component only | Run full workflow but scope Phase 5 to one component; still run full audit |
| Design system already exists and needs extension | Load existing tokens first; propose new tokens that extend (not conflict with) existing scales |
| Redesigning an existing live site | Run the Existing Site Extraction protocol in Phase 1 before any token decisions. Extract real colors, fonts, logo, and spacing. Token decisions must reference extracted values, not invented alternatives. |
| Existing site fonts are not freely available | Document the font name, inform AC of licensing requirements, and ask for direction: purchase license, find an open-source alternative (AC approves), or use a different font. Never reference a font file that does not exist. |
| Logo is embedded in a complex page layout | Use `agent-browser` to isolate the logo element. If inline SVG, extract the markup. If raster image embedded in a background, screenshot and crop. Always get the actual asset. |
