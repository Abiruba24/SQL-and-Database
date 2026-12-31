# Lab 08 – What to verify

- An unexpected exception produces a structured ProblemDetails response, not a raw stack trace.
- Swagger UI displays endpoint paths, parameters, request bodies and response codes.
- An unauthenticated request to an `[Authorize]` endpoint receives 401.
- An authenticated user without the required role receives 403.
- `UseAuthentication()` is placed before `UseAuthorization()`.
- Signing keys and credentials are not committed to Git.
