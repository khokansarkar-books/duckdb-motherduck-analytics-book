-- Mastering DuckDB and MotherDuck, Section 9 Hands-on lab
-- Listing 1 of 8 in this lab, as printed in the book.

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS marts;

CREATE OR REPLACE VIEW raw.orders AS
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true);

CREATE OR REPLACE VIEW raw.sellers AS FROM main.sellers;
