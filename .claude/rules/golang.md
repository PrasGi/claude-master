---
paths:
  - "**/*.go"
---

# Go rules

## Style
- `gofmt` + `goimports` always. Non-negotiable.
- Error wrapping: `fmt.Errorf("operation %s: %w", op, err)` — always add context.
- No naked returns in functions > 3 lines.
- Exported symbols must have godoc comments.
- Receivers: value receiver for small structs, pointer receiver for mutation or large structs.

## Errors
- Errors are values — handle at every call site. Never `_` an error silently.
- Sentinel errors: `var ErrNotFound = errors.New("not found")`.
- Custom error types for structured errors: implement `error` interface.
- `errors.Is` / `errors.As` for comparison and unwrapping.

## Concurrency
- Every goroutine needs a clear owner and exit path.
- `errgroup.Group` for fan-out with error propagation.
- `sync.WaitGroup` for fan-out without errors.
- No goroutine leaks — always have a cancellation path via `context.Context`.
- Channel direction in signatures: `chan<-` send-only, `<-chan` receive-only.
- Prefer `sync.Mutex` over channels for protecting shared state.

## Patterns
- `ctx context.Context` is always the first parameter, always named `ctx`.
- No global mutable state. Dependency injection via struct fields.
- Small interfaces: `io.Reader`, `io.Writer` style. >5 methods → question it.
- Table-driven tests: `[]struct{ name, input, want }`.
- Internal packages for encapsulation: `internal/`.

## Project layout
- `cmd/<name>/main.go` — thin entry points, wire deps, handle OS signals.
- `internal/` — private packages.
- `pkg/` — public reusable packages (rarely needed).
- `main.go` should be <50 lines.

## Testing
- Standard `testing` + `testify/require` (fatal on mismatch) + `testify/assert`.
- `go test -race ./...` always. Race detector is non-optional.
- Testcontainers for DB/infra dependencies in integration tests.
- Benchmark with `testing.B` before claiming a performance improvement.

## Tooling
- `golangci-lint` with at minimum: `errcheck`, `govet`, `staticcheck`, `gosec`.
- `govulncheck` in CI.
