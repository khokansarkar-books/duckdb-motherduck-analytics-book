-- Mastering DuckDB and MotherDuck, Section 7.2 Querying across databases
-- Listing 4 of 4 in this section, as printed in the book.

CREATE OR REPLACE TABLE inventory AS FROM pg.public.inventory;
