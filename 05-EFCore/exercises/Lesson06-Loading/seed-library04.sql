-- =============================================
-- بيانات للتجربة لـ Library04Db
-- شغّل الملف كله مرة واحدة (F5)
-- بيمسح كل البيانات القديمة ويحط بيانات جديدة
-- =============================================

USE Library04Db;
GO

-- 1. امسح كل البيانات (الترتيب مهم بسبب الـ Foreign Keys)
DELETE FROM BookTag;
DELETE FROM Borrowings;
DELETE FROM Books;
DELETE FROM Tags;
DELETE FROM Members;
DELETE FROM Categories;

-- 2. رجّع الـ IDENTITY يبدأ من 1 تاني
DBCC CHECKIDENT ('Borrowings', RESEED, 0);
DBCC CHECKIDENT ('Books', RESEED, 0);
DBCC CHECKIDENT ('Tags', RESEED, 0);
DBCC CHECKIDENT ('Members', RESEED, 0);
DBCC CHECKIDENT ('Categories', RESEED, 0);
GO

-- 3. Categories (Id: 1 لـ 4)
INSERT INTO Categories (Name) VALUES
('Programming'),   -- 1
('Novel'),         -- 2
('Self-Help'),     -- 3
('History');       -- 4 (مفيهاش كتب، عشان تجرب LEFT JOIN)

-- 4. Books (Id: 1 لـ 10)
INSERT INTO Books (Title, Price, CategoryId) VALUES
('Clean Code',               850, 1),   -- 1
('Refactoring',              900, 1),   -- 2
('C# in Depth',              950, 1),   -- 3
('Design Patterns',         1100, 1),   -- 4
('1984',                     280, 2),   -- 5
('Animal Farm',              150, 2),   -- 6
('The Alchemist',            250, 2),   -- 7
('The Little Prince',        120, 2),   -- 8
('Atomic Habits',            350, 3),   -- 9
('Deep Work',                330, 3);   -- 10

-- 5. Members (Id: 1 لـ 6)
INSERT INTO Members (FullName) VALUES
('Sherif Fouad'),    -- 1
('Mona Ali'),        -- 2
('Ahmed Hassan'),    -- 3
('Sara Mahmoud'),    -- 4
('Youssef Adel'),    -- 5
('Nour Ibrahim');    -- 6 (عمرها ما استعارت حاجة)

-- 6. Tags (Id: 1 لـ 3)
INSERT INTO Tags (Name) VALUES
('New'),          -- 1
('Sale'),         -- 2
('Best Seller');  -- 3

-- 7. BookTag: ربط الكتب بالـ Tags
INSERT INTO BookTag (BooksId, TagsId) VALUES
(1, 1), (1, 3),   -- Clean Code: New, Best Seller
(3, 1),           -- C# in Depth: New
(5, 2), (5, 3),   -- 1984: Sale, Best Seller
(6, 2),           -- Animal Farm: Sale
(9, 3);           -- Atomic Habits: Best Seller

-- 8. Borrowings (ReturnDate = NULL يعني لسه مرجعش)
INSERT INTO Borrowings (BookId, MemberId, BorrowDate, ReturnDate) VALUES
(1,  1, '2026-09-01', '2026-09-15'),   -- Sherif: Clean Code (رجّعه)
(5,  1, '2026-10-20', NULL),           -- Sherif: 1984 (معاه)
(4,  1, '2026-11-15', NULL),           -- Sherif: Design Patterns (معاه)
(9,  2, '2026-08-10', '2026-08-25'),   -- Mona: Atomic Habits
(2,  2, '2026-11-10', NULL),           -- Mona: Refactoring (معاها)
(7,  3, '2026-07-01', '2026-07-10'),   -- Ahmed: The Alchemist
(1,  3, '2026-10-01', '2026-10-12'),   -- Ahmed: Clean Code
(10, 4, '2026-11-01', NULL),           -- Sara: Deep Work (معاها)
(5,  4, '2026-06-05', '2026-06-30'),   -- Sara: 1984
(1,  5, '2026-11-18', NULL);           -- Youssef: Clean Code (معاه)
GO

-- 9. اتأكد
SELECT 'Categories' AS TableName, COUNT(*) AS Rows FROM Categories
UNION ALL SELECT 'Books', COUNT(*) FROM Books
UNION ALL SELECT 'Members', COUNT(*) FROM Members
UNION ALL SELECT 'Tags', COUNT(*) FROM Tags
UNION ALL SELECT 'BookTag', COUNT(*) FROM BookTag
UNION ALL SELECT 'Borrowings', COUNT(*) FROM Borrowings;
