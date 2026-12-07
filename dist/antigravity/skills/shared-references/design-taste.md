# Design Taste

Visual design standards and anti-AI-slop rules for frontend implementation. The goal: production-grade interfaces that look intentionally designed, not generically generated. Used by frontend-developer, web-design-reviewer, and usability-reviewer agents.

---

## Core Principle

Every interface needs an aesthetic point of view. Before implementation, commit to a direction:

- **Purpose & audience** — what problem does this solve, who is it for?
- **Tone** — minimal, editorial, playful, industrial, luxury, brutalist, or something else entirely
- **Differentiation** — what single quality makes this memorable?

Defaults are what make an interface look generated, so each visual choice below should be made on purpose for this product rather than inherited from a template.

### Design Decisions (required before building)

Record this block in the design spec or the implementation plan before writing any frontend code. Reviewers check the built UI against it, so a missing or vague block means the review has nothing to hold the output to.

```markdown
## Design Decisions
- Display typeface: <family> — weights used: <e.g. 600, 700>
- Text typeface: <family> — weights used: <e.g. 400, 500>
- Type scale: <ratio or explicit sizes, e.g. 14 / 16 / 20 / 28 / 40 / 64 px>, body line-height <e.g. 1.6>, heading line-height <e.g. 1.05>
- Image/illustration style: <e.g. documentary product photography, flat two-tone line illustrations, 3D renders, abstract generative shapes, none (type-only)> — source: <stock set / custom / generated / client assets>
- Background base and accent: <exact token values>
- Banned patterns checked: yes (see "Banned Default Patterns")
```

If the project already has a design system, copy its values into the block instead of choosing new ones.

---

## Banned Default Patterns

Models reproduce named patterns far more reliably than they avoid a vague "AI look", so these are listed concretely. Don't use any of them unless the design spec or brand explicitly asks for it:

- Cream, beige, or off-white "paper" backgrounds as the default page base
- An italic or differently colored accent word inside a heading (e.g. "Build *faster* products")
- 01 / 02 / 03 numbering on sections, features, or steps
- Pill-shaped (`rounded-full`) buttons used for every button
- Purple-to-blue (or violet-to-pink) gradients, gradient text, and glowing purple buttons
- Glassmorphism cards (`backdrop-blur` panels with translucent white borders) as the main card style
- Emoji used as bullets, icons, or section markers
- A centered hero with headline, subline, and two side-by-side CTA buttons as the default hero
- Three equal feature cards in a row with an icon on top of each
- A small uppercase "eyebrow" label with wide letter-spacing above every section heading
- Sparkle / magic-wand icons to signal "AI"

When the reviewer finds one of these without a spec reference, it is a finding, not a style preference.

---

## Typography

### Rules

- **Choose distinctive fonts** — avoid Arial, Inter, Roboto, system-ui as primary fonts. If the project doesn't specify a font, prefer Geist, Outfit, Cabinet Grotesk, Satoshi, or similar characterful options. Only use Inter if the project's design system explicitly specifies it.
- **Display headings:** `text-4xl md:text-6xl tracking-tighter leading-none` (or equivalent) — large, tight, impactful
- **Body text:** `text-base text-gray-600 leading-relaxed max-w-[65ch]` — readable line length
- **Serif fonts are banned for dashboard/software UIs** — reserve serif for editorial, marketing, or creative contexts
- **Use weight variety** — don't limit to 400 and 700. Introduce Medium (500) and SemiBold (600)
- **Tabular numbers** — apply `font-variant-numeric: tabular-nums` for columns of numbers
- **Text wrapping** — use `text-wrap: balance` on headings, `text-wrap: pretty` on body text
- **Letter spacing** — negative tracking on large headers (`tracking-tight`), positive for small caps or labels
- **Curly quotes** — use `"` `"` not `"`, and `…` not `...`

### Anti-Patterns

- All headings the same size or weight
- Body text wider than 65ch (hard to read)
- Orphaned words on final lines of headings
- Monospaced font used for non-code content

---

## Color & Surfaces

### Rules

- **No pure black** — never use `#000000`. Use off-black (zinc-950, slate-900, charcoal variants)
- **Maximum 1 accent color** — with saturation below 80%
- **Consistent gray family** — pick warm OR cool grays and stick with them. Never mix warm and cool.
- **Tinted shadows** — shadows should carry the background hue, not be generic gray. Use `shadow-[0_20px_40px_-15px_rgba(0,0,0,0.05)]` or similar
- **No "AI purple"** — the purple/blue gradient AI aesthetic is banned. No purple button glows, no neon gradients.
- **Neutral bases** — Zinc, Slate, or Stone for backgrounds, with a singular high-contrast accent (Emerald, Electric Blue, Deep Rose)
- **Glass effects only when the spec asks for them** — glassmorphism cards are on the banned list as a default. If the brand calls for glass, go beyond `backdrop-blur`: add a `border-white/10` inner border and `shadow-[inset_0_1px_0_rgba(255,255,255,0.1)]`
- **No flat sections** — add subtle texture: noise, grain, micro-patterns, or ambient gradients to break up large flat areas

