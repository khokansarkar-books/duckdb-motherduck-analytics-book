-- Mastering DuckDB and MotherDuck, Section 3.5 Memory and the buffer manager
-- Listing 1 of 1 in this section, as printed in the book.

SET memory_limit = '8GB';
SET threads = 4;
SET temp_directory = '/fast_disk/duckdb_tmp';
