---
name: ui-ux-pro-max/design
description: >
  General UI/UX design intelligence for web and mobile interfaces. Use this skill when the user
  asks to design pages, choose visual styles, select colors and typography, implement accessibility,
  plan responsive layouts, or improve the perceived quality of any interface.
license: MIT — https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
---

# UI/UX Design Skill

Apply this skill whenever work involves interface structure, visual decisions, interaction patterns, or user experience quality.

## When to Use

- Designing new pages or UI components
- Selecting color schemes, typography, or visual style
- Reviewing code for accessibility compliance
- Implementing responsive layouts
- Improving perceived quality of an existing interface

## Priority Areas (by impact)

### Critical
- **Accessibility** — Contrast ratios (4.5:1 minimum), keyboard navigation, focus states, screen reader support
- **Touch & Interaction** — Minimum 44×44px touch targets, spacing requirements, 150–300ms feedback timing

### High
- **Performance** — Image optimization, lazy loading, layout shift prevention (CLS)
- **Style Selection** — Consistency across pages, appropriate platform adaptation
- **Layout & Responsive Design** — Mobile-first approach with systematic breakpoints

### Standard
- **Typography** — Font pairing, scale, line-height, readability
- **Animation** — Purposeful motion, reduced-motion support
- **Forms** — Inline validation, clear labels, error states
- **Navigation** — Clear hierarchy, active states, breadcrumbs
- **Data Visualization** — Chart type selection, color encoding, accessible legends

## Implementation Workflow

1. **Analyze requirements** — Understand purpose, platform, audience, and constraints
2. **Generate design system** — Use `python3 src/ui-ux-pro-max/scripts/search.py "<query>"` with domain flags: `product`, `style`, `typography`, `color`, `landing`, `chart`, `ux`; stack options: `react`, `nextjs`, `astro`, `vue`, `svelte`, `flutter`, etc.
3. **Supplement with domain search** — Query specific databases as needed
4. **Apply stack-specific guidelines** — Follow framework conventions

## Professional Checklist

- [ ] Icons: vectors only, no emojis in functional UI
- [ ] Contrast: 4.5:1 for normal text, 3:1 for large text
- [ ] Touch targets: minimum 44×44px on mobile
- [ ] Interaction feedback: 150–300ms response timing
- [ ] Safe areas: respected on mobile devices
- [ ] Reduced motion: `prefers-reduced-motion` respected
- [ ] Focus indicators: visible on all interactive elements
