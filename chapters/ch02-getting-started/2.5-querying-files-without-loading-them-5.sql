-- Mastering DuckDB and MotherDuck, Section 2.5 Querying files without loading them
-- Listing 5 of 5 in this section, as printed in the book.

CREATE VIEW orders_v AS FROM 'orders.parquet';
