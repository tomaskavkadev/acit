# Context Loading Protocol

## Knowledge Compound Loop

Before each stage begins, consult `.acit/knowledge/playbooks/` AND `.acit/knowledge/patterns/`
for relevant entries from prior projects. If a playbook or anti-pattern applies to the current
stage, summarize it for the AC and incorporate its lessons.

**Agent-level knowledge flow:** When any skill invokes agents (parallel task executors, reviewers,
researchers), include relevant knowledge in each agent's context document via the
Relevant Knowledge field (see context-protocol.md). Stage-level consultation alone is insufficient —
agents doing the actual work must receive applicable knowledge directly.

## Context Resolution Order

Before invoking any skill, the orchestrator loads relevant Company Brain and Product Context sections. This ensures every skill operates with strategic grounding — not in a vacuum.

1. Check `.acit/outcomes/<slug>/product-context/<section>.md` (outcome-specific override)
2. Fall back to `.acit/company-brain/<section>.md` or `.acit/company-brain/brand/<section>.md` (company-wide)
3. If neither exists, note the gap. The skill may ask the AC inline or proceed with a documented assumption.

## Domain-to-Section Mapping

Every skill receives `vision.md` and `mission.md` as baseline. Additional sections loaded by domain:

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

## How to Pass Context

Pass relevant sections as a context summary (key points per section), not full file reads. Include in the skill's invocation context or agent context document per [../../shared-references/context-protocol.md](../../shared-references/context-protocol.md).

## Brain Update Triggers

After every skill completion, check: "Did this skill surface information that should update the Company Brain or Product Context?"

For the full protocol — when to trigger, proposal format, approval flow, and rules — see [../../shared-references/brain-update-protocol.md](../../shared-references/brain-update-protocol.md).

**Key triggers:**
- `ur-research` may update `personas.md`
- `bp-validate` may update `brand/competitive-positioning.md`
- `mk-strategy` may update `brand/value-proposition.md`, `brand/communication-guidelines.md`
- `ds-system` may update `brand/visual-identity.md`
- `retro` may update `priorities.md`, `red-lines.md`, `strategy.md`
- Any pivot decision may update `priorities.md`, `strategy.md`

**Rules:** Propose each update and wait for AC approval rather than updating automatically, because the AC controls their strategic context. See core rule #10 in [rationalization-resistance.md](rationalization-resistance.md).

## Context-Aware Step Presentation

When presenting steps for AC approval, use context-aware prompts that explain why the step matters for this specific request and what the domain-specific risk of skipping is.

**Format:**

```
Next: [Step ID] [Skill Name]
Why relevant: [why this matters for THIS archetype/request — 1 sentence]
Skip risk: [domain-specific consequence — what goes wrong if skipped]
Risk level: LOW / MEDIUM / HIGH
Proceed or skip?
```

For the full domain-specific skip consequence table, see [../../shared-references/intake-contract.md](../../shared-references/intake-contract.md).
