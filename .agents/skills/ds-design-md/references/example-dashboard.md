# Example DESIGN.md — SaaS Dashboard Style

This is a complete example showing the expected output quality and detail level.

---

# Design System: CloudMetrics Dashboard

## 1. Visual Theme & Atmosphere

A clean, data-dense professional dashboard with a cool-neutral foundation. The design balances information density with visual breathing room — panels are tightly packed but generously padded internally. The aesthetic is "calm control room": muted surfaces, sharp typography, and a single vibrant accent color that draws the eye to interactive elements and key metrics. Dark mode is the primary experience, with surfaces layered in subtle gray shifts rather than pure black.

## 2. Color Palette & Roles

### Primary Palette
| Name | Hex | Role |
|------|-----|------|
| Deep Space | #0F1117 | App-level background, deepest surface |
| Carbon Panel | #1A1D27 | Card and panel backgrounds |
| Slate Surface | #242836 | Elevated surfaces, dropdowns, modals |
| Electric Indigo | #6366F1 | Primary interactive color, CTAs, active states |
| Indigo Hover | #818CF8 | Hover state for primary interactive elements |
| Indigo Muted | rgba(99, 102, 241, 0.15) | Selected row backgrounds, subtle highlights |

### Neutrals & Grays
| Name | Hex | Role |
|------|-----|------|
| Ghost White | #F8FAFC | Primary text on dark surfaces |
| Silver Prose | #94A3B8 | Secondary text, descriptions, labels |
| Zinc Whisper | #64748B | Tertiary text, timestamps, placeholders |
| Border Line | #2D3348 | Dividers, card borders, table rules |
| Faint Rule | #1E2235 | Subtle separators within panels |

### Semantic Colors
| Name | Hex | Role |
|------|-----|------|
| Emerald Pulse | #10B981 | Success states, positive metrics, upward trends |
| Amber Signal | #F59E0B | Warning states, attention-needed metrics |
| Crimson Alert | #EF4444 | Error states, critical alerts, downward trends |
| Sky Info | #38BDF8 | Informational badges, secondary charts |

## 3. Typography Rules

**Font Families:**
- Display & Body: Inter, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif
- Monospace: "JetBrains Mono", "Fira Code", "SF Mono", monospace
- Numeric/Data: "Tabular Nums" feature enabled on Inter for aligned columns

**Type Scale:**

| Element | Font | Size | Weight | Line Height | Letter Spacing | Color |
|---------|------|------|--------|-------------|----------------|-------|
| Page Title | Inter | 24px | 700 | 1.2 | -0.02em | #F8FAFC |
| Section Heading | Inter | 18px | 600 | 1.3 | -0.01em | #F8FAFC |
| Card Title | Inter | 14px | 600 | 1.4 | 0 | #F8FAFC |
| Body | Inter | 14px | 400 | 1.5 | 0 | #94A3B8 |
| Small / Caption | Inter | 12px | 400 | 1.4 | 0.01em | #64748B |
| Metric Value | Inter | 32px | 700 | 1.1 | -0.02em | #F8FAFC |
| Metric Label | Inter | 12px | 500 | 1.4 | 0.05em | #64748B |
| Code / Data | JetBrains Mono | 13px | 400 | 1.5 | 0 | #F8FAFC |
| Button Text | Inter | 14px | 500 | 1 | 0 | #FFFFFF |
| Nav Link | Inter | 14px | 500 | 1.4 | 0 | #94A3B8 |
| Nav Link Active | Inter | 14px | 500 | 1.4 | 0 | #F8FAFC |

## 4. Component Styling

### Buttons

**Primary:**
- Default: background #6366F1, text white, padding 8px 16px, border-radius 6px, font-weight 500, font-size 14px
- Hover: background #818CF8, subtle upward translate (-1px)
- Active: background #4F46E5, translate reset
- Focus: 2px ring #6366F1 with 2px offset on background color
- Disabled: opacity 0.5, cursor not-allowed

**Secondary / Ghost:**
- Default: background transparent, border 1px solid #2D3348, text #94A3B8, same padding/radius
- Hover: background #242836, text #F8FAFC, border-color #64748B
- Active: background #1A1D27
- Disabled: opacity 0.4

**Danger:**
- Default: background #EF4444, text white
- Hover: background #F87171

**Sizes:** sm (6px 12px, 12px font), md (8px 16px, 14px font), lg (12px 24px, 16px font)

### Cards
- Background: #1A1D27
- Border: 1px solid #2D3348
- Border-radius: 8px
- Padding: 20px
- Internal heading: 14px weight 600 with 16px margin-bottom
- No shadow by default; subtle shadow on hover if interactive (0 4px 12px rgba(0,0,0,0.3))

### Form Inputs
- Background: #0F1117
- Border: 1px solid #2D3348
- Border-radius: 6px
- Padding: 8px 12px
- Text: 14px #F8FAFC
- Placeholder: 14px #64748B
- Focus: border-color #6366F1, ring 0 0 0 3px rgba(99,102,241,0.2)
- Error: border-color #EF4444, ring 0 0 0 3px rgba(239,68,68,0.2)

### Navigation (Sidebar)
- Width: 240px collapsed to 64px (icon-only)
- Background: #0F1117
- Border-right: 1px solid #1E2235
- Links: 14px weight 500, color #94A3B8, padding 8px 12px, border-radius 6px
- Active link: background rgba(99,102,241,0.15), color #F8FAFC, left border 2px #6366F1
- Hover: background #1A1D27, color #F8FAFC
- Section labels: 11px weight 600, uppercase, letter-spacing 0.08em, color #64748B, padding 16px 12px 4px

