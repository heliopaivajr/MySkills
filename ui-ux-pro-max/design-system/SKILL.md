---
name: ui-ux-pro-max/design-system
description: >
  Create systematic design architecture with three-layer token structures, component specifications,
  and brand-compliant presentation generation. Use this skill when the user needs a full design
  system, token architecture, CSS variable structure, or a scalable design foundation for a product.
license: MIT — https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
---

# Design System Skill

This skill guides the creation of scalable, token-based design systems that connect brand guidelines with implementation-ready code.

## When to Use

- Building a design system from scratch
- Establishing CSS custom property (variable) architecture
- Creating component specifications and usage guidelines
- Generating design tokens from brand assets
- Ensuring brand compliance across a codebase

## Token Architecture (3-Layer Model)

```
Primitive Tokens → Semantic Tokens → Component Tokens
```

| Layer | Example | Purpose |
|---|---|---|
| **Primitive** | `--color-blue-500: #3B82F6` | Raw values, no context |
| **Semantic** | `--color-primary: var(--color-blue-500)` | Intent-based aliases |
| **Component** | `--button-bg: var(--color-primary)` | Component-specific bindings |

**Critical rule**: ALL styling MUST use `var()` — no hardcoded values in components.

## Implementation Steps

1. **Extract brand values** — Colors, typography, spacing, radius, shadow
2. **Define primitive tokens** — Full value scales (e.g., all gray shades)
3. **Create semantic aliases** — Map purpose to primitives (primary, danger, surface, etc.)
4. **Bind component tokens** — Each component references semantic tokens
5. **Export CSS** — Generate `design-tokens.css` as single source of truth
6. **Validate** — Run compliance check across codebase with provided scripts

## Design Token File Structure

```
assets/
└── design-tokens.css    ← Single source of truth; ALL slides/components import this
```

## Slide/Presentation Integration

When generating presentations from this design system:
- Import `assets/design-tokens.css` in every HTML file
- Use only `var(--token-name)` for colors, fonts, and spacing
- BM25 search maps goals to layouts, typography scales, color treatments, and animations

## Tools & Scripts

| Script | Purpose |
|---|---|
| `sync-brand-to-tokens.cjs` | Sync brand guidelines → token files (JSON + CSS) |
| `validate-asset.cjs` | Check asset compliance with brand standards |
| `extract-colors.cjs` | Analyze and compare color usage across codebase |

## Reference Implementation

`claudekit-pitch-251223.html` — demonstrates full integration with Chart.js, navigation controls, and token-based styling.
