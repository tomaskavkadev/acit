# Token Output Formats Reference

Specifications for generating design tokens in multiple output formats. Each format follows its ecosystem's conventions while maintaining identical values across all outputs.

---

## CSS Custom Properties

The most portable format. Works with any framework or vanilla CSS.

### Structure

```css
/* ==========================================================================
   Design Tokens — Generated File
   Do not edit manually. Modify token definitions and regenerate.
   ========================================================================== */

/* --------------------------------------------------------------------------
   Global Tokens
   -------------------------------------------------------------------------- */

:root {
  /* Colors — Primary */
  --color-primary-50: #EFF6FF;
  --color-primary-100: #DBEAFE;
  --color-primary-200: #BFDBFE;
  --color-primary-300: #93C5FD;
  --color-primary-400: #60A5FA;
  --color-primary-500: #3B82F6;
  --color-primary-600: #2563EB;
  --color-primary-700: #1D4ED8;
  --color-primary-800: #1E40AF;
  --color-primary-900: #1E3A8A;
  --color-primary-950: #172554;

  /* Typography */
  --font-family-sans: 'Inter', system-ui, -apple-system, sans-serif;
  --font-family-mono: 'JetBrains Mono', ui-monospace, monospace;
  --font-size-xs: 0.75rem;
  --font-size-sm: 0.875rem;
  --font-size-base: 1rem;
  --font-size-lg: 1.125rem;
  --font-size-xl: 1.25rem;
  --font-size-2xl: 1.5rem;
  --font-size-3xl: 1.875rem;
  --font-size-4xl: 2.25rem;

  /* Spacing */
  --spacing-1: 0.25rem;
  --spacing-2: 0.5rem;
  --spacing-3: 0.75rem;
  --spacing-4: 1rem;
  --spacing-6: 1.5rem;
  --spacing-8: 2rem;
  --spacing-10: 2.5rem;
  --spacing-12: 3rem;
  --spacing-16: 4rem;

  /* Shadows */
  --shadow-sm: 0 1px 3px 0 rgb(0 0 0 / 0.1), 0 1px 2px -1px rgb(0 0 0 / 0.1);
  --shadow-md: 0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1);
  --shadow-lg: 0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1);

  /* Border Radius */
  --radius-sm: 0.125rem;
  --radius-md: 0.25rem;
  --radius-lg: 0.5rem;
  --radius-xl: 0.75rem;
  --radius-full: 9999px;
}

/* --------------------------------------------------------------------------
   Alias Tokens (Semantic)
   -------------------------------------------------------------------------- */

:root {
  --color-text-primary: var(--color-neutral-900);
  --color-text-secondary: var(--color-neutral-600);
  --color-bg-surface: var(--color-neutral-0);
  --color-bg-muted: var(--color-neutral-100);
  --color-border-default: var(--color-neutral-200);
  --color-interactive: var(--color-primary-500);
  --color-interactive-hover: var(--color-primary-600);
}

/* --------------------------------------------------------------------------
   Dark Mode Overrides
   -------------------------------------------------------------------------- */

/* Media query approach */
@media (prefers-color-scheme: dark) {
  :root {
    --color-text-primary: var(--color-neutral-100);
    --color-text-secondary: var(--color-neutral-400);
    --color-bg-surface: var(--color-neutral-900);
    --color-bg-muted: var(--color-neutral-800);
    --color-border-default: var(--color-neutral-700);
  }
}

/* Class-based approach (alternative) */
.dark {
  --color-text-primary: var(--color-neutral-100);
  --color-bg-surface: var(--color-neutral-900);
  /* ... */
}
```

### Conventions

- Group tokens by category with comment headers
- Use `var()` references for alias tokens (not raw values) to maintain the resolution chain
- Include the "do not edit" header on every generated file
- One file per category or one combined file — project preference

---

## SCSS Variables

For projects using Sass/SCSS preprocessors.

### Structure

