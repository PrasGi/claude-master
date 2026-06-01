---
paths:
  - "**/*.ts"
  - "**/*.tsx"
  - "**/*.mts"
  - "**/*.cts"
---

# TypeScript rules

## Compiler
- Strict mode always: `"strict": true` in tsconfig. No exceptions.
- `noUncheckedIndexedAccess: true` for arrays/objects.
- `exactOptionalPropertyTypes: true`.
- Target ES2022+ unless constrained by environment.

## Types
- No `any`. Use `unknown` + narrow, or a proper type.
- No non-null assertion (`!`) without a comment explaining why it's safe.
- Prefer `type` over `interface` unless needing declaration merging.
- Explicit return types on all exported functions.
- Use `satisfies` operator for type-checking literals without widening.
- Branded types for domain primitives: `type UserId = string & { __brand: 'UserId' }`.

## Patterns
- Result pattern for recoverable errors: `{ ok: true, data: T } | { ok: false, error: E }`.
- Never `throw` in library code — return errors. Throw only in entry points.
- `async/await` over raw Promises. Always handle rejections (no floating Promises).
- Const assertions for static config: `{ ... } as const`.
- Path aliases over deep relative imports.
- `node:` prefix for built-ins: `import { readFile } from 'node:fs/promises'`.

## React (when applicable)
- Functional components only. No class components.
- Custom hooks for reusable stateful logic.
- `useCallback`/`useMemo` only when profiling shows a problem — not preemptively.
- Co-locate state as close to where it's used as possible.
- Server components by default in Next.js App Router; client boundary explicit.

## Testing
- Vitest preferred, Jest acceptable.
- Co-locate: `foo.ts` → `foo.test.ts`.
- Mock at the boundary (HTTP, DB, FS). Never mock internals.
- `describe` per module, `it` per behavior (not implementation).

## Tooling
- Biome preferred (lint + format). ESLint + Prettier as fallback.
- `npm:` / `pnpm:` workspaces for monorepos.
- Validate env vars at startup with zod: `z.string().min(1).parse(process.env.X)`.
