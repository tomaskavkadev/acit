# Company Brain Schema

The Company Brain (`.acit/company-brain/`) is the AC's strategic context. It tells the AI what you're building toward, who you're building for, what constraints apply, and how your brand sounds and looks. Without it, AI validation returns `Alignment: UNKNOWN` and skills operate without strategic grounding.

**Company Brain is required.** Workflow cannot proceed without at least **Good** completeness (all 5 core files). Use `/acit:context` to create or update it interactively.

**Time to fill:** 15-20 minutes for core sections. Brand manual sections are optional and can be added incrementally.

---

## Directory Structure

```
.acit/company-brain/
  vision.md                — What are you building toward?
  mission.md               — What do you do and for whom?
  personas.md              — Who are your target users?
  priorities.md            — Current strategic priorities, ranked
  red-lines.md             — What you will NOT do
  strategy.md              — Current approach/thesis (optional core)
  brand/                   — Brand manual (all optional, enhances content/design/marketing skills)
    voice-tone.md          — How your brand sounds
    visual-identity.md     — How your brand looks
    value-proposition.md   — Why customers choose you
    tagline.md             — Your elevator pitch
    competitive-positioning.md — How you differentiate
    communication-guidelines.md — Messaging do's and don'ts
    product-principles.md  — What guides product decisions
```

---

## Core Files (5 required + 1 optional)

### vision.md

```markdown
# Vision

<!-- What are you building toward? The north star. 1-2 sentences. -->
<!-- Example: "Make independent creators financially sustainable through AI-powered business tools." -->

```

### mission.md

```markdown
# Mission

<!-- What do you do and for whom? The present tense. 1-2 sentences. -->
<!-- Example: "We build AI tools that help solo creators manage finances, find clients, and grow revenue — so they can focus on creating." -->

```

### personas.md

```markdown
# Target Personas

<!-- 2-3 personas. For each: who they are, their main pain, what they gain from your product. -->

## Persona 1: [Name/Role]

- **Who:** [Brief description — role, context, experience level]
- **Main pain:** [The #1 problem they face that you solve]
- **Current workaround:** [How they cope today without your product]
- **What they gain:** [The outcome they get from using your product]

## Persona 2: [Name/Role]

- **Who:**
- **Main pain:**
- **Current workaround:**
- **What they gain:**

## Persona 3: [Name/Role] (optional)

- **Who:**
- **Main pain:**
- **Current workaround:**
- **What they gain:**

```

### priorities.md

```markdown
# Strategic Priorities

<!-- Ranked list of what matters NOW. Review monthly. -->
<!-- Be specific: not "grow" but "reach 100 paying users by Q2." -->

1. **[Priority]** — [Why this matters now]
2. **[Priority]** — [Why this matters now]
3. **[Priority]** — [Why this matters now]

Last reviewed: [date]
```

### red-lines.md

```markdown
# Red Lines

<!-- What you will NOT do. Constraints, anti-goals, boundaries. -->
<!-- These protect focus. Every "no" makes the "yes" decisions clearer. -->

- **Will NOT:** [constraint] — [why]
- **Will NOT:** [constraint] — [why]
- **Will NOT:** [constraint] — [why]

```

### strategy.md (optional core)

```markdown
# Strategy

<!-- Your current thesis for how you'll win. Longer-form, updated as you learn. -->
<!-- This is optional for initial setup — fill it in as your strategy crystallizes. -->

## Thesis

[Your current bet: what approach you're taking and why you believe it will work.]

## Key Assumptions

- [Assumption 1 — what must be true]
- [Assumption 2 — what must be true]

## How We'll Know It's Working

- [Leading indicator 1]
- [Leading indicator 2]

Last updated: [date]
```

---

## Brand Manual (Optional — enhances content, design, and marketing skills)

Brand manual files live in `.acit/company-brain/brand/`. Each is optional. Skills that need brand context (mk-content, ds-system, ux-design, pb-post, mk-email, etc.) will use these when present — without them, brand-dependent skills ask the AC for brand context every time, or use generic defaults.

**Depth is user-controlled.** Each section can be quick (3-5 key points) or detailed (full guidelines with examples). The system asks the AC how deep to go during `/acit:context`.

### voice-tone.md

```markdown
# Voice & Tone

<!-- How your brand sounds across all communication. -->

## Personality
<!-- 3-5 adjectives: e.g., professional, approachable, witty, direct, empathetic -->

## Tone Attributes
<!-- For each: what it means in practice -->
<!-- Example: "Approachable — we use simple language, avoid jargon, and speak directly to the reader." -->

## Words We Use / Avoid
<!-- Optional: specific vocabulary preferences -->
<!-- Use: "simple", "clear", "help" / Avoid: "leverage", "synergy", "disrupt" -->

## Channel Variations (optional — for detailed version)
<!-- How tone shifts by channel: website copy vs. social vs. email vs. docs -->

Last updated: [date]
```

### visual-identity.md

```markdown
# Visual Identity

<!-- How your brand looks. Reference existing brand assets if they exist. -->

## Colors
<!-- Primary, secondary, accent colors with hex codes if known -->

## Typography
<!-- Font families, heading/body hierarchy -->

## Logo Usage (optional)
<!-- Logo variants, spacing rules, minimum size -->

## Imagery Style (optional)
<!-- Photography vs. illustration, mood, composition preferences -->

## Spacing & Layout Principles (optional)
<!-- Whitespace philosophy, grid preferences, density -->

Last updated: [date]
```

