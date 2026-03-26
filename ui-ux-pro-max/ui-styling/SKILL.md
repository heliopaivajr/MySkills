---
name: ui-ux-pro-max/ui-styling
description: >
  Build accessible React interfaces using shadcn/ui, Tailwind CSS, and canvas-based visual design.
  Use this skill when the user is working on a React/Next.js project and needs component styling,
  dark mode, design tokens, responsive layouts, or accessible UI patterns with shadcn/ui primitives.
license: MIT — https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
---

# UI Styling Skill

Expert craftsmanship for React interfaces using shadcn/ui components, Tailwind CSS utilities, and design-token-driven visual systems.

## When to Use

- Building React/Next.js applications with component styling
- Implementing accessible forms, dialogs, dropdowns, and interactive components
- Setting up design token systems with Tailwind CSS variables
- Adding dark mode support via CSS class or system preference
- Creating responsive layouts with mobile-first breakpoints
- Building visual designs and brand materials with canvas techniques

## Technology Stack

### shadcn/ui
- Pre-built accessible components based on Radix UI primitives
- Copy-paste distribution model — full TypeScript support
- Zero runtime overhead; fully customizable via CSS variables

### Tailwind CSS
- Utility-first CSS framework with build-time processing
- Mobile-first responsive design with `sm:`, `md:`, `lg:` prefixes
- Design token integration via `tailwind.config` theme extension

### Canvas Design Layer
- Philosophy: sophisticated visual communication with minimal text
- Use for data visualization, brand materials, and rich graphical UIs

## Setup

```bash
# Initialize both shadcn/ui and Tailwind together
npx shadcn@latest init

# Add individual components
npx shadcn@latest add [component-name]
```

## Core Principles

1. **Component composition** — Combine small, focused components
2. **Utility-first styling** — Prefer Tailwind classes over custom CSS
3. **Mobile-first** — Start with base styles, add complexity at larger breakpoints
4. **Accessibility first** — Radix UI primitives handle ARIA by default
5. **Design token consistency** — All colors/spacing via CSS variables, never hardcoded
6. **Dark mode** — Support both `class` and `media` strategies

## Accessibility Patterns

- Use Radix-based components (Dialog, DropdownMenu, Select) for complex interactions
- Always pair inputs with `<label>` elements
- Use `aria-describedby` for helper text and error messages
- Ensure focus ring visibility — never `outline: none` without a replacement

## Reference Guides

| Topic | Coverage |
|---|---|
| Component library | Full shadcn/ui component catalog |
| Theming | CSS variable structure, dark mode, custom themes |
| Accessibility | ARIA patterns, keyboard navigation, screen reader support |
| Responsive design | Breakpoint system, fluid typography, container queries |
| Customization | Override defaults, extend Tailwind theme, custom components |
