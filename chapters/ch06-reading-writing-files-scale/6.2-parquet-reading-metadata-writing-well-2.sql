-- Mastering DuckDB and MotherDuck, Section 6.2 Parquet: reading metadata and writing well
-- Listing 2 of 2 in this section, as printed in the book.

COPY (FROM orders_tbl ORDER BY order_date)
TO 'orders_2026.parquet'
(FORMAT parquet,
 COMPRESSION zstd,
 ROW_GROUP_SIZE 122880);