### value-proposition.md

```markdown
# Value Proposition

<!-- Why customers choose you over alternatives. -->

## Core Value Prop
<!-- 1-3 sentences: what you offer, to whom, and why it matters -->

## Supporting Points
<!-- 3-5 specific benefits that back up the core prop -->

## Proof Points (optional)
<!-- Evidence: metrics, testimonials, case studies, awards -->

Last updated: [date]
```

### tagline.md

```markdown
# Tagline

<!-- Your elevator pitch — the shortest version of what you do and why it matters. -->

## Primary Tagline
<!-- One line, memorable, captures the essence -->

## Per-Persona Taglines (optional — for detailed version)
<!-- Variations that resonate with specific audiences -->

Last updated: [date]
```

### competitive-positioning.md

```markdown
# Competitive Positioning

<!-- How you differentiate from alternatives. -->

## Positioning Statement
<!-- For [target audience], [product] is the [category] that [key benefit] unlike [alternatives] because [differentiator]. -->

## Key Differentiators
<!-- 3-5 ways you are meaningfully different -->

## Competitive Landscape (optional)
<!-- Known competitors and how you relate to them -->

Last updated: [date]
```

### communication-guidelines.md

```markdown
# Communication Guidelines

<!-- Do's and don'ts for all external messaging. -->

## Do's
<!-- Messaging patterns to follow -->

## Don'ts
<!-- Messaging patterns to avoid -->

## Channel-Specific Rules (optional)
<!-- Per-channel guidance: website, email, social, docs, support -->

Last updated: [date]
```

### product-principles.md

```markdown
# Product Principles

<!-- Design and product principles that guide all decisions. 3-7 principles. -->
<!-- These are the tie-breakers when two valid approaches conflict. -->

1. **[Principle]** — [What it means in practice]
2. **[Principle]** — [What it means in practice]
3. **[Principle]** — [What it means in practice]

<!-- Example: -->
<!-- 1. **Simple over powerful** — When in doubt, ship the simpler version. Complexity is earned by user demand. -->
<!-- 2. **Privacy by default** — Never collect data we don't need. Opt-in, not opt-out. -->

Last updated: [date]
```

---

## Completeness Levels

| Level | Files Present | Effect |
|-------|--------------|--------|
| **Empty** | None | **BLOCKS workflow.** Must run `/acit:context` before `/acit:run` can proceed. |
| **Minimal** | `vision.md` + `mission.md` + `priorities.md` | Basic alignment checks. Brand-dependent skills get no brand context. **Below the required threshold — `/acit:run` will require filling remaining core files.** |
| **Good** | All 5 required core files (`vision`, `mission`, `personas`, `priorities`, `red-lines`) | Full strategic validation. Brand skills use defaults or ask AC for brand context per-run. **This is the minimum required level.** |
| **Complete** | Core + `strategy.md` + any brand manual files | Full validation + brand-aware content, design, and marketing. Skills use brand context automatically. |
| **Comprehensive** | Core + `strategy.md` + all brand manual files | Maximum context. Every skill has full brand and strategic awareness. |

**Required minimum for `/acit:run`:** Good (all 5 core files present and non-empty).

---

## Which Skills Use Which Sections

Every skill loads `vision.md` and `mission.md` as baseline context. Additional sections are loaded based on the skill domain:

| Skill Domain | Additional Brain Sections |
|-------------|--------------------------|
| `de-*` (development) | priorities, red-lines, product-principles |
| `mk-*`, `pb-*` (marketing, publishing) | voice-tone, value-proposition, tagline, personas, competitive-positioning, communication-guidelines |
| `ux-*`, `ds-*` (design) | visual-identity, personas, product-principles |
| `bp-*`, `fn-*` (business, finance) | priorities, strategy, competitive-positioning |
| `seo-*` (SEO) | value-proposition, personas, competitive-positioning |
| `pm-*` (product management) | personas, priorities, product-principles |
| `qa-*` (quality assurance) | product-principles, personas |
| `sl-*` (sales) | value-proposition, competitive-positioning, personas, communication-guidelines |

If a brand manual section is referenced but doesn't exist, the skill notes the gap and either asks the AC for that context inline or proceeds with a documented assumption.

---

## Living Document Protocol

The Company Brain is not a one-time setup — it evolves as the AC learns. Skills that produce strategic insights must trigger brain update proposals.

For the full protocol on when and how to propose updates during workflow runs, see [brain-update-protocol.md](brain-update-protocol.md).

**Key rules:**
- NEVER write to Company Brain files without AC approval
- Proposals show current vs. proposed content
- The AC can approve, revise, or dismiss any proposal
- Product Context (outcome-level) overrides Company Brain (company-level) — see [product-context-schema.md](product-context-schema.md)

---

## Maintenance

- **Review `priorities.md` monthly** — priorities shift; stale priorities mislead the AI
- **Update `personas.md` after user research** — real research replaces assumptions
- **Update `red-lines.md` when you learn what doesn't work** — retrospectives feed this
- **Update `strategy.md` after pivots** — your thesis evolves with evidence
- **Update brand manual after design/marketing skills** — `ds-system` may refine visual identity, `mk-strategy` may refine positioning
- **Use `/acit:context`** to review and update interactively
- **Watch for brain-update proposals** — the workflow will propose updates when skills surface relevant insights
