-- Mastering DuckDB and MotherDuck, Section 6 Hands-on lab
-- Listing 1 of 6 in this lab, as printed in the book.

COPY (
    SELECT *, year(order_date) AS year, month(order_date) AS month
    FROM orders_tbl
)
TO 'orders_lake'
(FORMAT parquet,
 COMPRESSION zstd,
 PARTITION_BY (year, month),
 ORDER_BY (order_date),
 OVERWRITE_OR_IGNORE);
