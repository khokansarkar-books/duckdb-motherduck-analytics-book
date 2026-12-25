-- Mastering DuckDB and MotherDuck, Section 6.4 Many files: globs, hive partitioning and partitioned writes
-- Listing 2 of 4 in this section, as printed in the book.

SELECT count(*), sum(total_amount)
FROM read_parquet('orders/*/*/*.parquet', hive_partitioning = true)
WHERE year = 2026 AND month = 12;
