# استرجاع الكورس بعد الفورمات

الفولدر ده اتعمل من النسخ اللي كانت محفوظة عند Claude.

## اللي ضاع ومحتاج يتعمل تاني
- **فولدرات `Migrations`** في الدرس 3 و 4 بتوع EF Core. اعملهم من جديد:
  ```powershell
  cd 05-EFCore\exercises\Lesson03-Migrations\Lesson03-Migrations
  dotnet ef migrations add InitialCreate
  dotnet ef database update

  cd ..\..\Lesson04-Relationships\Lesson04-Relationships
  dotnet ef migrations add InitialCreate
  dotnet ef database update
  ```
- **الـ Databases:**
  - `Practice`: شغّل `04-SQL\exercises\lesson02-first-query.sql` وبعدين `lesson03-setup.sql` في SSMS.
  - `Library04Db`: بعد الـ Migrations اللي فوق، شغّل `05-EFCore\exercises\Lesson06-Loading\seed-library04.sql`.
