---
paths:
  - "**/*.tsx"
  - "**/*.jsx"
  - "**/*.css"
  - "**/*.scss"
  - "**/*.module.css"
  - "**/components/**"
  - "**/pages/**"
  - "**/app/**/*.tsx"
---

# Frontend rules

## React
- Functional components, hooks only. No class components.
- One component per file. Filename = component name.
- Co-locate: `Button.tsx`, `Button.test.tsx`, `Button.module.css` in same folder.
- Custom hooks (`use-`) for any stateful logic reused in >1 component.
- Server components by default in Next.js App Router.
  Client boundary (`'use client'`) only when necessary — document why.
- No prop drilling >2 levels — use context or state management.
- Keys in lists: stable, unique, never array index unless list is static.
- `useEffect` cleanup always for subscriptions, timers, event listeners.
- No `useEffect` for data fetching in App Router — use Server Components or SWR/React Query.

## Performance
- `React.memo` + `useCallback` + `useMemo` only after profiling. Not preemptively.
- Lazy load heavy components: `React.lazy` + `Suspense`.
- Images: `next/image` or native `loading="lazy"`. Specify `width`/`height`.
- Bundle: analyze with `@next/bundle-analyzer` before shipping large deps.
- Web Vitals targets: LCP < 2.5s, CLS < 0.1, INP < 200ms.

## Accessibility (a11y)
- Semantic HTML first. `<button>` not `<div onClick>`.
- Every interactive element keyboard-navigable and focusable.
- ARIA only when semantic HTML isn't enough — don't override implicit ARIA roles.
- `alt` text on all images. Empty `alt=""` for decorative images.
- Color contrast: minimum 4.5:1 for text, 3:1 for UI components.
- Focus visible: never remove `:focus-visible` outline without a replacement.
- Test with keyboard navigation before shipping any interactive component.

## CSS / styling
- CSS Modules or Tailwind. No global styles except reset + design tokens.
- Design tokens as CSS variables: `--color-primary`, `--spacing-4`, `--font-body`.
- Mobile-first responsive: `min-width` media queries.
- No magic numbers — use tokens or named constants.
- `rem` for font sizes, `px` for borders/shadows, `%` or `fr` for layout.

## State management
- Local state (`useState`) by default.
- Server state: React Query / SWR — not Redux for server data.
- Global client state: Zustand or Jotai over Redux (unless already in codebase).
- URL as state for shareable UI state (filters, pagination, tabs).

## Forms
- React Hook Form for complex forms. Controlled components for simple ones.
- Zod for schema validation, shared with backend when possible.
- Show errors inline, adjacent to the field. Not only at the top.

## Testing
- Vitest + React Testing Library.
- Test behavior, not implementation: query by role/label, not by class/id.
- `userEvent` over `fireEvent` — simulates real user interactions.
- No snapshot tests for component logic — assert specific DOM state.
- Playwright or Cypress for critical E2E flows (auth, checkout, etc.).
