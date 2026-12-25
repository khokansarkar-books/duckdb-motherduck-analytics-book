-- Mastering DuckDB and MotherDuck, Section 6.4 Many files: globs, hive partitioning and partitioned writes
-- Listing 3 of 4 in this section, as printed in the book.

COPY (
    SELECT *, year(order_date) AS year, month(order_date) AS month
    FROM orders_tbl
)
TO 'orders'
(FORMAT parquet, PARTITION_BY (year, month), OVERWRITE_OR_IGNORE);
