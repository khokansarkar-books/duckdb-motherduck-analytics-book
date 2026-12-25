-- Mastering DuckDB and MotherDuck, Section 6 Hands-on lab
-- Listing 2 of 6 in this lab, as printed in the book.

SELECT file FROM glob('orders_lake/**/*.parquet') ORDER BY file;
