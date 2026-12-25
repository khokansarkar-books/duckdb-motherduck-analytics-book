-- Mastering DuckDB and MotherDuck, Section 6.4 Many files: globs, hive partitioning and partitioned writes
-- Listing 1 of 4 in this section, as printed in the book.

FROM 'exports/orders_2026-*.parquet';             -- * matches any characters
FROM 'exports/**/*.parquet';                       -- ** matches folders at any depth
FROM read_csv(['nov.csv', 'dec.csv']);              -- an explicit list
