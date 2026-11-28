namespace Lesson06_Loading
{
    // بيضيف بيانات للتجربة، بس لو الـ Database فاضية
    public static class SeedData
    {
        public static void Seed(LibraryContext db)
        {
            if (db.Categories.Any())
            {
                return;
            }

            var programming = new Category { Name = "Programming" };
            var novel = new Category { Name = "Novel" };

            var newTag = new Tag { Name = "New" };
            var saleTag = new Tag { Name = "Sale" };

            var cleanCode = new Book { Title = "Clean Code", Price = 850, Category = programming, Tags = new List<Tag> { newTag, saleTag } };
            var refactoring = new Book { Title = "Refactoring", Price = 900, Category = programming };
            var csharp = new Book { Title = "C# in Depth", Price = 950, Category = programming, Tags = new List<Tag> { newTag } };
            var book1984 = new Book { Title = "1984", Price = 280, Category = novel, Tags = new List<Tag> { saleTag } };
            var animalFarm = new Book { Title = "Animal Farm", Price = 150, Category = novel };

            var sherif = new Member { FullName = "Sherif Fouad" };
            var mona = new Member { FullName = "Mona Ali" };
            var ahmed = new Member { FullName = "Ahmed Hassan" };

            db.AddRange(cleanCode, refactoring, csharp, book1984, animalFarm, ahmed);

            db.Borrowings.AddRange(
                new Borrowing { Book = cleanCode, Member = sherif, BorrowDate = new DateTime(2026, 9, 1), ReturnDate = new DateTime(2026, 9, 15) },
                new Borrowing { Book = book1984, Member = sherif, BorrowDate = new DateTime(2026, 11, 1) },
                new Borrowing { Book = refactoring, Member = mona, BorrowDate = new DateTime(2026, 11, 10) }
            );

            db.SaveChanges();
            Console.WriteLine("✅ Seed data added");
        }
    }
}
