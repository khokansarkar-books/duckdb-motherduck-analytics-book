-- Mastering DuckDB and MotherDuck, Section 6.4 Many files: globs, hive partitioning and partitioned writes
-- Listing 4 of 4 in this section, as printed in the book.

COPY orders_by_year TO 'orders'
(FORMAT parquet,
 PARTITION_BY (year),
 PARTITION_PATH CASE WHEN year < 2025 THEN 'archive/' || year
                     ELSE 'recent/' || year END);