```scss
// ==========================================================================
// Design Tokens — Generated File
// Do not edit manually. Modify token definitions and regenerate.
// ==========================================================================

// --------------------------------------------------------------------------
// Colors — Primary
// --------------------------------------------------------------------------

$color-primary-50: #EFF6FF;
$color-primary-100: #DBEAFE;
$color-primary-500: #3B82F6;
$color-primary-600: #2563EB;
$color-primary-700: #1D4ED8;
$color-primary-900: #1E3A8A;

// --------------------------------------------------------------------------
// Color Maps (for programmatic access)
// --------------------------------------------------------------------------

$colors-primary: (
  '50': $color-primary-50,
  '100': $color-primary-100,
  '500': $color-primary-500,
  '600': $color-primary-600,
  '700': $color-primary-700,
  '900': $color-primary-900,
);

// --------------------------------------------------------------------------
// Typography
// --------------------------------------------------------------------------

$font-family-sans: 'Inter', system-ui, -apple-system, sans-serif;
$font-family-mono: 'JetBrains Mono', ui-monospace, monospace;

$font-sizes: (
  'xs': 0.75rem,
  'sm': 0.875rem,
  'base': 1rem,
  'lg': 1.125rem,
  'xl': 1.25rem,
  '2xl': 1.5rem,
  '3xl': 1.875rem,
  '4xl': 2.25rem,
);

// --------------------------------------------------------------------------
// Spacing
// --------------------------------------------------------------------------

$spacing: (
  '1': 0.25rem,
  '2': 0.5rem,
  '3': 0.75rem,
  '4': 1rem,
  '6': 1.5rem,
  '8': 2rem,
  '10': 2.5rem,
  '12': 3rem,
  '16': 4rem,
);

// --------------------------------------------------------------------------
// Breakpoints
// --------------------------------------------------------------------------

$breakpoints: (
  'sm': 640px,
  'md': 768px,
  'lg': 1024px,
  'xl': 1280px,
  '2xl': 1536px,
);

// --------------------------------------------------------------------------
// Utility Mixins
// --------------------------------------------------------------------------

@mixin respond-to($breakpoint) {
  @if map-has-key($breakpoints, $breakpoint) {
    @media (min-width: map-get($breakpoints, $breakpoint)) {
      @content;
    }
  } @else {
    @warn "Unknown breakpoint: #{$breakpoint}";
  }
}
```

### Conventions

- Provide both individual variables and maps for each category
- Maps enable programmatic access via `map-get()` and iteration via `@each`
- Include utility mixins for common patterns (responsive, spacing helpers)
- Use `$` prefix (SCSS convention)

---

## Tailwind CSS Configuration

For projects using Tailwind CSS.

### Structure

```javascript
// tailwind.config.tokens.js
// Design Tokens — Generated File
// Do not edit manually. Modify token definitions and regenerate.

/** @type {import('tailwindcss').Config} */
module.exports = {
  theme: {
    extend: {
      colors: {
        primary: {
          50: '#EFF6FF',
          100: '#DBEAFE',
          200: '#BFDBFE',
          300: '#93C5FD',
          400: '#60A5FA',
          500: '#3B82F6',
          600: '#2563EB',
          700: '#1D4ED8',
          800: '#1E40AF',
          900: '#1E3A8A',
          950: '#172554',
        },
        // Semantic aliases
        interactive: {
          DEFAULT: '#3B82F6',
          hover: '#2563EB',
          active: '#1D4ED8',
        },
        surface: {
          DEFAULT: '#FFFFFF',
          muted: '#F9FAFB',
        },
      },
      fontFamily: {
        sans: ['Inter', 'system-ui', '-apple-system', 'sans-serif'],
        mono: ['JetBrains Mono', 'ui-monospace', 'monospace'],
      },
      fontSize: {
        xs: ['0.75rem', { lineHeight: '1rem' }],
        sm: ['0.875rem', { lineHeight: '1.25rem' }],
        base: ['1rem', { lineHeight: '1.5rem' }],
        lg: ['1.125rem', { lineHeight: '1.75rem' }],
        xl: ['1.25rem', { lineHeight: '1.75rem' }],
        '2xl': ['1.5rem', { lineHeight: '2rem' }],
        '3xl': ['1.875rem', { lineHeight: '2.25rem' }],
        '4xl': ['2.25rem', { lineHeight: '2.5rem' }],
      },
      spacing: {
        // Extend default Tailwind spacing with custom values if needed
      },
      borderRadius: {
        sm: '0.125rem',
        md: '0.25rem',
        lg: '0.5rem',
        xl: '0.75rem',
        '2xl': '1rem',
      },
      boxShadow: {
        sm: '0 1px 3px 0 rgb(0 0 0 / 0.1), 0 1px 2px -1px rgb(0 0 0 / 0.1)',
        md: '0 4px 6px -1px rgb(0 0 0 / 0.1), 0 2px 4px -2px rgb(0 0 0 / 0.1)',
        lg: '0 10px 15px -3px rgb(0 0 0 / 0.1), 0 4px 6px -4px rgb(0 0 0 / 0.1)',
        xl: '0 20px 25px -5px rgb(0 0 0 / 0.1), 0 8px 10px -6px rgb(0 0 0 / 0.1)',
      },
    },
  },
};
```

