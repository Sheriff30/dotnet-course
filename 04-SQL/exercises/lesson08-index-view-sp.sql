-- =============================================
-- الدرس 8: تمرين Indexes و Views و Stored Procedures
-- (على جداول المكتبة: Books و Members و Borrowings)
-- =============================================

USE Practice;
GO

-- 1. اعمل Index على عمود Genre في Books، و Index على عمود MemberId في Borrowings


-- 2. اعمل View اسمها vw_BorrowingReport فيها: اسم العضو، عنوان الكتاب، تاريخ الاستعارة، تاريخ الرجوع
--    وبعدين استخدمها: هات منها الاستعارات اللي لسه مرجعتش


-- 3. اعمل View اسمها vw_GenreStats فيها: النوع، عدد الكتب، متوسط السعر


-- 4. اعمل Stored Procedure اسمها sp_GetMemberBorrowings
--    بتاخد @MemberId، وترجّع عناوين الكتب اللي العضو ده استعارها وتواريخها
--    وبعدين شغّلها للعضو رقم 1


-- ⭐ 5. اعمل Stored Procedure اسمها sp_BorrowBook بتاخد @BookId و @MemberId:
--    - لو الكتاب مفيش منه نسخ (AvailableCopies = 0) ← اطبع 'No copies available'
--    - غير كده ← سجّل استعارة بتاريخ النهارده، وقلّل AvailableCopies بواحد
--    جرّبها على الكتاب رقم 3 (مفيش نسخ) والكتاب رقم 4 (فيه نسخ)

