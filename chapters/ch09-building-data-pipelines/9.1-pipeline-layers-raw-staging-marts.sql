-- Mastering DuckDB and MotherDuck, Section 9.1 Pipeline layers: raw, staging and marts
-- Listing 1 of 1 in this section, as printed in the book.

CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS marts;

CREATE OR REPLACE VIEW raw.orders AS
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true);
