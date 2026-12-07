# 4. Brain Always Up-to-Date

### 4. Brain Always Up-to-Date

`.acit/` files are the project's brain. They must reflect current reality at all times:

- **After every task completion** — update `tasks.md` status
- **After every skill completion** — update `orchestrator-state.md`
- **After every AC decision** — log in decisions log
- **After every meaningful code change** — verify `.acit` files still reflect reality
- **After every session** — ensure state is persisted for resume

Never leave `.acit/` files stale. If you notice a discrepancy between project reality and `.acit/` files, fix it immediately. Never batch or defer state updates.

### Company Brain Updates During Workflow

The Company Brain (`.acit/company-brain/`) is a living document that evolves as the AC learns. Skills that produce strategic insights must trigger brain update proposals. See [../../shared-references/brain-update-protocol.md](../../shared-references/brain-update-protocol.md) for the full protocol.

**Key triggers by skill:**

| Completed Skill | May Update |
|----------------|-----------|
| `ur-research` | `personas.md` — new persona insights from real user research |
| `bp-validate` | `brand/competitive-positioning.md`, `strategy.md` — competitive landscape changes |
| `mk-strategy` | `brand/value-proposition.md`, `brand/communication-guidelines.md` — positioning refinements |
| `ds-system` | `brand/visual-identity.md` — design system formalizes visual identity |
| `mk-content` | `brand/voice-tone.md`, `brand/communication-guidelines.md` — content creation crystallizes voice |
| `retro` | `priorities.md`, `red-lines.md`, `strategy.md` — retrospective learnings |
| `bp-pivot` | `priorities.md`, `strategy.md`, `red-lines.md` — pivot decisions change direction |
| `pm-discovery` | `personas.md`, `priorities.md` — problem framing reveals shifts |
| `cs-feedback` | `personas.md`, `brand/value-proposition.md` — customer feedback validates or challenges |

**Rules:**
- Write to Company Brain only with AC approval, because the AC controls their strategic context
- Propose at skill completion boundaries, not mid-skill
- Show current vs. proposed content
- AC can approve, revise, or dismiss
- If the update is outcome-specific (not company-wide), use Product Context instead — see [../../shared-references/product-context-schema.md](../../shared-references/product-context-schema.md)
