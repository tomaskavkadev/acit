# Writing Guidelines for DESIGN.md

Rules that ensure DESIGN.md is maximally useful for AI coding agents.

## Core Principle

Every value in DESIGN.md exists so an agent can implement it without guessing. If an agent has to interpret a description, the description failed.

## Rules

### 1. Precise, Not Poetic

Every visual property needs a concrete, implementable value.

| Bad | Good |
|-----|------|
| "Gently rounded" | "8px border-radius" |
| "Generous padding" | "24px padding" |
| "Subtle shadow" | "0 1px 3px rgba(0,0,0,0.1)" |
| "A warm accent color" | "Terracotta Accent #E07A5F" |

### 2. Semantic Names + Hex Codes

Colors always need both. The name communicates intent; the hex enables implementation.

- "Electric Indigo #6366F1" — the agent knows it's the primary interactive color AND the exact value
- "Primary #6366F1" — acceptable but less descriptive
- "#6366F1" alone — an agent can use it but won't understand its role
- "A vibrant indigo" alone — useless without a hex code

### 3. Describe Roles, Not Just Values

Every color, font, and spacing value should explain *what it's used for*:

- `| Midnight Canvas | #0F1117 | App-level background, deepest surface |` — an agent knows where to apply it
- `| #0F1117 | background |` — vague, could be any background

### 4. Cover All Interactive States

For every interactive component, document:

| State | What to describe |
|-------|-----------------|
| Default | Resting appearance |
| Hover | Mouse-over change (desktop) |
| Active/Pressed | While being clicked/tapped |
| Focus | Keyboard focus ring/indicator |
| Disabled | Cannot interact — opacity, cursor, color changes |

Optional states when relevant: loading, error, empty, selected.

### 5. Explain the Why (Sparingly)

Add reasoning only where it clarifies intent for edge cases:

- "Buttons use weight 600 because the design prioritizes clarity of interactive elements over subtlety." — helps an agent decide on unforeseen button-like elements
- "We use Inter for body text." — no "why" needed, it's a straightforward fact

### 6. Falsifiable Guardrails

Every Do/Don't must be checkable:

| Falsifiable | Not Falsifiable |
|-------------|-----------------|
| "Don't use corners > 8px" | "Keep it clean" |
| "Don't use pure #000000" | "Avoid dark colors" |
| "Use only the spacing scale values" | "Be consistent with spacing" |
| "Max 1 accent color per section" | "Don't overuse accents" |

### 7. Agent Prompts Reference Exact Values

Prompts in section 9 should be copy-pasteable instructions with concrete values from the document:

**Good:** "Design a card: #1A1D27 background, 1px solid #2D3348 border, 8px radius, 20px padding."

**Bad:** "Design a card using the dark surface color with a subtle border and standard padding."

### 8. Natural Language Over CSS Shorthand

Convert implementation syntax into human-readable descriptions:

| CSS Shorthand | Natural Language |
|---------------|-----------------|
| `rounded-xl` | "Generously rounded corners (12px radius)" |
| `shadow-lg` | "Heavy shadow: 0 8px 32px rgba(0,0,0,0.6)" |
| `tracking-tight` | "Tight letter spacing (-0.02em)" |

## Handling Missing Information

| Gap | Approach |
|-----|----------|
| Colors not extractable | Ask the AC, or mark as "inferred — verify" |
| Typography unclear | Suggest defaults based on atmosphere, mark as "recommended, not extracted" |
| Responsive behavior unknown | Use standard breakpoints (640/768/1024/1280), note as "suggested defaults" |
| Component details absent | Describe inferred styling, mark as "inferred — verify with implementation" |
| States not visible in source | Propose states based on component type, mark each as "proposed" |
