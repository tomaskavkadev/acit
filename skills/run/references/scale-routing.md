# Scale-Based Routing — run (Step 3.0)

### Scale-Based Routing (Step 3.0)

After the scale-analyzer classifies the feature, route based on size:

| Size | Routing |
|------|---------|
| **XS** | Skip steps 3.1-3.7 -> go directly to 3.8 (de-implement) with simplified criteria (1-3 items). Still run 3.9 (de-review) and 3.11 (qa-test). |
| **S** | Skip steps 3.1-3.7 -> go directly to 3.8 (de-implement) with simplified criteria. Still run 3.9 (de-review) and 3.11 (qa-test). |
| **M** | Standard workflow — steps 3.1 through 3.12 as listed, including 3.2a (workflow-architect path mapping). |
| **L** | Standard workflow + mandatory ADR step after 3.2 (pm-spec) + 3.2a (workflow-architect path mapping). Require de-architecture review before 3.8 (de-implement). |
| **XL** | Full pipeline + mandatory architecture review + design doc + ADR + 3.2a (workflow-architect path mapping) + acceptance test generation before 3.8 (de-implement). |

For XS/S tasks, also consider using `/acit:triage` for an even faster path. If the scale-analyzer's confidence is below 70% or the classification is borderline, present both routing options to the AC and let them decide.

**User-facing output** includes websites, landing pages, documentation sites, content portals, dashboards, and any artifact where end users interact with a visual interface. The only skip condition for `ux-design` is when the output is purely backend (API, CLI, data pipeline, library) with no visual interface.

**User-facing content** means any text that end users read: page copy, headings, documentation, CTAs, microcopy, error messages, onboarding text. If the feature has user-facing content, `mk-content` writes the final copy BEFORE `de-implement`. The developer implements from approved copy — never from placeholder text. The only skip condition is when the feature has no textual content (pure visual, pure data, pure API).

**Outcome behavior KPIs** means any KPI from `bp-metrics` that requires tracking user actions (pageviews, engagement, conversions, retention). If such KPIs exist, `bi-instrumentation` is required, not optional.

