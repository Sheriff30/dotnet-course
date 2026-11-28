using Microsoft.EntityFrameworkCore;

namespace Lesson06_Loading
{
    internal class Program
    {
        static void Main(string[] args)
        {
            using var db = new LibraryContext();
            // SeedData.Seed(db);

            // 🔍 جرّب الأول: الـ Category هتطلع null
            var book = db.Books.First();
            //  Console.WriteLine($"{book.Title} - Category is null? {book.Category == null}");

            // ✍️ التمرين

            // 1. اطبع كل كتاب ومعاه اسم الـ Category بتاعته (Include)

            var books = db.Books.Include(b => b.Category).ToList();

            foreach (var b in books)
            {

                Console.WriteLine($"{b.Title} - {b.Category.Name}");

            }
            // 2. اطبع كل Category وتحتها أسامي الكتب اللي فيها

            var categories = db.Categories.Include(c => c.Books).ToList();
            foreach (var c in categories)
            {
                Console.WriteLine(c.Name);
                Console.WriteLine("books title");

                foreach (var b in c.Books)
                {
                    Console.WriteLine(b.Title);
                }
            }
            // 3. اطبع كل عضو، وتحته عناوين الكتب اللي استعارها (Include + ThenInclude)
            var members = db.Members.Include(m => m.Borrowings).ThenInclude(br => br.Book).ToList();

            foreach (var m in members)
            {
                Console.WriteLine(m.FullName);
                Console.WriteLine("books title");

                if (m.Borrowings.Count == 0)
                {
                    Console.WriteLine("No books");
                }
                foreach (var b in m.Borrowings)
                {

                    Console.WriteLine(b.Book.Title);
                }

            }
            // 4. هات الكتاب رقم 1 من غير Include، وبعدين حمّل الـ Tags بتاعته بـ Explicit Loading، واطبعها
            db.Entry(book).Collection(b => b.Tags).Load();
            var tags = book.Tags;

            foreach (var item in tags)
            {
                Console.WriteLine(item.Name);
            }

            // 5. بـ Select (من غير Include): اطبع لكل كتاب: العنوان، واسم الـ Category، وعدد مرات استعارته
            var result = db.Books.Select(b => new
            {
                b.Title,
                CategoryName = b.Category.Name,
                BorrowCount = b.Borrowings.Count
            }).ToList();

            foreach (var item in result)
            {
                Console.WriteLine($"{item.Title} | {item.CategoryName} | {item.BorrowCount}");

            }
        }
    }
}
