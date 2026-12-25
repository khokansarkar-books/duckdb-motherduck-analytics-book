-- Mastering DuckDB and MotherDuck, Section 20.2 Threads, memory and spilling
-- Listing 1 of 1 in this section, as printed in the book.

SET threads = 8;
SET memory_limit = '12GB';
SET temp_directory = '/fast-ssd/duckdb_tmp/';
SET max_temp_directory_size = '200GB';
