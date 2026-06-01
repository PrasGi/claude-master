# Write docs skill

## Trigger
Invoked via `/write-docs` or "document this", "write a README for",
"add docstrings", "generate API docs", "write a JSDoc for".

## What this skill does
Generates documentation for code, APIs, or projects. Adapts format
to the target: inline docstrings, README, OpenAPI, ADR, or changelog.

## Modes

### Mode A — Inline docstrings / comments
For: function, class, module documentation.
Auto-detect language and use the correct format:
- TypeScript/JavaScript: JSDoc (`/** */`)
- Python: Google-style docstrings
- Go: godoc (`// FunctionName does...`)
- PHP: PHPDoc (`/** @param ... */`)
- Java/Kotlin: KDoc / Javadoc

Rules:
- Document the WHY and the contract, not the HOW (code shows the how).
- `@param` / `@returns` / `@throws` for public APIs.
- `@example` for non-obvious usage.
- Skip trivial getters/setters.
- Don't restate the function name: `// GetUser gets a user` → useless.

### Mode B — README
Structure:
```markdown
# Project name

One-sentence description.

## Quick start
Minimum steps to get running (install → configure → run).

## Usage
Most common use cases with examples.

## Configuration
Key env vars / config options, their types, defaults.

## Development
Build, test, lint commands. How to run locally.

## Architecture
Brief description of key design decisions.
Link to ADRs if they exist.

## Contributing
PR process, coding standards reference.

## License
```

### Mode C — OpenAPI / API reference
- Generate or update OpenAPI 3.1 spec from existing handlers/routes.
- Every endpoint: summary, description, request schema, all response schemas.
- Include error responses (400, 401, 403, 404, 422, 429, 500).
- Use `$ref` to DRY up repeated schemas.

### Mode D — ADR (Architecture Decision Record)
```markdown
# ADR-NNN: Title

## Status
Proposed | Accepted | Deprecated | Superseded by ADR-XXX

## Context
What situation led to this decision?

## Decision
What was decided?

## Consequences
What are the positive and negative outcomes?

## Alternatives considered
What else was evaluated and why it was rejected.
```

### Mode E — Changelog entry
Conventional Changelog format. Group by: Breaking Changes, Features, Bug Fixes, Performance, Docs.
Pull from git log since last tag: `git log $(git describe --tags --abbrev=0)..HEAD --format="%h %s"`

## Output quality rules
- Docs must be accurate. Read the actual code before writing.
- No copy-paste of parameter names as descriptions.
- Examples must be runnable (verify they make sense).
- Write for the reader, not the writer.
