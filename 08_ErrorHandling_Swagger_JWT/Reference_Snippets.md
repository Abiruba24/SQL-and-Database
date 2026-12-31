# Lab 08 – Reference snippets

## ProblemDetails middleware
```csharp
builder.Services.AddProblemDetails();
var app = builder.Build();
app.UseExceptionHandler();
```
For custom exception mapping, configure `UseExceptionHandler` with an `IExceptionHandler` implementation and return a `ProblemDetails` response.

## Swagger (Swashbuckle)
Install a compatible package:
```powershell
dotnet add package Swashbuckle.AspNetCore
```
Register and enable:
```csharp
builder.Services.AddEndpointsApiExplorer();
builder.Services.AddSwaggerGen();

if (app.Environment.IsDevelopment())
{
    app.UseSwagger();
    app.UseSwaggerUI();
}
```

## JWT configuration outline
Install:
```powershell
dotnet add package Microsoft.AspNetCore.Authentication.JwtBearer
```
Register authentication with a signing key read from configuration:
```csharp
builder.Services.AddAuthentication("Bearer")
    .AddJwtBearer("Bearer", options =>
    {
        // Configure TokenValidationParameters using a secret from secure configuration.
        // ValidateIssuer, ValidateAudience, ValidateLifetime and ValidateIssuerSigningKey.
    });
builder.Services.AddAuthorization();
app.UseAuthentication();
app.UseAuthorization();
```
Protect controller actions with `[Authorize]` and `[Authorize(Roles = "Admin")]`.
Do not use a placeholder signing key in a real application; generate a strong random key and store it in User Secrets/environment variables.