### Links
- Default: #6366F1, no underline
- Hover: #818CF8, underline
- Within body text: underline by default

### Badges / Tags
- Padding: 2px 8px
- Border-radius: 9999px (full pill)
- Font: 12px weight 500
- Variants: green bg rgba(16,185,129,0.15) text #10B981, amber bg rgba(245,158,11,0.15) text #F59E0B, red bg rgba(239,68,68,0.15) text #EF4444, blue bg rgba(56,189,248,0.15) text #38BDF8, gray bg #242836 text #94A3B8

## 5. Layout Principles

**Spacing Scale:** 4px base — 2, 4, 6, 8, 12, 16, 20, 24, 32, 48, 64, 96
**Grid:** Sidebar (240px fixed) + fluid main content area. Within content: 12-column grid, 16px gap
**Max Content Width:** 1440px for the full layout, 1200px for main content area
**Whitespace Philosophy:** Dense but not cramped. Cards have generous internal padding (20px) but tight external gaps (16px between cards). Section spacing is 32px. The density comes from information per card, not from crowding cards together.
**Content Width for Text:** Reading-optimized blocks max at 720px

## 6. Depth & Elevation

**Shadow System:**
| Level | CSS Value | Usage |
|-------|-----------|-------|
| None | none | Most surfaces — flat design is default |
| Subtle | 0 1px 2px rgba(0,0,0,0.3) | Buttons on hover |
| Medium | 0 4px 12px rgba(0,0,0,0.4) | Dropdowns, popovers |
| Heavy | 0 8px 32px rgba(0,0,0,0.6) | Modals, dialogs |

**Surface Hierarchy:** Depth is communicated primarily through background color shifts, not shadows. Deepest (#0F1117) → Mid (#1A1D27) → Elevated (#242836). Shadows appear only for floating elements.
**Borders:** Thin (1px) and low-contrast (#2D3348). Used to define card edges and table rows, never as decoration.

## 7. Do's and Don'ts

**Do:**
- Use the spacing scale consistently — every margin and padding should be a value from the scale
- Make metrics the largest text on any dashboard card (32px, weight 700)
- Use the muted accent background (rgba indigo 0.15) for selected/active states in lists and tables
- Place destructive actions on the right side of action groups
- Use monospace font for any data that benefits from character alignment (IDs, codes, timestamps)
- Maintain consistent card padding (20px) across all panel types

**Don't:**
- Don't use pure black (#000000) as a background — the darkest surface is #0F1117
- Don't mix rounded corners: everything is either 6px (buttons, inputs, badges) or 8px (cards, modals)
- Don't use color alone to convey status — pair with an icon or text label
- Don't exceed 14px for body text — this is a dense UI, not an article layout
- Don't use borders heavier than 1px except for the active nav indicator (2px)
- Don't add shadows to cards in their default resting state — the dark theme provides depth through color

## 8. Responsive Behavior

**Breakpoints:**
| Name | Width | Key Changes |
|------|-------|-------------|
| Mobile | <768px | Sidebar collapses to bottom tab bar. Single column cards. Metric font drops to 24px |
| Tablet | 768-1024px | Sidebar collapses to icon-only (64px). Two-column card grid |
| Desktop | 1024-1440px | Full sidebar (240px). Three-column card grid where appropriate |
| Wide | >1440px | Content centered with max-width 1440px, background fills |

**Touch Targets:** Minimum 44px height for all interactive elements on mobile
**Navigation:** Sidebar → icon-only sidebar → bottom tab bar (mobile)
**Typography Scaling:** Page title 24→20→18px. Metric values 32→24→20px. Body stays 14px.

## 9. Agent Prompt Guide

**Quick Color Reference:**
- Primary: #6366F1
- Background: #0F1117
- Surface: #1A1D27
- Text: #F8FAFC
- Muted Text: #94A3B8
- Border: #2D3348
- Success: #10B981
- Error: #EF4444

**Ready-to-Use Prompts:**

"Design a metric card: #1A1D27 background, 1px solid #2D3348 border, 8px radius, 20px padding. Metric value at 32px Inter weight 700 #F8FAFC. Label below at 12px weight 500 #64748B uppercase tracking 0.05em. Percentage change badge: pill shape, 12px weight 500, green variant rgba(16,185,129,0.15) background with #10B981 text for positive, red variant for negative."

"Build a data table: no outer border, header row background #242836 with 12px weight 600 uppercase #64748B text tracking 0.05em. Body rows separated by 1px #1E2235 borders. Row hover: background #242836. Selected row: background rgba(99,102,241,0.15). Cell padding 12px 16px. Text 14px #94A3B8, primary column #F8FAFC."

"Create a sidebar navigation: 240px width, #0F1117 background, border-right 1px #1E2235. Section labels 11px uppercase weight 600 #64748B. Nav items 14px weight 500 #94A3B8, 8px 12px padding, 6px radius. Active item: background rgba(99,102,241,0.15), color #F8FAFC, 2px left border #6366F1. Hover: background #1A1D27."

"Design an alert banner: full-width within content area, 8px border-radius, 16px padding. Error variant: rgba(239,68,68,0.1) background, 1px solid rgba(239,68,68,0.3) border, #EF4444 icon, #F8FAFC title at 14px weight 600, #94A3B8 description at 14px weight 400. Dismiss button as ghost icon button on the right."
