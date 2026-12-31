# Lab 06 – Test endpoints

Run `dotnet run` and use Swagger or Postman:
- GET `/api/books`
- GET `/api/books/1`
- POST `/api/books` with JSON `{ "title": "ASP.NET Core", "author": "Ruby" }`
- PUT `/api/books/1` with the same request shape
- DELETE `/api/books/1`

Expected status codes: 200 OK, 201 Created, 204 No Content, 400 Bad Request (automatic model validation), 404 Not Found.
The sample stores data in memory; restarting the app resets it.