### Integration

In the project's main `tailwind.config.js`:

```javascript
const tokens = require('./tailwind.config.tokens');

module.exports = {
  // ... project config
  theme: {
    extend: {
      ...tokens.theme.extend,
      // Project-specific overrides go here
    },
  },
};
```

### Dark Mode

Tailwind handles dark mode via its built-in `darkMode` configuration:

```javascript
module.exports = {
  darkMode: 'class', // or 'media'
  // ... tokens
};
```

Dark-specific utilities use the `dark:` prefix in markup: `dark:bg-neutral-900`.

---

## JSON Tokens (W3C Design Tokens)

Following the W3C Design Tokens Community Group specification for tool interoperability.

### Structure

```json
{
  "$schema": "https://design-tokens.github.io/community-group/format/",
  "color": {
    "primary": {
      "50": {
        "$type": "color",
        "$value": "#EFF6FF",
        "$description": "Lightest primary tint"
      },
      "100": {
        "$type": "color",
        "$value": "#DBEAFE"
      },
      "500": {
        "$type": "color",
        "$value": "#3B82F6",
        "$description": "Primary brand color"
      },
      "600": {
        "$type": "color",
        "$value": "#2563EB"
      },
      "700": {
        "$type": "color",
        "$value": "#1D4ED8"
      },
      "900": {
        "$type": "color",
        "$value": "#1E3A8A",
        "$description": "Darkest primary shade"
      }
    },
    "text": {
      "primary": {
        "$type": "color",
        "$value": "{color.neutral.900}",
        "$description": "Primary text color"
      },
      "secondary": {
        "$type": "color",
        "$value": "{color.neutral.600}",
        "$description": "Secondary/muted text color"
      }
    }
  },
  "font": {
    "family": {
      "sans": {
        "$type": "fontFamily",
        "$value": ["Inter", "system-ui", "-apple-system", "sans-serif"]
      },
      "mono": {
        "$type": "fontFamily",
        "$value": ["JetBrains Mono", "ui-monospace", "monospace"]
      }
    },
    "size": {
      "xs": {
        "$type": "dimension",
        "$value": "0.75rem"
      },
      "sm": {
        "$type": "dimension",
        "$value": "0.875rem"
      },
      "base": {
        "$type": "dimension",
        "$value": "1rem"
      },
      "lg": {
        "$type": "dimension",
        "$value": "1.125rem"
      }
    }
  },
  "spacing": {
    "1": {
      "$type": "dimension",
      "$value": "0.25rem"
    },
    "2": {
      "$type": "dimension",
      "$value": "0.5rem"
    },
    "4": {
      "$type": "dimension",
      "$value": "1rem"
    },
    "8": {
      "$type": "dimension",
      "$value": "2rem"
    }
  },
  "shadow": {
    "sm": {
      "$type": "shadow",
      "$value": {
        "offsetX": "0",
        "offsetY": "1px",
        "blur": "3px",
        "spread": "0",
        "color": "rgb(0 0 0 / 0.1)"
      }
    }
  }
}
```

### W3C Token Types

| Type | `$type` value | Example `$value` |
|------|---------------|------------------|
| Color | `color` | `#3B82F6` or `rgb(59, 130, 246)` |
| Dimension | `dimension` | `1rem`, `16px`, `0.5em` |
| Font Family | `fontFamily` | `["Inter", "sans-serif"]` |
| Font Weight | `fontWeight` | `400`, `bold` |
| Duration | `duration` | `200ms`, `0.3s` |
| Cubic Bezier | `cubicBezier` | `[0.4, 0, 0.2, 1]` |
| Shadow | `shadow` | Object with offsetX, offsetY, blur, spread, color |

