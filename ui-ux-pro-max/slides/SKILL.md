---
name: ui-ux-pro-max/slides
description: >
  Create strategic HTML presentations with Chart.js, design tokens, responsive layouts,
  copywriting formulas, and contextual slide strategies. Use this skill when the user needs
  a pitch deck, marketing presentation, data-driven slides, or any structured multi-slide
  HTML document.
license: MIT — https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
---

# Slides Skill

Strategic presentation creation tool for building polished HTML-based decks with integrated data visualization, design systems, and proven copywriting structures.

## When to Use

- Marketing presentations and pitch decks
- Data-driven reports with Chart.js visualizations
- Strategic slide decks with layout patterns
- Content structured around copywriting formulas
- Any multi-slide HTML document needing design quality

## Command Structure

```
slides create [topic] [slide-count]
```

Example: `slides create "SaaS product launch" 12`

## Workflow

1. **Parse request** — Extract topic, audience, goal, and slide count
2. **Load reference materials** — Layout patterns, HTML template, copywriting formulas, slide strategies
3. **Generate content outline** — Map topic to appropriate slide structures
4. **Build HTML presentation** — Apply design tokens, Chart.js where needed, responsive layout
5. **Review** — Check consistency, readability, and visual hierarchy

## Design Token Integration

All slides MUST:
- Import `assets/design-tokens.css` — single source of truth
- Use only `var(--token-name)` for all colors, fonts, and spacing
- Never use hardcoded CSS values in presentation files

## Available Resources

| Resource | Purpose |
|---|---|
| Layout Patterns | Structural design templates (hero, comparison, data, narrative, etc.) |
| HTML Template | Base markup framework with Chart.js and token imports |
| Copywriting Formulas | AIDA, PAS, Before/After/Bridge, StoryBrand, and more |
| Slide Strategies | Context-specific approaches (pitch, educational, product demo, etc.) |

## Slide Type Catalog

| Type | Use Case |
|---|---|
| Hero / Title | Opening impact, bold headline |
| Problem/Opportunity | Set the stage, create tension |
| Solution | Product or idea introduction |
| Social Proof | Testimonials, logos, metrics |
| Data/Chart | Numbers with context |
| Comparison | Options or before/after |
| Timeline | Process or roadmap |
| Team | People and credibility |
| CTA | Close with clear next step |

## Chart.js Integration

- Supported: Bar, Line, Pie, Doughnut, Radar, Scatter, Bubble
- Colors: always sourced from design tokens
- Accessible: include `aria-label` and data tables as fallback
