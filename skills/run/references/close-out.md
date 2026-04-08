# Outcome Close-Out — run (Step 5.9)

When the AC signals that the outcome is complete (e.g., "we're done", "close this", "move on"):

## Steps

1. **Trigger retrospective** — If `retro` hasn't been run yet, suggest it: "Before closing, a retrospective captures lessons for future projects. Run `/acit:retro` now? (Recommended)" If already done, skip.
2. **Update metadata** — Set `metadata.json` status to `"completed"`, add completion date.
3. **Archive orchestrator state** — Mark `orchestrator-state.md` status as `completed`, update `Last updated`.
4. **Present close-out summary:**

```
Outcome closed: <outcome name>

Status: completed
Started: <start date>
Completed: <today>
Duration: <N> days

Key results:
- <metric 1>: <result>
- <metric 2>: <result>

Knowledge extracted:
- <N> playbooks written to .acit/knowledge/playbooks/
- <N> anti-patterns written to .acit/knowledge/patterns/

What's next? Start a new outcome with /acit:run <idea>.
```

5. **Prompt "What's next?"** — The AC consciously moves on to the next opportunity.
