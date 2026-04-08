# Section Prompts

Conversational prompts for each Company Brain section. Used during Phase 2 (Create or Update) to guide the AC through populating each file.

For each core section:

1. **Explain what it is** -- one sentence
2. **Give an example** -- a concrete, realistic example (not the template placeholders)
3. **Ask the question** -- open-ended, let the AC answer in their own words
4. **Draft the content** -- write it in the file's format based on their answer
5. **Confirm** -- "Here's what I wrote. Approve, revise, or skip?"
6. **Save** -- Write to `.acit/company-brain/<file>.md`

For each brand manual section, add an extra step between 2 and 3:

2b. **Ask depth** -- "Quick version (3-5 key points) or detailed (full guidelines with examples)?"

Brand manual files save to `.acit/company-brain/brand/<file>.md`.

---

## Vision

```
Vision is your north star -- what you're building toward, in 1-2 sentences.

Example: "Make independent creators financially sustainable through AI-powered business tools."

What are you building toward?
```

## Mission

```
Mission is what you do and for whom, right now, in 1-2 sentences.

Example: "We build AI tools that help solo creators manage finances, find clients, and grow revenue."

What do you do and for whom?
```

## Personas

```
Personas are your target users. I need 2-3, with their main pain and what they gain.

Example:
  "Freelance designer -- struggles to find consistent clients. Gains a steady pipeline through our matching tool."

Who are your primary users, and what's their biggest pain?
```

For personas, ask follow-up questions:
- "How do they cope today without your product?"
- "What would change for them if your product works perfectly?"

## Priorities

```
Priorities are what matters NOW -- ranked. Be specific.

Example:
  1. "Reach 100 paying users by Q2" -- validates product-market fit
  2. "Ship mobile app" -- 60% of target users are mobile-first

What are your top 3 priorities right now?
```

## Red Lines

```
Red lines are what you will NOT do. They protect focus.

Example:
  - "Will NOT build for enterprise" -- complexity kills solo velocity
  - "Will NOT add social features" -- distraction from core value

What won't you do, and why?
```

## Strategy (optional core)

```
Strategy is your current thesis -- your bet on how you'll win. This is optional for now.

Example: "We bet that AI-generated business plans are good enough to replace $5k consultants for solopreneurs. If NPS stays above 40 after 100 users, the thesis holds."

Do you have a thesis you'd like to capture? (Say "skip" to add this later.)
```

---

# Brand Manual Sections (all optional)

These sections enhance content, design, and marketing skills. Each offers a quick or detailed version.

## Voice & Tone

```
Voice & Tone defines how your brand sounds across all communication.
Used by: mk-content, mk-email, pb-post, sl-outreach, cs-onboard.

Quick version (3-5 key points) or detailed (full guidelines with examples)?

Quick example: "Professional but approachable. We use simple language, avoid jargon, and speak directly to the reader. Never condescending."

Detailed example: includes tone dimensions (formal ↔ casual, serious ↔ playful), per-channel variations (website vs. email vs. social), word lists (use/avoid), and example rewrites.

How would you describe your brand's voice?
```

For detailed version, ask follow-ups:
- "Any words or phrases you always use or always avoid?"
- "Does the tone change by channel? (e.g., more casual on social, more formal in docs)"
- "Can you point to a brand whose voice is close to what you want?"

## Visual Identity

```
Visual Identity defines how your brand looks.
Used by: ds-system, ux-design.

Quick version (3-5 key points) or detailed (full guidelines)?

Quick example: "Dark theme, clean lines, monospace accents. Primary: #1a1a2e, Accent: #e94560. Font: Inter."

Detailed example: includes full color palette with use cases, typography hierarchy, logo usage rules, imagery style, and spacing principles.

Do you have existing brand assets (colors, fonts, logo)? Or should we define from scratch?
```

For detailed version, ask follow-ups:
- "What's your full color palette? (Primary, secondary, accent, backgrounds)"
- "What fonts for headings vs. body text?"
- "Photography or illustration? What mood?"
- "Reference sites or apps whose visual style you like?"

## Value Proposition

```
Value Proposition is why customers choose you over alternatives.
Used by: mk-strategy, sl-funnel, seo-strategy.

Example: "We help freelance designers land 3x more clients by matching them with businesses that need design work on-demand -- no cold pitching, no bidding wars."

In 1-3 sentences: what do you offer, to whom, and why does it matter?
```

For deeper version, ask follow-ups:
- "What are 3-5 specific benefits that back this up?"
- "Any proof points? (metrics, testimonials, case studies)"

## Tagline

```
Tagline is your elevator pitch -- the shortest version of what you do.
Used by: mk-content, pb-post.

Example: "Design clients, delivered."

What's your one-line pitch?
```

For detailed version, ask:
- "Does the tagline change per audience? (e.g., different for designers vs. businesses)"

## Competitive Positioning

```
Competitive Positioning is how you differentiate from alternatives.
Used by: bp-validate, mk-strategy, seo-strategy.

Example: "Unlike Upwork (race to the bottom on price) and agencies ($$$), we match quality freelancers with pre-qualified clients -- both sides win."

Who are your main competitors or alternatives, and why are you different?
```

For detailed version, ask follow-ups:
- "What are 3-5 specific ways you're different?"
- "What do competitors do better than you? (honest assessment)"
- "Positioning statement: For [audience], [product] is the [category] that [benefit] unlike [alternatives] because [differentiator]."

## Communication Guidelines

```
Communication Guidelines are do's and don'ts for all external messaging.
Used by: mk-content, mk-email, cs-onboard.

Example:
  Do: "Use 'you' more than 'we'. Lead with the benefit, not the feature."
  Don't: "Never promise specific results. Never use ALL CAPS."

What messaging rules should all content follow?
```

For detailed version, ask follow-ups:
- "Any channel-specific rules? (e.g., social vs. email vs. website)"
- "Common mistakes you've seen in past content?"

## Product Principles

```
Product Principles guide design and product decisions -- they're the tie-breakers when two valid approaches conflict. 3-7 principles.
Used by: de-architecture, ux-design, pm-spec.

Example:
  1. "Simple over powerful" -- when in doubt, ship the simpler version.
  2. "Privacy by default" -- never collect data we don't need.
  3. "Speed is a feature" -- every interaction should feel instant.

What principles guide your product decisions?
```

For detailed version, ask follow-ups:
- "For each principle: can you give a concrete example of a decision it would resolve?"
- "Are there any anti-principles? (things you've explicitly rejected)"
