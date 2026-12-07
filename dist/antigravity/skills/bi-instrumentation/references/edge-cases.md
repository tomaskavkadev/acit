# Edge Cases — bi-instrumentation

## Edge Cases

| Scenario | Handling |
|----------|----------|
| Feature has no user-facing UI (backend service, API, cron job) | Use server-side events exclusively; define events based on system actions rather than user interactions; document that no client-side tracking is needed |
| Feature modifies an existing flow that already has instrumentation | Catalog existing events first; propose minimal additions/modifications; avoid breaking existing dashboard dependencies; use event versioning for schema changes |
| Multi-tenant application where events must be scoped to organization | Include `organization_id` as a standard property on all events; document tenant isolation requirements; ensure no cross-tenant data leakage in event properties |
| Real-time feature (chat, collaborative editing) with high event volume | Propose sampling strategy (e.g., track every Nth message, or track session-level aggregates instead of individual actions); document volume estimates and cost implications |
| Feature serves both authenticated and anonymous users | Define identity resolution strategy: use `anonymous_id` for pre-auth, `user_id` for post-auth; specify merge behavior when anonymous user authenticates |
| Regulatory requirements (HIPAA, SOC 2) restrict data collection | Document regulatory constraints upfront; propose on-premises analytics or self-hosted solutions (PostHog); exclude sensitive data categories from event properties |
