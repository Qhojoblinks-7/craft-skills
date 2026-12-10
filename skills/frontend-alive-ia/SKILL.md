---
name: frontend-alive-ia
description: Enforces Information Architecture (IA), Human-Computer Interaction (HCI), low cognitive load, alive UI feedback, and pure JavaScript/JSX (.js/.jsx) architecture across React and Expo. Use when building UI layouts, state flows, components, or mobile/web screens.
---

# Frontend Alive UI & Information Architecture Craft

## Core Philosophy
1. **Information Architecture (IA) First:** Structure screens around user mental models and core tasks. Establish clear visual hierarchy, logical grouping, and progressive disclosure so users are never hit with every control, form field, or metric at once.
2. **Low Cognitive Load:** Minimize decisions per screen. Surface the primary action unmistakably, keep labels concrete and scannable, and tuck secondary or destructive options into menus, drawers, or secondary steps until needed.
3. **Human-Computer Interaction (HCI) & "Alive" Interfaces:** Make the UI feel responsive, tactile, and alive through immediate state feedback (skeleton loaders, optimistic or clear pending states, confirmation cues, and actionable error recovery) and subtle, purposeful transitions that show spatial continuity without sluggish or distracting motion.
4. **Pure JavaScript & JSX Only:** Write modern ES6+ `.js` and `.jsx` files exclusively. Never introduce TypeScript (`.ts`, `.tsx`), type annotations, or `tsconfig` files. Use clear JSDoc comments when complex function signatures need documentation.
5. **Research & Intent Traceability:** Before adding a complex UI pattern or interaction, explain *why* it improves user comprehension or task flow, and add brief comments explaining non-obvious state or hook logic.

## State & Component Boundaries
- **Server State vs. Client State:**
  - **TanStack Query:** Owns all API fetching, caching, pagination, background refetching, and optimistic updates. Never mirror fetched server data inside Zustand.
  - **Zustand:** Owns strictly ephemeral client and UI state (active filters, modal/drawer toggles, multi-step wizard drafts, session flags).
- **Modular Component Structure:**
  - Keep components focused, declarative, and single-purpose.
  - Extract data-fetching logic into `hooks/queries/` and mutations into `hooks/mutations/` so UI components stay clean and easy to read.

## Screen & Interaction Standards
- **Immediate Feedback Loops:** Every user trigger—click, submit, filter, toggle, or swipe—must acknowledge input within milliseconds via visual state changes.
- **Purposeful Motion:** Use short, crisp transitions (`120ms–200ms`) to clarify state shifts and spatial relationships; avoid bouncy or slow animations that delay user action.
- **Respect Human Attention:** Preserve scroll and focus positions predictably, keep empty states helpful with a clear next action, and require explicit confirmation for destructive actions.

## Anti-Patterns (Never Do)
- **TypeScript Files:** Never create `.ts` or `.tsx` files or add TypeScript syntax.
- **Raw `useEffect` Fetching:** Never fetch API data inside `useEffect` when TanStack Query is available.
- **Cluttered Dashboards:** Never dump ungrouped controls, raw IDs, or competing primary buttons on the same screen.

## Review & Generation Checklist
- Is the primary user goal obvious within two seconds of landing on the screen?
- Does progressive disclosure keep secondary complexity out of the main flow?
- Are server state and client UI state cleanly separated?
- Is every file pure `.js` or `.jsx` with clear feedback for loading, empty, success, and error states?