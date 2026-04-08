# Post-Build Steps — run (Stage 3)

### After All Features

| Step | Skill | Mode | What happens |
|------|-------|------|-------------|
| 3.13 | `ops-deploy` | Invoke | Deploy to staging |
| 3.14 | — | Experience Review (REQUIRED) | **Full-site visual verification on staging.** Navigate EVERY page using `agent-browser`. Screenshot desktop (1440px) and mobile (375px) for EACH page. Compare against: (a) approved UX wireframes/designs, (b) the existing production site (for redesigns), (c) design system tokens. Verify: fonts load correctly, colors match tokens, images/logos render, layouts work on mobile, navigation reaches every page in 2 clicks. BLOCKING gate — critical/high visual defects loop back to the relevant build step. Do not present 3.15 until all critical/high defects are resolved. See [references/experience-review.md](experience-review.md). |
| 3.15 | — | AC Decision | "Staging looks good? Deploy to production?" |
| 3.16 | `ops-deploy` | Invoke | Deploy to production |
| 3.17 | — | Completion Checklist | Run the project-type checklist from [references/completion-checklists.md](completion-checklists.md) against the running production site. Mark every item PASS/FAIL/N/A with evidence. |
| 3.17a | `de-verify` | **Completion Gate (MANDATORY)** | Run `/acit:de-verify` — re-reads the full plan from disk, checks every task against actual deliverables, runs browser verification on every page (desktop 1440px + mobile 375px). If FAIL: fix gaps and re-run. Step 3.18 CANNOT be presented until de-verify returns PASS. |
| 3.18 | **GATE** | AC Approval | Present de-verify verdict + checklist results + experience review. "All features shipped and verified. Proceed to Go-to-Market?" |
**Gate: Launch Ready** — Present de-verify PASS + completion checklist results + experience review. AC decides: Proceed to Go-to-Market, or Revise. de-verify PASS is a prerequisite — gate cannot be presented without it.
For criteria details: [references/stage-gates.md](stage-gates.md)
For the experience review protocol (step 3.14), see [references/experience-review.md](experience-review.md).

The features list is dynamic. The AC can add features at any point during Stage 3.

---

