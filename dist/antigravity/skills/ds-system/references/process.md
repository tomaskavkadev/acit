# Process

### Process

1. **Generate token files** in each format approved in Phase 2:
   - CSS custom properties (`:root` declarations)
   - SCSS variables and maps
   - Tailwind CSS `theme.extend` configuration
   - JSON tokens (W3C Design Tokens Community Group format)

2. **Organize output** by category:
   - `tokens/colors.{css,scss,json}`
   - `tokens/typography.{css,scss,json}`
   - `tokens/spacing.{css,scss,json}`
   - `tokens/shadows.{css,scss,json}`
   - `tokens/breakpoints.{css,scss,json}`
   - `tailwind.config.tokens.js` (if Tailwind format selected)

3. **Include dark mode** — media query or class-based toggle, as appropriate for the tech stack.

Read [references/responsive-design.md](responsive-design.md) for breakpoint system and responsive token patterns.

