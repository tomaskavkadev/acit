# Experience Review Protocol — run (Step 3.14)

Full-site visual verification on the running staging site before production deployment. This is a blocking gate — the pipeline does not advance to step 3.15 until all critical visual defects are resolved.

## Protocol

1. **Start the staging site** and verify it is accessible via `agent-browser open`
2. **Navigate every page** in the site (not just "primary user journeys" — every page)
3. **Screenshot each page** on both desktop (1440px) and mobile (375px) viewports using `agent-browser screenshot --full`
4. **Asset Loading Verification** — For each page, confirm:
   - All fonts render correctly (no fallback font substitution visible)
   - All images and logos load (no broken image placeholders)
   - All icons render (no missing icon squares)
   - CSS loads completely (no unstyled content flashes)
5. **Design Fidelity Check** — For each page, evaluate:
   - **Color accuracy** — compare rendered colors against design system tokens. If redesigning an existing site, compare against the extracted brand palette. Use `agent-browser` JS evaluation to read computed styles if needed.
   - **Typography accuracy** — verify the correct font family renders (inspect computed `font-family`), not a fallback
   - **Layout correctness** — sections align, spacing is consistent, no overlapping elements
   - **Mobile usability** — touch targets 44x44px minimum, no horizontal scroll, readable text
6. **Navigation completeness** — Can a user reach any page in 2 clicks from the homepage?
7. **Interactive state verification** — Test hover, focus, and click states on primary interactive elements
8. **Comparison against reference** (if applicable):
   - For redesigns: compare against the existing production site for brand asset fidelity (logo, colors, fonts must match the original brand, not invented alternatives)
   - For new builds: compare against approved wireframes/design comps
9. **Produce a defect report** — For each defect found:

   | Page | Viewport | Defect | Severity | Evidence (screenshot) |
   |------|----------|--------|----------|----------------------|

   Severity levels:
   - **Critical** — missing assets (fonts not loading, images broken, logo missing), wrong brand colors, layout broken
   - **High** — visual inconsistency with design system, mobile layout issues, navigation broken
   - **Medium** — spacing inconsistencies, minor alignment issues, non-blocking visual polish
   - **Low** — cosmetic preferences, minor mobile adjustments

10. **Gate decision:**
    - **Critical or high defects exist** — Loop back to the relevant build step (3.8 for implementation fixes, 3.5 for design system fixes). Present step 3.15 only after they are fixed, because 3.15 asks the AC to approve production.
    - **Only medium/low defects** — Present to AC with the defect report. AC decides: fix before shipping, ship and fix later, or accept as-is.
    - **No defects** — Proceed to step 3.15.

## Anti-Patterns (from sportresort.cz failures)

- **Claim "1:1 match" only with screenshot comparison evidence.** The words "matches the design" require side-by-side screenshots.
- **Verify font loading on every page,** because @font-face CSS that references nonexistent font files is a critical defect.
- **Use the brand colors from the design system or the extracted palette.** If the design system specifies #4E9C00, the rendered color must be #4E9C00, not #3D8B37.
- **Use the actual brand assets.** A text-based "logo" is not the same as the actual SVG/PNG logo file.
