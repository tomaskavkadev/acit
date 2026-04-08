# Error Recovery — run

| Situation | Detection | Response | Escalation |
|-----------|-----------|----------|------------|
| Skill fails to complete | Skill returns error or no output after timeout | Note failure in state, ask AC: "Retry, skip, or investigate?" | Max 3 retries, then halt and present failure context |
| Skill produces rejected output | AC rejects at internal acceptance gate | Skill's own revision loop (up to 3 cycles) | After 3 rejections, ask AC: "Skip, different approach, or halt?" |
| Context window limit hit mid-skill | Session truncation or model signals limit | State file preserves progress; on resume, reconstruct from state | Re-invoke interrupted skill with resume mechanism |
| Gate deadlock — AC unresponsive | No AC response after presenting gate | Re-present gate summary with explicit decision options | After 2 re-presentations, mark project as paused |
| State file corrupted or missing | State file unreadable on resume | Reconstruct from outcome workspace files (metadata.json, artifacts) | If reconstruction fails, ask AC to confirm current position |
| Conflicting skill outputs | Two skills produce contradictory artifacts | Present both outputs to AC with the conflict highlighted | AC decides which output to keep; log decision |
| Scope reduced on retry | Retry deliverables are narrower than original scope | Confirm with AC: "Original scope was [X]. Retry covered [Y]. Approve reduced scope or retry full?" | Log scope change as decision; if AC rejects, retry with original scope (max 3 total) |
