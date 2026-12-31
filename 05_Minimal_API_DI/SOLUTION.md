# Lab 05 – Run and test

```powershell
cd MessageApi
dotnet restore
dotnet run
```
Use the URL printed in the terminal, then browse to `/api/message` and `/api/message/Ruby`.
`AddScoped` creates one service instance per request scope. Minimal APIs map routes directly in Program.cs.
