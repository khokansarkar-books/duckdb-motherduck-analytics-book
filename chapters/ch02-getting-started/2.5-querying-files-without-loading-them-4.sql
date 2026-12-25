-- Mastering DuckDB and MotherDuck, Section 2.5 Querying files without loading them
-- Listing 4 of 5 in this section, as printed in the book.

CREATE TABLE orders AS FROM 'orders.parquet';
