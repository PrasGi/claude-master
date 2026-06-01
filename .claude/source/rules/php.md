---
paths:
  - "**/*.php"
---

# PHP rules

## Style
- PSR-12 standard. Laravel Pint or PHP-CS-Fixer.
- `declare(strict_types=1)` in every file, no exception.
- PHP 8.2+ features: readonly classes, enums, intersection types, fibers, DNF types.
- Explicit return types and parameter types everywhere.
- Named arguments for clarity when >3 params.

## Types & safety
- No `mixed` without a comment justifying why.
- `match` expression over `switch` — exhaustiveness enforced.
- Never `eval()`, never `extract()`, never `$$variable`.
- `readonly` properties for immutable value objects.

## Security
- No raw SQL — Query Builder or Eloquent only.
- Never `echo` or output user input without `htmlspecialchars()` or Blade `{{ }}`.
- CSRF protection on all state-changing requests.
- Mass assignment: always use `$fillable` or `$guarded`. Never `Model::create($request->all())`.
- Rate limiting on auth endpoints.

## Architecture (Laravel)
- Form Requests for all validation — never in controllers.
- Policies + Gates for authorization — never in routes or views.
- Jobs for anything > 200ms response time. Never block HTTP cycle.
- `config()` helper only — never `env()` outside config files.
- Repository pattern for complex query logic.
- Value objects for domain primitives (Money, Email, UserId).
- Events + Listeners for decoupled side effects.

## Testing
- Pest preferred, PHPUnit acceptable.
- Feature tests for HTTP endpoints, Unit tests for domain/service layer.
- `RefreshDatabase` or `LazilyRefreshDatabase` for DB tests.
- Factories always — never seeders in tests.
- Aim >80% coverage on `app/` directory.

## Tooling
- PHPStan level 8+ or Larastan.
- `composer audit` in CI.
- Rector for automated refactoring/upgrades.
