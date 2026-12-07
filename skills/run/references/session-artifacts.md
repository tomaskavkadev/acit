# Session Artifacts — run

| Artifact | Location | Created By | Consumed By |
|----------|----------|------------|-------------|
| `orchestrator-state.md` | `.acit/outcomes/<slug>/` | run (this skill) | run (resume), status, checkpoint |
| `metadata.json` | `.acit/outcomes/<slug>/` | outcome | run, status, checkpoint, retro |
| `outcome.md` | `.acit/outcomes/<slug>/` | outcome | All downstream skills |
| `tasks.md` | `.acit/outcomes/<slug>/` | run (this skill) | run (resume), status, checkpoint, all skills |
| `pipeline.md` | `.acit/outcomes/<slug>/` | pipeline | run (stage sequencing) |
| Decisions log | Inside `orchestrator-state.md` | run | checkpoint, retro |
| Features list | Inside `orchestrator-state.md` | run | checkpoint |
