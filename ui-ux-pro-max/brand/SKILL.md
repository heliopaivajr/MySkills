---
name: ui-ux-pro-max/brand
description: >
  Manage brand voice, visual identity, messaging, and asset consistency. Use this skill when the
  user needs to define or enforce brand guidelines, create style guides, manage color/typography
  standards, write brand voice documentation, or audit assets for brand compliance.
license: MIT — https://github.com/nextlevelbuilder/ui-ux-pro-max-skill
---

# Brand Identity Skill

This skill provides a framework for defining, managing, and enforcing brand identity across all design and content outputs.

## When to Use

- Defining brand voice, tone, and messaging framework
- Creating or updating a style guide
- Managing color palette and typography standards
- Auditing assets or content for brand compliance
- Establishing naming conventions for brand assets
- Syncing brand guidelines to design token files

## Core Capabilities

### Voice & Messaging
- Brand voice definition and content tone guidance
- Messaging framework creation (taglines, value propositions, copy tone)
- Content audit against established voice guidelines

### Visual Standards
- Style guide development
- Color palette management and enforcement
- Typography specification (primary, secondary, display fonts)
- Logo usage rules (clearspace, sizing, forbidden uses)

### Asset Management
- Asset organization and naming conventions
- Approval workflow guidance
- Compliance validation against brand standards

## Authoritative Source

`docs/brand-guidelines.md` is the single source of truth. Changes here propagate automatically to:
- `design-tokens.json` — structured token values
- `design-tokens.css` — CSS custom properties

## Automation Scripts

| Script | Purpose |
|---|---|
| `inject-brand-context.cjs` | Extract brand details for AI prompt integration |
| `sync-brand-to-tokens.cjs` | Sync brand guidelines → design token files |
| `validate-asset.cjs` | Check asset compliance with brand standards |
| `extract-colors.cjs` | Analyze and compare color usage |

## Brand Audit Checklist

- [ ] Logo: correct versions used, clearspace respected
- [ ] Colors: only approved palette values in use
- [ ] Typography: correct font families and weights
- [ ] Voice: tone consistent across all copy
- [ ] Assets: named with approved convention
- [ ] Tokens: `design-tokens.css` up to date with `brand-guidelines.md`
