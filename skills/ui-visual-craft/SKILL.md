---
name: ui-visual-craft
description: Enforces a crisp, tactile visual system across both light and dark modes with dedicated styling/token files, physical surface depth, 60-30-10 color hierarchy, intentional multi-stop gradients, and low visual cognitive load across Tailwind CSS, shadcn/ui, and React Native / Expo. Use when styling components, building theme files, or refining UI polish.
---

# UI Visual & Styling Craft

## Core Styling Philosophy
1. **Dedicated Styling & Token Architecture:** Never scatter raw hex codes, ad-hoc shadows, or arbitrary spacing across components. All surface levels, borders, depth layers, typography scales, and gradients MUST live in a dedicated styling file (`assets/craft-theme.css` or `globals.css` on web; `assets/craftTokens.js` on mobile) and be consumed via semantic tokens.
2. **Crispness Above All:** Every container, card, input, and divider must have razor-sharp boundaries, high-contrast typography, and zero visual muddiness. Avoid washed-out grays, blurry low-contrast borders, or overly soft, hazy cards.
3. **Adaptive Light & Dark Mode Parity:** Support both **Crisp Light** and **Crisp Dark** themes using the exact same semantic depth tokens:
   - **Crisp Light:** Pure white / bright alabaster base (`#FAFAFA`), crisp white elevated cards (`#FFFFFF`), hairline borders (`rgba(9, 9, 11, 0.10)`), and razor-sharp micro-shadows + top inner highlights for physical lift.
   - **Crisp Dark:** True crisp-black base (`#050507`), machined obsidian secondary surfaces (`#0E0E12`), crisp `1px` rim borders (`rgba(255, 255, 255, 0.09)`), and subtle top-edge light catch highlights so cards feel machined rather than flat.
4. **Physical Depth & Surface Layering (Z-Axis Hierarchy):**
   - Build depth through **4 distinct elevation tiers**: `surface-base` (canvas), `surface-raised` (cards/panels), `surface-overlay` (dropdowns/modals/popovers), and `surface-sunken` (inputs/wells/code blocks).
   - Pair surface value shifts with **1px crisp borders + directional highlights** (subtle top-edge sheen + tight contact shadow) so elements feel physically stacked and tactile.
5. **Strict 60-30-10 Visual Hierarchy:**
   - **60% Dominant:** Base canvas (`surface-base`) giving generous visual breathing room.
   - **30% Secondary:** Elevated containers, navigation rails, and cards (`surface-raised`).
   - **10% Focused Accent:** Primary CTAs, active states, focus rings, and intentional multi-stop gradients.
6. **Intentional Multi-Stop Gradients:** Reserve multi-stop gradients for hero focal moments, primary buttons, active indicators, or brand accents—never as noisy background clutter across every card.

## Typography, Spacing & Tactile Interaction
- **High-Contrast Typographic Clarity:** Maintain strong contrast between primary ink, secondary copy, and muted metadata. Always apply `tabular-nums` to metrics, prices, timers, and counters so digits never jitter.
- **Tactile State Feedback:** Every interactive control must have crisp, immediate `:hover` (border/surface shift), `:focus-visible` (sharp accent ring), `:active` (subtle `0.99` scale press or inner inset depth), and `:disabled` states.

## Platform Implementation Rules
- **Web (React + Tailwind CSS / `shadcn/ui`):** Import `craft-theme.css` as the single source of truth for surface depth, crisp borders, and theme variables. Consume semantic classes (`.craft-canvas`, `.craft-card`, `.craft-well`, `.craft-overlay`) or CSS variables rather than hardcoding colors in `.jsx` files.
- **Mobile (React Native / Expo):** Import `craftTokens.js` (pure JS, no TypeScript) into a theme context/hook and apply consistent hairline borders, surface elevation colors, and shadow anchors across iOS and Android.

## Anti-Patterns (Never Do)
- **Inline Magic Colors:** Never hardcode raw `#hex` or `rgba()` values inside JSX components when a semantic token exists.
- **Muddy Drop Shadows:** Never rely on huge, blurry shadows without a crisp `1px` border and surface contrast shift.
- **Gradient Overload:** Never apply multi-stop gradients to standard data cards or body backgrounds.

## Styling Review Checklist
- Are all colors, depth elevations, borders, and gradients defined in the dedicated styling file rather than hardcoded in JSX?
- Does the UI look equally crisp, layered, and legible in both light mode and dark mode?
- Can you clearly distinguish sunken inputs, base canvas, raised cards, and floating overlays at a glance?