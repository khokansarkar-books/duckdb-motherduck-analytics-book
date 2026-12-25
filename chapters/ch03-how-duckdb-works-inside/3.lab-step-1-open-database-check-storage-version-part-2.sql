-- Mastering DuckDB and MotherDuck, Section 3 Hands-on lab
-- Listing 2 of 8 in this lab, as printed in the book.

SELECT database_name, tags
FROM duckdb_databases()
WHERE database_name = 'marigold';
