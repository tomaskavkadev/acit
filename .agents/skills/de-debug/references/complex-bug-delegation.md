# Complex Bug Delegation — de-debug

### Complex Bug Delegation

For complex bugs that exceed de-debug's single-agent approach, delegate to `/acit:de-diagnose` for rigorous multi-agent diagnosis. Delegate when:

- **Multiple subsystems involved** — the bug spans 3+ modules or crosses service boundaries
- **Intermittent failures** — the bug cannot be reliably reproduced (< 50% reproduction rate)
- **3+ refuted hypotheses** — single-agent hypothesis testing has failed to find the root cause
- **Confirmation bias risk** — the same agent collecting evidence and testing hypotheses may be anchored to initial assumptions

The `de-diagnose` skill separates evidence collection (investigator agent), hypothesis testing (hypothesis-verifier agent using ACH), and fix design (solution-designer agent) to prevent confirmation bias and provide more rigorous analysis.

To delegate: present the de-diagnose option to the AC with the evidence collected so far. The AC decides whether to escalate.

For faster diagnosis, check against common patterns in [references/debugging-methodology.md](debugging-methodology.md) (data flow, control flow, concurrency, integration, state management, memory leaks, async/concurrent, network, and browser debugging patterns).

</investigation_phase>

---