### References in JSON

Use `{}` syntax for token references:

```json
{
  "button": {
    "primary": {
      "background": {
        "$type": "color",
        "$value": "{color.primary.500}"
      }
    }
  }
}
```

---

## Token Transformation Pipeline

<design_layer name="transformation">

### Style Dictionary

Style Dictionary transforms a single token source into multiple output formats. It is the industry-standard tool for token transformation.

### Configuration

```json
{
  "source": ["tokens/**/*.json"],
  "platforms": {
    "css": {
      "transformGroup": "css",
      "buildPath": "dist/css/",
      "files": [
        {
          "destination": "tokens.css",
          "format": "css/variables"
        }
      ]
    },
    "scss": {
      "transformGroup": "scss",
      "buildPath": "dist/scss/",
      "files": [
        {
          "destination": "_tokens.scss",
          "format": "scss/variables"
        },
        {
          "destination": "_token-maps.scss",
          "format": "scss/map-deep"
        }
      ]
    },
    "js": {
      "transformGroup": "js",
      "buildPath": "dist/js/",
      "files": [
        {
          "destination": "tokens.js",
          "format": "javascript/es6"
        }
      ]
    },
    "json": {
      "transformGroup": "js",
      "buildPath": "dist/json/",
      "files": [
        {
          "destination": "tokens.json",
          "format": "json/nested"
        }
      ]
    }
  }
}
```

### design-tokens CLI (Alternative)

The `design-tokens` CLI from the W3C Design Tokens Community Group is an emerging alternative:

```bash
# Install
npm install -g design-tokens-cli

# Transform
design-tokens build --source tokens/ --output dist/ --format css,scss,json
```

### When to Use a Transformation Tool

| Condition | Recommendation |
|-----------|---------------|
| Project needs 3+ output formats | Use Style Dictionary or design-tokens CLI |
| Tokens are managed as a single source of truth | Use a transformation tool |
| Design tooling integration required (Figma plugins, design tool sync) | Use Style Dictionary with custom transforms |
| Token set is large (100+ tokens) | Use a transformation tool to justify the build pipeline |
| Simple project (1-2 formats, < 100 tokens) | Direct generation without a tool is acceptable |

### Custom Transforms

Style Dictionary allows custom value transforms for project-specific needs:

```javascript
// Convert px to rem
StyleDictionary.registerTransform({
  name: 'size/pxToRem',
  type: 'value',
  matcher: (token) => token.$type === 'dimension',
  transformer: (token) => {
    const px = parseFloat(token.original.$value);
    return `${px / 16}rem`;
  },
});
```

### Pipeline Integration

```
Token Definitions (JSON source)
    |
    v
Transformation Tool (Style Dictionary / design-tokens CLI)
    |
    +-- CSS custom properties
    +-- SCSS variables + maps
    +-- Tailwind config
    +-- JSON (W3C format)
    +-- JavaScript ES modules (optional)
    +-- iOS Swift (optional)
    +-- Android XML (optional)
```

</design_layer>

---

## Multi-Format Generation Strategy

### Single Source of Truth

Define tokens once in the canonical format (JSON or the token definition document). Generate all output formats from this single source.

```
Token Definitions (source)
    +-- CSS custom properties
    +-- SCSS variables + maps
    +-- Tailwind config
    +-- JSON (W3C format)
```

### File Organization

```
tokens/
  colors.css
  colors.scss
  typography.css
  typography.scss
  spacing.css
  spacing.scss
  shadows.css
  shadows.scss
  breakpoints.css
  breakpoints.scss
  tokens.json           # Complete W3C JSON
  tailwind.config.tokens.js
```

### Validation Checklist

After generating all formats:

- [ ] Every token name exists in every output format
- [ ] Every token value matches across all formats (accounting for format differences)
- [ ] CSS `var()` references resolve correctly
- [ ] SCSS maps can be iterated without errors
- [ ] Tailwind config merges without overriding defaults unintentionally
- [ ] JSON validates against W3C Design Tokens schema
- [ ] Dark mode tokens are present in all applicable formats
- [ ] Generated file headers include "do not edit" warning
- [ ] No orphaned tokens (defined but never referenced)
