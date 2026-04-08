# Frontend Standards

Comprehensive reference for frontend implementation: React/Next.js best practices, composition patterns, web interface guidelines, and performance optimization. Used by frontend-developer and web-design-reviewer agents.

---

## React Composition Patterns

### Avoid Boolean Props — Use Composition

Bad: `<Card highlighted bordered compact />` — boolean props proliferate and create combinatorial complexity.

Good: Use compound components, explicit variants, or children-based composition.

```tsx
// Bad: boolean props
<Dialog fullScreen animated withOverlay />

// Good: composition
<Dialog>
  <Dialog.Overlay />
  <Dialog.Content className="animate-in">
    ...
  </Dialog.Content>
</Dialog>
```

### Compound Components with Shared Context

Structure complex components with a shared context provider:

```tsx
// Provider is the only place that knows how state is managed
const TabsContext = createContext<TabsState | null>(null)

function Tabs({ children, defaultValue }) {
  const [active, setActive] = useState(defaultValue)
  return (
    <TabsContext.Provider value={{ active, setActive }}>
      {children}
    </TabsContext.Provider>
  )
}
```

### State Lifting

Move state into provider components for sibling access. Define a generic interface with state, actions, and meta for dependency injection.

### Explicit Variants Over Boolean Modes

```tsx
// Bad
<Button primary />
<Button secondary />

// Good
<PrimaryButton />
<SecondaryButton />
// or
<Button variant="primary" />
```

### Children Over Render Props

Use children for composition instead of `renderX` props.

### React 19+ APIs

- Don't use `forwardRef` — pass ref as a regular prop
- Use `use()` instead of `useContext()`

---

## React / Next.js Performance Rules

### Priority 1: Eliminate Waterfalls (CRITICAL)

- **Move `await` into branches** where actually used (`async-defer-await`)
- **`Promise.all()`** for independent operations (`async-parallel`)
- **Start promises early, await late** in API routes (`async-api-routes`)
- **Suspense boundaries** to stream content (`async-suspense-boundaries`)

### Priority 2: Bundle Size (CRITICAL)

- **Import directly** — avoid barrel files (`import { X } from '@/lib/utils'` → `import { X } from '@/lib/utils/x'`)
- **`next/dynamic`** for heavy components (charts, editors, code highlighters)
- **Defer third-party scripts** — load analytics/logging after hydration
- **Conditional imports** — load modules only when feature is activated
- **Preload on hover/focus** for perceived speed

### Priority 3: Server-Side (HIGH)

- Default to **Server Components** — add `'use client'` only when needed
- Extract interactive UI into **isolated leaf client components**
- **`React.cache()`** for per-request deduplication
- **Minimize data** passed to client components (serialization cost)
- **Restructure components** to parallelize fetches
- **`after()`** for non-blocking operations (logging, analytics)

### Priority 4: Client-Side Data (MEDIUM-HIGH)

- **SWR** for automatic request deduplication
- **Passive event listeners** for scroll handlers
- **Version localStorage** schema and minimize data

### Priority 5: Re-render Optimization (MEDIUM)

- Don't subscribe to state only used in callbacks
- Extract expensive work into memoized components
- Hoist default non-primitive props to module level
- Use primitive dependencies in effects
- Derive state during render, not in effects
- Use functional `setState` for stable callbacks
- Pass function to `useState` for expensive initial values
- Use `startTransition` for non-urgent updates
- Never define components inside other components

### Priority 6: Rendering (MEDIUM)

- Animate div wrappers, not SVG elements
- `content-visibility: auto` for long lists
- Extract static JSX outside components
- Use ternary, not `&&` for conditional rendering (`count && <Items />` renders `0`)
- Prefer `useTransition` loading state over boolean flags

---

## Web Interface Guidelines

### Accessibility

- Icon-only buttons require `aria-label`
- Form controls need `<label>` or `aria-label`
- Interactive elements require keyboard handlers (`onKeyDown`/`onKeyUp`)
- Semantic `<button>` for actions, `<a>`/`<Link>` for navigation — never `<div onClick>`
- Images need `alt` (or `alt=""` if decorative)
- Decorative icons require `aria-hidden="true"`
- Async updates need `aria-live="polite"`
- Prefer semantic HTML over ARIA — use `<nav>`, `<main>`, `<article>`, `<aside>`, `<section>`
- Hierarchical headings with skip links for main content
- Apply `scroll-margin-top` on heading anchors

### Focus States

- Interactive elements require visible focus styling
- Never use `outline-none` without a focus replacement
- Prefer `:focus-visible` over `:focus`
- Group focus with `:focus-within` for compound controls

### Forms

- Inputs need `autocomplete` and meaningful `name`
- Use semantic input types (`email`, `tel`, `url`, `number`)
- Never block paste functionality
- Make labels clickable via `htmlFor`
- Disable spellcheck on emails, codes, usernames
- Keep submit buttons enabled until request starts
- Display errors inline; focus first error on submit
- Placeholders end with `…`
- Warn before navigation with unsaved changes

### Animation

- Honor `prefers-reduced-motion`
- Animate only `transform` and `opacity`
- Avoid `transition: all` — be specific
- Set correct `transform-origin`
- Make animations interruptible

### Images & Media

- Include explicit `width` and `height` attributes
- Use `loading="lazy"` for below-fold images
- Mark critical images with `priority` or `fetchpriority="high"`

### Performance

- Virtualize lists exceeding 50 items
- Avoid layout reads during render
- Batch DOM operations
- Add `<link rel="preconnect">` for external domains
- Preload critical fonts with `font-display: swap`

### Navigation & State

- Reflect state in URL parameters
- Deep-link stateful UI
- Require confirmation for destructive actions

### Touch & Mobile

- Apply `touch-action: manipulation`
- Use `overscroll-behavior: contain` in modals
- Implement `env(safe-area-inset-*)` for notch devices

### Dark Mode

- Set `color-scheme: dark` on `<html>`
- Match `<meta name="theme-color">` to background
- Explicitly style `<select>` in dark mode

### Hydration Safety

- Inputs with `value` require `onChange`
- Guard date/time rendering against mismatches
- Minimize `suppressHydrationWarning` usage

---

## Server Component vs. Client Component Decision

| Need | Component Type |
|------|---------------|
| Data fetching, database access | Server |
| Static rendering, no interactivity | Server |
| `useState`, `useEffect`, `useReducer` | Client |
| Browser APIs (localStorage, geolocation) | Client |
| Event handlers (onClick, onChange) | Client |
| Context providers with state | Client |

**Default:** Server Component. Only add `'use client'` when the component genuinely needs client-side features. Extract the interactive part into a small leaf component rather than making the whole page a client component.

---

## Anti-Patterns to Flag During Review

| Pattern | Problem | Fix |
|---------|---------|-----|
| Zoom-disabling meta tags | Accessibility violation | Remove |
| `onPaste` with `preventDefault` | Breaks password managers | Remove |
| `transition: all` | Animates layout properties, causes jank | Specify properties |
| `outline-none` without replacement | Invisible focus for keyboard users | Add `focus-visible` ring |
| `onClick` on non-semantic elements | No keyboard support, no screen reader | Use `<button>` or `<a>` |
| Images without dimensions | Layout shift (CLS) | Add `width`/`height` |
| Large unvirtualized lists | Performance degradation | Virtualize at 50+ items |
| Barrel file imports | Bundle bloat | Import directly |
| Components inside components | Re-mount on every render | Extract to module level |
| `useEffect` for derived state | Unnecessary render cycle | Derive during render |
