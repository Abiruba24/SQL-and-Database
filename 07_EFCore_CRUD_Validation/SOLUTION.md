# Lab 07 – Setup commands

Install EF CLI if needed:
```powershell
dotnet tool install --global dotnet-ef
```
From `ProductApi`:
```powershell
dotnet restore
dotnet ef migrations add InitialCreate
dotnet ef database update
dotnet run
```
Create a category before adding a product. Example POST category endpoint is a suggested extension:
add a `CategoriesController` with POST and GET actions. Product POST expects a valid existing `CategoryId`.
