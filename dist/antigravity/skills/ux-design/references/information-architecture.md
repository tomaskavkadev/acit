# Information Architecture Reference

Methods and patterns for organizing, structuring, and labeling content to support usability and findability.

---

## Research Methods

### Card Sorting

Reveals how users group and categorize content.

**Open card sort:** Users create their own category labels. Use when you have no existing structure.
- Give users 30-60 content items on cards
- Users group cards and name the groups
- Analyze for common groupings and labels

**Closed card sort:** Users sort cards into pre-defined categories. Use when validating an existing structure.
- Provide 5-10 category labels
- Users place 30-60 content items into those categories
- Analyze for agreement levels per category

**Hybrid card sort:** Users sort into pre-defined categories but can create new ones. Best of both approaches.

**When to apply in ux-design:**
- Phase 3, before creating the site map
- Use card sorting data (if available from `ur-research`) to inform content grouping
- If no research data exists, apply expert judgment and flag as an assumption

### Tree Testing

Validates whether users can find content in a proposed hierarchy.

**Process:**
1. Create a text-only hierarchy (no visual design)
2. Give users tasks: "Where would you find X?"
3. Measure: success rate, directness (first click correct), time to complete

**When to apply in ux-design:**
- After creating the site map in Phase 3
- If the feature introduces new navigation paths, recommend tree testing before implementation
- Document the expected paths for key tasks as a baseline

---

## Navigation Models

### Hub-and-Spoke

A central hub connects to independent sections. Users always return to the hub to switch sections.

```
         [Section A]
              ↑
[Section B] ← [HUB] → [Section C]
              ↓
         [Section D]
```

**Best for:** Task-focused apps (mobile especially), dashboards, tool collections.
**Avoid when:** Users need to move between sections frequently without returning to hub.

**Examples:** iPhone home screen, settings app, admin dashboard.

### Strict Hierarchy

Content organized in a tree structure with parent-child relationships. Users navigate deeper and then back up.

```
[Root]
  ├── [Category A]
  │     ├── [Subcategory A1]
  │     │     ├── [Item]
  │     │     └── [Item]
  │     └── [Subcategory A2]
  └── [Category B]
        └── [Subcategory B1]
```

**Best for:** Content-heavy sites, documentation, e-commerce product catalogs.
**Avoid when:** Content belongs to multiple categories, hierarchy exceeds 4 levels.

**Design requirements:** Breadcrumbs for wayfinding, clear visual hierarchy, "back to parent" navigation.

### Flat Navigation

All primary sections are accessible from any point. No hierarchy — everything is one level deep.

```
[Section A] ←→ [Section B] ←→ [Section C] ←→ [Section D]
```

**Best for:** Apps with < 7 primary sections, utility apps, simple tools.
**Avoid when:** Content is deeply nested, too many sections for a single navigation bar.

**Examples:** Tab bar apps, single-level sidebar navigation.

### Matrix / Faceted

Content accessible through multiple classification schemes simultaneously.

```
[All Items]
  Filter by: [Type ▼] [Date ▼] [Status ▼] [Tag ▼]
  Sort by:   [Name ▼] [Date ▼] [Relevance ▼]
```

**Best for:** Large datasets with multiple attributes, search-heavy interfaces, catalogs.
**Avoid when:** Fewer than 20 items, users do not understand the filtering dimensions.

**Design requirements:** Clear filter controls, active filter indicators, easy filter reset, result count.

---

## Site Map Design

### Notation Conventions

```
[Page Name]                    — A page or view
  ├── [Child Page]             — Hierarchical child
  │     └── [Grandchild]       — Deeper nesting
  ├── [Child Page]*            — * = Repeating template (e.g., /items/:id)
  └── [Child Page] (modal)     — Overlay, not a separate page

→ [External Link]              — Navigates to external resource
⟳ [Same-page section]          — Anchor/scroll target within a page
```

### Site Map Template

```
SITE MAP — <Feature Name>

[Home / Dashboard]
  ├── [Section A]
  │     ├── [List View]
  │     │     └── [Detail View]*
  │     └── [Create New] (modal)
  ├── [Section B]
  │     ├── [Subsection B1]
  │     └── [Subsection B2]
  ├── [Settings]
  │     ├── [Profile]
  │     ├── [Preferences]
  │     └── [Security]
  └── [Help]
        ├── [Documentation] → [External]
        └── [Contact Support] (modal)

NOTES:
- * indicates a dynamic route (one template, many instances)
- Entry point: [Home / Dashboard]
- Primary navigation: Section A, Section B, Settings, Help
```

### Depth Guidelines

| Depth | Name | Example |
|-------|------|---------|
| 1 | Primary | Dashboard, Settings, Reports |
| 2 | Secondary | Settings > Profile, Reports > Monthly |
| 3 | Tertiary | Settings > Profile > Edit Avatar |
| 4+ | Avoid | If depth > 3, flatten or rethink the hierarchy |

**Rule of thumb:** If a user must click more than 3 times to reach content, the architecture may be too deep. Consider promoting frequently accessed deep content or adding search/shortcuts.

---

## Content Hierarchy

### Priority Levels

| Level | Treatment | Example |
|-------|-----------|---------|
| **Primary** | Immediately visible, largest, most prominent | Page title, main CTA, key data |
| **Secondary** | Visible without scrolling, supporting info | Descriptions, status indicators, secondary actions |
| **Tertiary** | Below the fold or behind progressive disclosure | Metadata, advanced options, related links |
| **Quaternary** | Hidden until requested | Help text, audit logs, raw data |

