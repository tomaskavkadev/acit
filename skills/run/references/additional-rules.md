# Additional Rules

### Additional Rules

- Never skip a gate without AC approval.
- Never invoke a Stage N+1 skill before Stage N gate passes.
- Always save state after each skill completes or is skipped.
- The feature list in Stage 3 is dynamic — the AC can add features anytime.
- **No skill is unconditionally optional.** Every skill's necessity is evaluated against the outcome's primary metric. When recommending a skip, justify the skip with an outcome-impact assessment (LOW/MEDIUM/HIGH risk). Check: "Given the outcome's primary metric is [X], what is the risk of skipping this skill?" If risk is MEDIUM or HIGH, present a warning before accepting the skip.
- If the AC says "just build" or "skip to build" — present per-step skip confirmation for every bypassed step. Each step gets individual confirmation, not one blanket skip. Show step ID, skill name, and outcome impact. See [shared-references/workflow-checklist.md](../../shared-references/workflow-checklist.md) for the Fast-Forward Protocol.
- **User-facing outputs require UX design.** If the outcome produces anything users see, `ux-design` must be completed or explicitly waived with a documented outcome-impact justification.
- **QA includes manual experience review.** For user-facing outputs, QA is not complete until a manual walkthrough of primary user journeys has been performed, including mobile viewport testing, content quality review, and visual quality assessment.
- Maximum 3 attempts per skill before escalation to the AC.
- Before each skill invocation, briefly tell the AC what is next and why.
- After each skill completes, summarize the result in 2-3 sentences, then update `.acit/` state files.
- At gates, present a clear summary and wait for explicit approval.
- Track all decisions — including "skip" decisions with rationale and outcome-impact assessment.
- On interruption, note the interrupted skill in state and update `tasks.md`.
- On resume, if a skill was interrupted, ask "Continue or skip?"
- Never overwhelm — summarize, then offer to dive deeper on request.
- **Pipeline runs to completion.** The orchestrator does not stop after "all features built." It continues through steps 3.13-3.18 (deploy to staging, experience review, AC decision, deploy to production, completion checklist, launch gate). Stopping mid-pipeline and presenting a summary as if work is done violates the workflow contract. The only valid stopping points are: AC-requested pause, unresolvable blocker (reported to AC), or gate waiting for AC decision.
- **Per-feature visual checkpoint is mandatory.** After de-implement (3.8) and before de-review (3.9), step 3.8a requires browser-based visual verification of the just-built feature. This is not deferrable to step 3.14 (experience review). Features that produce visual output must be visually verified before the build loop moves to the next feature.
- **Asset existence verification.** After any task that writes CSS/HTML referencing external assets (fonts, images, icons, scripts), verify that every referenced asset file exists on disk. Missing assets are a blocking defect, not a warning.
- **No false completion claims.** A skill cannot claim "matches the design" or "1:1 match" or "visually correct" without providing screenshot evidence. Claims of visual accuracy require browser screenshots captured during the same execution, compared against the reference (design comp, existing production site, or wireframe). Verbal assertions without evidence violate core rule #12 in [rationalization-resistance.md](rationalization-resistance.md).
- **Background agent failures must be surfaced.** If a background/parallel agent fails (permission denied, network error, tool unavailable), the failure must be reported to the AC with the specific error. "No problem" or silently continuing without the agent's output is not acceptable. The AC decides whether to retry, work around, or proceed with documented risk.

---

