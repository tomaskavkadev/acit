# Verify What You Write — Reference Protocol

Every skill that produces files must verify its output before reporting completion. This protocol defines what "verified" means for each output type.

## Why This Exists

In the sportresort.cz session, multiple skills wrote files without verifying them:
- CSS referenced font files that did not exist on disk
- Colors were invented (#3D8B37) instead of extracted from the real site (#4E9C00)
- A logo was recreated as styled text instead of downloading the actual SVG
- 8 pages were built and marked "complete" without any visual review
- The skill claimed "1:1 match with design" without screenshot evidence

All of these failures would have been caught by verifying the output before claiming completion.

## Verification by Output Type

### UI Files (HTML, CSS, JSX, TSX, Vue, Svelte, Astro)

**Method:** Browser verification with `agent-browser`

1. Start the dev server (or confirm it is running)
2. Navigate to the affected page(s)
3. Take screenshots on desktop (1440px) and mobile (375px)
4. Confirm:
   - Page renders without console errors
   - Layout matches the design spec, wireframe, or design-taste standards
   - All assets load (fonts, images, icons — no 404s, no fallback fonts)
   - Colors match design system tokens
5. If a design reference exists (comp, wireframe, existing production site), compare side-by-side

**Not sufficient:** "The build passes" as sole evidence of UI correctness. Build success verifies syntax, not visual output.

### Config Files (build config, deploy config, env)

**Method:** Run the relevant command

1. For build config (astro.config, vite.config, webpack.config, etc.): run the build command, confirm exit code 0
2. For deploy config (Dockerfile, docker-compose, Cloudflare wrangler.toml): run a dry-run or build, confirm no errors
3. For environment config: verify required variables are documented and (if applicable) the app starts without missing-env errors

### Content Files (copy, documentation, markdown)

**Method:** Placeholder scan and source match

1. Write the content from the approved copy (from mk-content or AC-provided text), not from memory
2. Scan the written file for placeholder text, Lorem ipsum, and TODO markers (for example `grep -nE 'Lorem ipsum|TODO|TBD|\[placeholder' <file>`)

### Asset References (fonts, images, icons)

**Method:** File existence check

After writing any file that references external assets, verify each referenced file exists:

```
@font-face { src: url('/fonts/MuseoSansRounded-500.woff2') }
→ ls public/fonts/MuseoSansRounded-500.woff2  (must exist)

<img src="/images/logo.svg" />
→ ls public/images/logo.svg  (must exist)

background-image: url('/images/hero.jpg')
→ ls public/images/hero.jpg  (must exist)
```

**If a referenced file does not exist:** This is a blocking defect. Either:
- Download or create the missing file before proceeding
- Remove the reference until the file is available

**Not acceptable:** Writing @font-face rules and hoping the font files will be added later. They won't.

### API Endpoints (routes, handlers)

**Method:** Request verification

1. Start the server
2. Send a request to the new/modified endpoint
3. Confirm the response matches the spec (status code, body structure, headers)

## Completion Output Integration

When a skill completes, the Verified section of the completion output (see [workflow-protocol.md](../../shared-references/workflow-protocol.md)) must include evidence from this protocol:

```text
Verified:
- Browser screenshots captured on desktop (1440px) and mobile (375px) — homepage, /about, /contact
- All 3 font files confirmed present: public/fonts/MuseoSansRounded-{500,700,900}.woff2
- Logo SVG confirmed present: public/images/logo.svg
- Build command (pnpm build) passed — exit code 0
- Colors spot-checked: primary green renders as #4E9C00 (correct)

NOT verified (blind spots):
- Cross-browser rendering beyond Chrome
- Performance under realistic traffic load
- Print stylesheet
```

## Core Rule Reference

This protocol enforces **core rule #12** in [rationalization-resistance.md](rationalization-resistance.md): claim completion only with verification evidence.

A skill that writes files and reports completion without verification evidence is in violation. The verification does not need to be exhaustive — it needs to exist and be honest about what it covers and what it doesn't.