### Content Grouping Principles

1. **Proximity** — related items are placed near each other
2. **Similarity** — items of the same type look the same
3. **Common region** — related items share a visual container (card, section)
4. **Connectedness** — related items are visually connected (lines, arrows)

### Information Scent

Users follow "information scent" — cues that signal whether a path will lead to what they seek.

**Strong scent:**
- Link text matches what users are looking for
- Categories use language from the user's domain
- Navigation labels describe content, not actions

**Weak scent:**
- Generic labels ("Resources," "More," "Miscellaneous")
- Internal jargon users do not recognize
- Ambiguous labels that could mean multiple things

---

## Labeling Taxonomy

### Label Design Rules

1. **Use user language** — test labels against real user vocabulary from research
2. **Be specific** — "Billing History" not "History," "Account Settings" not "Settings" (when context is needed)
3. **Be consistent** — same concept = same label everywhere
4. **Be concise** — 1-3 words for navigation, up to 8 words for headings
5. **Front-load keywords** — put the distinguishing word first ("Email Settings" not "Settings for Email")

### Common Label Patterns

| Purpose | Good | Bad |
|---------|------|-----|
| Main page | Dashboard | Home Page |
| List of items | Projects | Project Management Area |
| Create action | New Project | Create a New Project Entry |
| Edit action | Edit Profile | Modify Your Profile Settings |
| Delete action | Delete (with confirmation) | Remove This Item Permanently |
| Settings | Account Settings | Preferences and Configuration |
| Help | Help Center | Information and Assistance |

### Action Labels

| Action Type | Pattern | Examples |
|-------------|---------|----------|
| Create | "New [thing]" or "Add [thing]" | New Project, Add Member |
| Save | "Save" or "Save [thing]" | Save, Save Changes |
| Delete | "Delete" with confirmation | Delete Project (confirm: "This cannot be undone") |
| Cancel | "Cancel" | Cancel |
| Submit | "[Specific action]" not "Submit" | Send Message, Place Order, Create Account |
| Navigate | "[Destination]" not "Go to" | Dashboard, Settings, Reports |

---

## Search vs. Browse

### When Users Search

- They know what they want and can name it
- The content space is large (> 50 items)
- The taxonomy is unfamiliar or complex
- They are returning to find something they have seen before

### When Users Browse

- They are exploring, not seeking a specific item
- The content space is small (< 20 items)
- Categories are clear and well-labeled
- They want to see what is available

### Design Implications

| Need | Design Response |
|------|----------------|
| Search-dominant | Prominent search bar, autocomplete, recent searches |
| Browse-dominant | Clear categories, visual previews, sorting/filtering |
| Both | Search bar + category navigation; search results grouped by category |
| Neither (directed task) | No search or browse; guided flow (wizard/step-by-step) |

---

## IA Evaluation Checklist

Use this checklist when producing the information architecture in Phase 3:

**Structure:**
- [ ] Navigation model selected and justified
- [ ] Site map covers all pages/views in the feature
- [ ] Depth does not exceed 3 levels without justification
- [ ] Dynamic/template pages indicated

**Labeling:**
- [ ] All labels use user language (no internal jargon)
- [ ] Labels are consistent across the entire feature
- [ ] Action labels are specific (not generic "Submit")
- [ ] Labels front-load distinguishing keywords

**Findability:**
- [ ] Primary tasks achievable in 3 or fewer clicks
- [ ] Search provided for content spaces > 50 items
- [ ] Related content is cross-linked
- [ ] Information scent is strong at every decision point

**Content Hierarchy:**
- [ ] Primary content is immediately visible
- [ ] Secondary content is accessible without scrolling
- [ ] Tertiary content uses progressive disclosure
- [ ] Content grouping follows proximity and similarity principles

---

## Cross-Feature Information Architecture

### CX-Level Navigation

When a feature exists within a larger product, evaluate how it fits into the overall IA:

| Dimension | Question | Action if Misaligned |
|-----------|----------|---------------------|
| **Mental model fit** | Does the feature live where users expect it? | Run tree testing or first-click test before finalizing placement |
| **Navigation consistency** | Does adding this feature break existing navigation patterns? | Extend existing patterns rather than introducing new ones |
| **Cross-linking** | Are related items in other features discoverable from this feature? | Add contextual links, "Related" sections, or unified search |
| **Wayfinding at scale** | Can users orient themselves when the product has 10+ features? | Ensure consistent landmark navigation (header, sidebar, breadcrumbs) |

### Information Architecture Patterns for Growth

Plan IA for the product's future state, not just current scope:

| Growth Pattern | IA Strategy |
|---------------|-------------|
| More content types | Use faceted/matrix navigation that accommodates new categories |
| More user roles | Design permission-aware navigation that hides irrelevant sections |
| More integrations | Create an "Integrations" hub rather than embedding each integration into existing features |
| Internationalization | Ensure labels are translation-friendly (avoid idioms, ensure label length flexibility) |

### Cognitive Load in Navigation

Apply cognitive load theory to IA decisions:

- **7 +/- 2 rule** — Top-level navigation should have 5-9 items maximum
- **Progressive disclosure** — Reveal sub-navigation only when the user enters a section
- **Recognition over recall** — Use descriptive labels, not icon-only navigation (except for universally recognized icons)
- **Consistent depth** — All primary sections should have similar depth; asymmetric depth confuses mental models