### Anti-Patterns

- Pure `#000000` anywhere
- More than 2 accent colors competing for attention
- Purple/blue gradients (the AI calling card)
- Generic `shadow-md` on everything
- Inconsistent light sources (shadows pointing different directions)

---

## Layout & Spacing

### Rules

- **No `h-screen`** for full-height sections — always use `min-h-[100dvh]` to prevent mobile viewport jumping
- **Max-width constraints** — `max-w-7xl mx-auto` or `max-w-[1400px] mx-auto` for page layouts
- **CSS Grid over Flexbox math** — use Grid instead of complex flex percentage calculations
- **Layout variety** — avoid centering everything. Mix left-aligned, right-aligned, split-screen, and asymmetric layouts
- **Generous padding** — use `p-8` or `p-10` for card content, not `p-4`
- **Mobile collapse** — any asymmetric layout above `md:` falls back to strict single-column on mobile (`w-full px-4 py-8`), because asymmetric columns become unreadable at 375px
- **Variable border-radius** — vary by element hierarchy. Major containers: `rounded-2xl` or `rounded-[2.5rem]`. Inputs: `rounded-lg`. Badges: `rounded-full`.
- **Optical alignment** — mathematical centering can look off. Apply 1-2px adjustments for visual balance.
- **Content containers handle overflow** — use `truncate`, `line-clamp-*`, or `break-words`. Add `min-w-0` to flex children for truncation.

### Anti-Patterns

