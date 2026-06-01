---
paths:
  - "**/*.java"
  - "**/*.kt"
  - "**/*.kts"
---

# Java / Kotlin rules

## Kotlin (preferred)
- Kotlin-first. Use Java only when interop requires it.
- `val` over `var` everywhere possible. Immutability by default.
- Data classes for value objects. Sealed classes for algebraic types.
- Null safety: never `!!`. Use `?.let`, `?: return`, `requireNotNull`, `checkNotNull`.
- Extension functions over utility classes.
- Coroutines over threads/CompletableFuture. Structured concurrency always.
- `Result<T>` for recoverable errors. `sealed class` for domain errors.
- `inline` functions for higher-order functions that take lambdas.

## Java (when required, 17+)
- Records for immutable value objects.
- Sealed classes for finite type hierarchies.
- Pattern matching in `instanceof` and `switch`.
- `Optional` only at API boundaries — never inside business logic.
- `Stream` API for collection transformations. Avoid loops where Stream is clearer.

## Architecture
- Constructor injection only. Never `@Autowired` on fields.
- Repository pattern: no JPA/Hibernate in service layer.
- `@Transactional` only on service layer methods. Never on repositories.
- Domain model must not depend on Spring or any framework.
- `@Valid` + Bean Validation on all controller request bodies.
- Event-driven for cross-aggregate communication.

## Spring Boot specifics
- `application.yml` over `application.properties`.
- `@ConfigurationProperties` for typed config binding.
- Externalize everything: no hard-coded URLs, credentials, feature flags.
- Actuator + Micrometer for observability.
- `@SpringBootTest` sparingly — prefer unit tests without Spring context.

## Coroutines
- `Dispatchers.IO` for blocking I/O. `Dispatchers.Default` for CPU-bound.
- Never `GlobalScope` — use structured coroutine scope.
- `supervisorScope` for independent child coroutines.
- `Flow` for reactive streams, not RxJava in new code.

## Testing
- JUnit 5 always.
- MockK (Kotlin), Mockito (Java). Prefer MockK for Kotlin — it understands Kotlin idioms.
- Testcontainers for DB and infra dependencies.
- Kotest for expressive assertions in Kotlin.
- `@SpringBootTest` only for full integration tests — keep context load minimal.

## Tooling
- Detekt (Kotlin static analysis).
- SpotBugs / Error Prone (Java).
- Gradle with Kotlin DSL (`build.gradle.kts`).
