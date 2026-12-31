var builder = WebApplication.CreateBuilder(args);
builder.Services.AddScoped<IMessageService, MessageService>();

var app = builder.Build();

app.MapGet("/api/message", (IMessageService service) => Results.Ok(service.GetMessage()));
app.MapGet("/api/message/{name}", (string name, IMessageService service) =>
    Results.Ok(service.GetPersonalMessage(name)));

app.Run();

public interface IMessageService
{
    string GetMessage();
    string GetPersonalMessage(string name);
}

public class MessageService : IMessageService
{
    public string GetMessage() => "Welcome to ASP.NET Core!";
    public string GetPersonalMessage(string name) => $"Hello, {name}!";
}
