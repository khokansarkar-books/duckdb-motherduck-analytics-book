-- Mastering DuckDB and MotherDuck, Section 2.5 Querying files without loading them
-- Listing 3 of 5 in this section, as printed in the book.

DESCRIBE FROM 'orders.parquet';
SUMMARIZE FROM 'orders.parquet';