- `h-screen` (breaks on mobile)
- Everything centered with `text-center mx-auto`
- Generic 3-equal-card feature rows (the #1 AI layout cliché)
- Uniform padding on every element
- No max-width constraint (text stretches to full viewport)
- Cards overused where spacing and borders would suffice

---

## Interactive States

### Rules

Every interactive element implements these states, because users rely on them to know what the UI is doing:

- **Hover** — background shift, subtle scale, or translate (`hover:bg-gray-50`, `hover:scale-[1.02]`)
- **Active/pressed** — physical feedback: `active:scale-[0.98]` or `active:translate-y-[1px]`
- **Focus** — visible focus ring using `:focus-visible` (never just `:focus`)
- **Loading** — skeleton loaders matching the layout shape, not generic spinners
- **Empty** — composed "getting started" views, not just "No data"
- **Error** — clear inline messages with recovery actions, not `alert()` or toast-only
- **Success** — confirmation without exclamation marks ("Changes saved" not "Success!")
- **Disabled** — visually distinct, `cursor-not-allowed`, `pointer-events-none` where appropriate

### Transition Rules

- Add smooth `200-300ms` transitions, not instant state changes
- Specify properties: `transition-colors duration-200` not `transition-all`
- Use `cubic-bezier(0.16, 1, 0.3, 1)` for natural motion feel

---

## Motion & Animation

### Rules

- **Honor `prefers-reduced-motion`** — always wrap motion in a media query or Framer Motion's `useReducedMotion`
- **Animate only `transform` and `opacity`** — never `top`, `left`, `width`, `height` (causes layout thrash)
- **Spring physics** — prefer `type: "spring", stiffness: 100, damping: 20` over linear easing
- **Staggered reveals** — use `animation-delay` cascades for list/grid entries
- **Interruptible animations** — user actions must be able to cancel running animations
- **One hero moment** — a single well-orchestrated page load with staggered reveals creates more delight than scattered micro-interactions everywhere

### When Using Framer Motion

- Use `layout` and `layoutId` props for smooth re-ordering and shared element transitions
- Parent (`variants`) and children must reside in the same Client Component tree for `staggerChildren`
- Wrap dynamic lists in `<AnimatePresence>`
- Isolate perpetual/heavy animations in their own memoized Client Components

### Anti-Patterns

- `transition: all` (animates layout properties, causes jank)
- Linear easing (feels robotic)
- Animation on every element (exhausting, distracting)
- Missing `prefers-reduced-motion` support
- Mixing GSAP and Framer Motion in the same component tree

---

## Content Quality

### Rules

- **No placeholder content in production** — no Lorem Ipsum, no "John Doe", no "Acme Corp"
- **Organic data** — use realistic values: `47.2%` not `99.99%`, `+1 (312) 847-1928` not `555-0123`
- **No filler words** — ban: "Elevate", "Seamless", "Unleash", "Next-Gen", "Game-changer", "Delve", "Tapestry"
- **Active voice** — "Save your changes" not "Your changes have been saved"
- **Specific button labels** — "Create Project" not "Submit", "Delete Account" not "OK"
- **Error messages include fix** — "Email is required" not "Invalid input"
- **Second person** — "Your projects" not "The user's projects"
- **Title Case for headings/buttons, sentence case for body**
- **No exclamation marks in success messages** — confidence, not volume
- **No cutesy errors** — "Connection failed. Try again." not "Oops! Something went wrong!"

---

## Iconography

- **Don't default to Lucide/Feather** (the #1 AI icon choice) — prefer Phosphor, Heroicons, or custom sets
- **Consistent stroke width** — standardize across all icons
- **No cliché metaphors** — avoid rocketship for "Launch", shield for "Security"
- **No emoji in UI** — use proper icons or SVG primitives
- **Always include a favicon** — branded, not default

---

## Component Patterns to Avoid

| Generic Pattern | Better Alternative |
|---|---|
| 3-column equal card grid | Zig-zag layout, asymmetric grid, masonry, horizontal scroll |
| Accordion FAQ | Side-by-side lists, searchable help, progressive disclosure |
| 3-card testimonial carousel | Masonry wall, embedded social posts, rotating quotes |
| Modal for simple actions | Inline editing, slide-over panel, expandable section |
| Avatar circles exclusively | Mix with squircles or rounded squares |
| Sun/moon dark mode toggle | Dropdown, system preference detection, settings page |
| 4-column footer link grid | Simplified navigation, main paths + legal |
| Generic hero: centered H1 over image | Split-screen, left/right aligned, asymmetric whitespace |

---

## Code Quality Signals

- **Semantic HTML** — use `<nav>`, `<main>`, `<article>`, `<aside>`, `<section>`, `<header>`, `<footer>`. Not div soup.
- **No inline styles mixed with utility classes** — consolidate into one approach
- **Relative units** — `%`, `rem`, `em`, `max-width` instead of hardcoded pixel widths
- **Alt text on images** — descriptive for content images, `alt=""` for decorative
- **Clean z-index scale** — establish layers (base: 0, sticky: 10, dropdown: 20, modal: 30, toast: 40). No `z-[9999]`.
- **No commented-out code** — remove before shipping
- **Verify imports** — before importing a library, check `package.json`. Never hallucinate a dependency.
- **Meta tags** — `<title>`, description, `og:image`, social sharing tags

---

## Pre-Implementation Checklist

Before writing frontend code, verify:

- [ ] Design Decisions block recorded (typeface pair with scale, image/illustration style, base and accent colors)
- [ ] Font choice is intentional (not a generic default)
- [ ] Color palette defined with one accent, neutral base, no pure black
- [ ] Layout plan avoids generic 3-card grids and centered-everything
- [ ] All interactive states planned (hover, active, focus, loading, empty, error, success)
- [ ] Mobile-first responsive approach confirmed
- [ ] `min-h-[100dvh]` used instead of `h-screen` where applicable
- [ ] `prefers-reduced-motion` support planned for animations
- [ ] Approved copy available (no developer-written placeholder text)
- [ ] If redesigning existing site: brand assets extracted (colors, fonts, logo downloaded) — see ds-system Existing Site Extraction
- [ ] Font files exist on disk (or loaded from a verified CDN/service) before writing @font-face rules
- [ ] Logo file exists on disk before referencing it in HTML/CSS

## Pre-Shipping Checklist

Before submitting for review, verify:

- [ ] All states implemented (loading, empty, error, success)
- [ ] Keyboard navigation works (tab, enter, escape, arrow keys where relevant)
- [ ] Focus rings visible on all interactive elements
- [ ] Mobile layout tested at 375px width
- [ ] None of the Banned Default Patterns present unless the spec asks for them
- [ ] Rendered typefaces, sizes, and image style match the Design Decisions block
- [ ] Semantic HTML used throughout (not div soup)
- [ ] Images have `width`, `height`, and `alt`
- [ ] No `transition: all`, no `h-screen`, no `outline-none` without replacement
- [ ] Content uses approved copy, not placeholder text
- [ ] All @font-face font files exist and load correctly (no fallback font substitution)
- [ ] All image/icon files referenced in HTML/CSS exist (no 404s, no broken images)
- [ ] Brand colors in rendered output match design system tokens exactly (spot-check with computed styles)
- [ ] Logo renders as actual brand asset, not recreated text
