# Lab 08 – Global errors, Swagger/OpenAPI and JWT awareness

## Part A – Global exception handling
Create a Web API and add exception-handling middleware using `UseExceptionHandler`. Return ProblemDetails for unexpected errors.
## Part B – Swagger
Add OpenAPI/Swagger generation and test the endpoints from the Swagger UI.
## Part C – JWT practice
Study the authentication vs authorization distinction. Add JWT bearer authentication, protect an endpoint with `[Authorize]`, and restrict an admin endpoint with `[Authorize(Roles = "Admin")]`.
Store the signing key in User Secrets or an environment variable, never in source control.
