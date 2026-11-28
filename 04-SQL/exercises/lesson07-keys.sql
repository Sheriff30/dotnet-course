-- =============================================
-- الدرس 7: تمرين Keys و Normalization
-- =============================================

USE Practice;
GO

-- لو عايز تعيد التمرين من الأول، شغّل السطور دي الأول (الترتيب مهم)
DROP TABLE IF EXISTS ProductTags;
DROP TABLE IF EXISTS Tags;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Categories;
GO

-- 1. الجدول ده متصمم غلط. قسّمه لجداول صح (اكتب إجابتك في كومنت: الجداول وأعمدتها والـ Keys)
--
--  | OrderId | CustomerName | CustomerPhone | Products                  | OrderDate  |
--  |---------|--------------|---------------|---------------------------|------------|
--  | 1       | Sherif       | 0100000       | iPhone, AirPods           | 2026-11-01 |
--  | 2       | Sherif       | 0100000       | Charger                   | 2026-11-05 |
--  | 3       | Mona         | 0111111       | Galaxy S25, Charger, Case | 2026-11-06 |
--
-- إجابتك:
-- Customers:  Id (PK), Name, Phone
-- Products:   Id (PK), Name
-- Orders:     Id (PK), CustomerId (FK → Customers), OrderDate
-- OrderItems: OrderId (FK → Orders), ProductId (FK → Products), Quantity
--             PK = (OrderId, ProductId)


-- 2. اعمل جدول Categories:
--    Id (Primary Key، بيزيد لوحده) | Name (نص لحد 50 حرف، مش فاضي، مش بيتكرر)
CREATE TABLE  Categories (
    Id  INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE
)

SELECT * FROM Categories

-- 3. اعمل جدول Products:
--    Id (Primary Key، بيزيد لوحده)
--    Name (نص لحد 100 حرف، مش فاضي)
--    Price (فلوس، مش فاضي، لازم أكبر من 0)
--    Stock (رقم صحيح، الافتراضي 0)
--    CategoryId (Foreign Key على Categories)
--    CreatedAt (تاريخ ووقت، الافتراضي دلوقتي)
CREATE TABLE Products (
     Id  INT IDENTITY(1,1) PRIMARY KEY,
     Name NVARCHAR(50) NOT NULL ,
     Price DECIMAL(10,2) NOT NULL CHECK (PRICE > 0),
     Stock INT NOT NULL DEFAULT 0,
     CategoryId INT NOT NULL FOREIGN KEY REFERENCES Categories(Id),
CreatedAt DATETIME2 NOT NULL DEFAULT SYSDATETIME()

)

SELECT * FROM Products


-- 4. ضيف 2 Categories و 3 Products
--    وبعدين جرّب تضيف منتج سعره -5، ومنتج CategoryId بتاعه 99
--    اكتب في كومنت: كل واحدة طلّعت خطأ ليه؟
INSERT INTO Categories (Name) VALUES
('Phones'),
('Accessories');
SELECT * FROM Categories;
INSERT INTO Products (Name, Price, Stock, CategoryId) VALUES
('iPhone 16',  45000, 10, 1),
('Galaxy S25', 38000, 5,  1),
('AirPods',    9000,  20, 2);
SELECT * FROM Products;

INSERT INTO Products (Name, Price, CategoryId) VALUES ('Broken Item', -5, 1);
INSERT INTO Products (Name, Price, CategoryId) VALUES ('Ghost Item', 100, 99);

-- السعر -5 رفض بسبب الـ CHECK: السعر لازم يبقى أكبر من 0
-- الـ CategoryId 99 رفض بسبب الـ FOREIGN KEY: مفيش Category رقمها 99

-- 5. المنتج ممكن يبقى ليه أكتر من Tag (زي "جديد" و"عرض")، والـ Tag ممكن يبقى على أكتر من منتج
--    اعمل جدول Tags (Id و Name)، والجدول اللي يربطهم ببعض

CREATE TABLE Tags (
    Id   INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE ProductTags (
    ProductId INT NOT NULL FOREIGN KEY REFERENCES Products(Id),
    TagId     INT NOT NULL FOREIGN KEY REFERENCES Tags(Id),
    PRIMARY KEY (ProductId, TagId)
);

INSERT INTO Tags (Name) VALUES ('New'), ('Sale');

INSERT INTO ProductTags (ProductId, TagId) VALUES
(1, 1),   -- iPhone ← New
(1, 2),   -- iPhone ← Sale
(3, 2);   -- AirPods ← Sale
SELECT * FROM ProductTags

SELECT p.Name AS Product, t.Name AS Tag
FROM ProductTags pt
JOIN Products p ON pt.ProductId = p.Id
JOIN Tags t     ON pt.TagId = t.Id;

SELECT p.Name AS Product,
       STRING_AGG(t.Name, ', ') AS Tags
FROM ProductTags pt
JOIN Products p ON pt.ProductId = p.Id
JOIN Tags t     ON pt.TagId = t.Id
GROUP BY p.Name;
