-- Mastering DuckDB and MotherDuck, Section 6 Hands-on lab
-- Listing 3 of 6 in this lab, as printed in the book.

SELECT DISTINCT filename
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true, filename = true)
WHERE year = 2026 AND month = 12;
