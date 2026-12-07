# Step 0: Workspace Initialization — run

Runs before anything else when `/acit:run <idea>` starts a new project.

### Protocol

1. **Generate slug** — `YYYYMMDD-<kebab-case-idea>` (today's date, max 40 chars for slug)
2. **Create workspace directory** — `.acit/outcomes/<YYYYMMDD-slug>/`
3. **Create minimum files:**

| File | Content | Purpose |
|------|---------|---------|
| `metadata.json` | Outcome ID, status `"initializing"`, created date, owner `"AC"` | Machine-readable tracking |
| `outcome.md` | Placeholder with idea description | Will be populated by `outcome` |
| `orchestrator-state.md` | Initialized template from orchestration guide | Stage tracking and decisions |
| `tasks.md` | Empty task tracker with headers | Atomic task tracking |

4. **Company Brain check (required — step P.3)** — Check if `.acit/company-brain/` exists and has at least **Good** completeness (all 5 core files: vision, mission, personas, priorities, red-lines):
   - **If Good or above:** Proceed. Load Company Brain context for the outcome.
   - **If below Good (missing core files):** This is a hard gate — workflow cannot proceed.
     Present: "Company Brain is incomplete ([N]/5 core files). Missing: [list]. This is required — every skill needs strategic context to operate correctly. Setting up now..."
     Invoke `/acit:context` to fill the gaps. Return here after context completes.
   - **If empty or missing:** Present: "Company Brain does not exist. This is required before any workflow can proceed. Setting up now..."
     Invoke `/acit:context`. Return here after context completes.
   - **No skip option.** If the AC attempts to skip, explain: "Company Brain is required, not optional. Without it, skills operate without strategic grounding — they cannot check alignment, validate against personas, respect red-lines, or use your brand context. This takes 15-20 minutes and prevents hours of misaligned work."
   - **After Company Brain reaches Good:** Also surface brand manual availability: "Core context is set. Brand Manual sections (voice, visual identity, etc.) are optional but enhance content, design, and marketing skills. Set up now with /acit:context, or add later."

5. **Confirm with AC** — "Workspace initialized at `.acit/outcomes/<slug>/`. Ready to proceed?"
