-- Mastering DuckDB and MotherDuck, Section 9.2 Incremental loads and slowly changing dimensions
-- Listing 3 of 5 in this section, as printed in the book.

INSERT INTO staging.orders_from_files
SELECT * EXCLUDE (filename)
FROM read_parquet('incoming/*.parquet', filename = true)
WHERE filename NOT IN (SELECT filename FROM staging.loaded_files);
