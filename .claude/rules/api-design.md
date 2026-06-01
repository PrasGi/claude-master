---
paths:
  - "**/routes/**"
  - "**/controllers/**"
  - "**/handlers/**"
  - "**/api/**"
  - "**/endpoints/**"
  - "**/resolvers/**"
  - "**/graphql/**"
  - "**/*.proto"
---

# API design rules

## REST
- Resources: nouns, plural (`/users`, `/orders`). Actions as sub-resources (`/orders/123/cancel`).
- HTTP methods: GET=read, POST=create, PUT=replace, PATCH=partial, DELETE=remove.
  Never GET for mutations, never POST when PUT/PATCH fits.
- Status codes — use precisely:
  - 200 OK, 201 Created (include Location header), 204 No Content
  - 400 Bad Request, 401 Unauthorized (not authenticated), 403 Forbidden (authenticated, no permission)
  - 404 Not Found, 409 Conflict, 410 Gone (permanent), 422 Unprocessable Entity (validation)
  - 429 Too Many Requests (include Retry-After), 500 Internal Server Error
- Error format (always consistent):
  ```json
  { "error": { "code": "USER_NOT_FOUND", "message": "...", "details": [...] } }
  ```
- Versioning: `/api/v1/` in URL for public APIs. Never in headers alone.
- Pagination: cursor-based for large/live datasets, offset-based only for small stable sets.
  Always include `nextCursor` or `nextPage` + `total` in paginated responses.

## GraphQL (when applicable)
- Schema-first development. Schema is the contract.
- Pagination: Relay cursor spec for all connections.
- No N+1: DataLoader for all relation resolvers.
- Error handling: `errors` array in response + custom error codes.
- Persisted queries for production clients.
- Depth limiting + complexity limits to prevent abuse.
- Never expose internal error details in production.

## gRPC (when applicable)
- Proto files are the contract — version them alongside code.
- Use `google.protobuf.FieldMask` for partial updates.
- Deadlines: always propagate context deadlines. Never ignore them.
- Interceptors for auth, logging, metrics — not in handler code.

## Validation
- Validate and reject at the boundary. Never pass raw request data into domain layer.
- Return 422 with field-level errors for validation failures:
  ```json
  { "error": { "code": "VALIDATION_ERROR", "fields": { "email": "Invalid format" } } }
  ```

## Security
- Rate limiting on every public endpoint. Flag if missing.
- Authentication: JWT validation on every protected endpoint.
- CORS: explicit allowlist. Never `*` in production.
- Request size limits. Flag unbounded file upload endpoints.
- Input sanitization for any value that reaches DB, logs, or external systems.

## Documentation
- OpenAPI 3.1 spec must stay in sync with implementation.
- Every endpoint: description, request schema, all possible response schemas (including errors).
- Update spec in the same PR as the endpoint change.

## Rate limiting headers
Always return when rate limiting is active:
- `X-RateLimit-Limit`, `X-RateLimit-Remaining`, `X-RateLimit-Reset`
- `Retry-After` on 429 responses.
