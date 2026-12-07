# Edge Cases — context

| Scenario | Handling |
|----------|----------|
| Company Brain already complete | Show current state, offer to review/update specific sections |
| AC runs `/acit:context` mid-project | Update existing files; the change takes effect for future AI validation in the current project |
| Multiple projects share the same Company Brain | Company Brain is project-wide (`.acit/company-brain/`), not outcome-specific. This is by design — all outcomes share the same strategic context. |
| AC provides conflicting persona descriptions | Note the tension, ask which persona is the primary target. Keep both but mark the primary. |
