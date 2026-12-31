using Microsoft.EntityFrameworkCore;
using System.ComponentModel.DataAnnotations;

var builder = WebApplication.CreateBuilder(args);
builder.Services.AddDbContext<AppDbContext>(o => o.UseSqlite("Data Source=products.db"));
builder.Services.AddControllers();
var app = builder.Build();
app.MapControllers();
app.Run();

public class AppDbContext(DbContextOptions<AppDbContext> options) : DbContext(options)
{
    public DbSet<Category> Categories => Set<Category>();
    public DbSet<Product> Products => Set<Product>();
}

public class Category
{
    public int Id { get; set; }
    [Required, StringLength(60, MinimumLength = 2)]
    public string Name { get; set; } = "";
    public List<Product> Products { get; set; } = [];
}

public class Product
{
    public int Id { get; set; }
    [Required, StringLength(100, MinimumLength = 2)]
    public string Name { get; set; } = "";
    [Range(0.01, 1000000)]
    public decimal Price { get; set; }
    public int CategoryId { get; set; }
    public Category? Category { get; set; }
}
