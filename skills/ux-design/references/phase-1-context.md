# Phase 1: Load Context — ux-design

## Phase 1: Load Context

1. **Locate the feature spec** — check the active session directory:
   - Read `.acit/requirements/_current-requirement` for the active session ID
   - Load `07-requirements.md` for functional requirements and acceptance criteria
   - If invoked after `de-brainstorm`, load `06-brainstorm.md` for the selected concept
   - If no spec is found, ask the AC to describe the feature before proceeding

2. **Load user research** — if `ur-research` output exists in the session:
   - Load personas, user journey maps, and pain points
   - These inform flow prioritization and heuristic evaluation

3. **Gather platform constraints** — scan for:
   - Existing design system or component library references
   - Target platforms (web, mobile, desktop)
   - Browser/device support requirements from NFRs
   - Existing navigation patterns in the codebase

4. **Design Inspiration (required)**

   **Understand the AC's visual and UX preferences before moving on to design criteria**, because they set the direction every later design decision follows.

   - **Ask for reference URLs** — "Can you share 2-3 websites or apps whose UX patterns you admire for this type of feature? (layout, navigation, flow style)"
   - **Ask for repo references** — "Are there existing pages, components, or layouts in this repo that should inform this design?"
   - **Check the codebase** — scan for existing UI components, page layouts, navigation patterns, and design system tokens. Present findings to the AC.
   - **If a design system exists** (from `ds-system`) — load it and use its tokens/components as the design vocabulary
   - **If no design system and no inspiration are provided** — present 2-3 reference approaches (e.g., "sidebar navigation like Stripe Docs", "top-nav with content focus like Tailwind Docs", "card-based like Notion") and ask the AC to choose before proceeding

   **Ground the design in references.** Uninspired UX design leads to generic, forgettable experiences that fail to serve the outcome's primary metric.

</design_phase>

---

<design_phase name="design_criteria">

