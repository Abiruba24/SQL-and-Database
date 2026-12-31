using Microsoft.AspNetCore.Mvc;

namespace BookApi.Controllers;

[ApiController]
[Route("api/[controller]")]
public class BooksController : ControllerBase
{
    private static readonly List<Book> Books =
    [
        new() { Id = 1, Title = "C# Basics", Author = "Asha" },
        new() { Id = 2, Title = "Learning SQL", Author = "Bala" }
    ];

    [HttpGet]
    public ActionResult<IEnumerable<Book>> GetAll() => Ok(Books);

    [HttpGet("{id:int}")]
    public ActionResult<Book> GetById(int id)
    {
        var book = Books.FirstOrDefault(x => x.Id == id);
        return book is null ? NotFound() : Ok(book);
    }

    [HttpPost]
    public ActionResult<Book> Create(CreateBookRequest request)
    {
        var book = new Book { Id = Books.Max(x => x.Id) + 1, Title = request.Title, Author = request.Author };
        Books.Add(book);
        return CreatedAtAction(nameof(GetById), new { id = book.Id }, book);
    }

    [HttpPut("{id:int}")]
    public IActionResult Update(int id, CreateBookRequest request)
    {
        var book = Books.FirstOrDefault(x => x.Id == id);
        if (book is null) return NotFound();
        book.Title = request.Title;
        book.Author = request.Author;
        return NoContent();
    }

    [HttpDelete("{id:int}")]
    public IActionResult Delete(int id)
    {
        var book = Books.FirstOrDefault(x => x.Id == id);
        if (book is null) return NotFound();
        Books.Remove(book);
        return NoContent();
    }
}

public class CreateBookRequest
{
    [System.ComponentModel.DataAnnotations.Required]
    [System.ComponentModel.DataAnnotations.StringLength(100, MinimumLength = 2)]
    public string Title { get; set; } = "";

    [System.ComponentModel.DataAnnotations.Required]
    [System.ComponentModel.DataAnnotations.StringLength(80, MinimumLength = 2)]
    public string Author { get; set; } = "";
}

public class Book
{
    public int Id { get; set; }
    public string Title { get; set; } = "";
    public string Author { get; set; } = "";
}
