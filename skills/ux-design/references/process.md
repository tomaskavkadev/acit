# Process

### Process

1. **Map states for every interactive element:**

   | Element | Default | Loading | Empty | Error | Success |
   |---------|---------|---------|-------|-------|---------|
   | User list | Show items | Skeleton | "No users yet" | "Failed to load" + retry | — |
   | Search | Placeholder text | Spinner in field | "No results" | "Search failed" | Highlight matches |
   | Form submit | Enabled | Disabled + spinner | — | Inline errors | Success message |

2. **Form behavior** — for every form in the feature:
   - Validation rules (inline vs. on-submit)
   - Required field indicators
   - Error message placement and copy
   - Progressive disclosure (show/hide fields based on input)
   - Auto-save behavior (if applicable)

3. **Responsive behavior** — define layout changes across breakpoints:
   - Desktop (>= 1024px)
   - Tablet (768px - 1023px)
   - Mobile (< 768px)

4. **Edge cases** — document behavior for:
   - Slow connections (loading states, timeouts)
   - Long content (truncation, scrolling, pagination)
   - Concurrent actions (optimistic updates, conflict resolution)
   - Session expiry during active work

</design_phase>

---

<design_phase name="heuristic_review">

