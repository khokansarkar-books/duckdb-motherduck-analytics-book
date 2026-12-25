-- Mastering DuckDB and MotherDuck, Section 14 Hands-on lab
-- Listing 1 of 8 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

-- duckdb marigold.duckdb
ATTACH 'md:';
CREATE SCHEMA IF NOT EXISTS marigold_cloud.raw;
CREATE OR REPLACE TABLE marigold_cloud.raw.orders_files AS
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true);

EXPLAIN CREATE OR REPLACE TABLE marigold_cloud.raw.orders_files AS
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true);
