# Information Architecture (IA) & HCI Interaction Playbook

## 1. Information Architecture Rules
- **Progressive Disclosure:** Show essential summary data and the single primary action first. Reveal secondary filters, audit logs, or advanced settings via tabs, drawers, or expandable panels.
- **Mental Model Alignment:** Group navigation and form fields by user task sequence—not by backend database table structure.
- **Visual Scannability:** Limit primary cards to 3–4 key data points. Use clear typographic hierarchy so users can scan without reading every word.

## 2. HCI & "Alive" Feedback Standards
Every interactive state must be explicitly designed—never leave the user staring at a frozen screen:
- **Loading:** Match the layout geometry with crisp skeleton placeholders rather than layout-shifting spinners.
- **Pending / Submitting:** Disable duplicate submission immediately, show inline progress on the triggered control, and keep input context visible.
- **Success:** Confirm state changes with subtle inline updates or brief, non-blocking toasts that never cover primary navigation.
- **Empty:** Explain *why* the view is empty and provide a single clear CTA to create or reset filters.
- **Error:** Explain what failed in plain language and offer a one-click retry or recovery path.

## 3. Pure JavaScript & JSX State Conventions
- **Zero TypeScript:** All files use `.js` or `.jsx`. Use JSDoc (`@param`, `@returns`) only when a shared utility or custom hook signature benefits from clarity.
- **TanStack Query (`hooks/queries/`, `hooks/mutations/`):** Co-locate query keys in a `queryKeys.js` factory and invalidate related keys cleanly inside `onSuccess`.
- **Zustand (`stores/`):** Keep stores small and domain-scoped (e.g., `useFilterStore.js`, `useModalStore.js`). Never copy server response arrays into Zustand.