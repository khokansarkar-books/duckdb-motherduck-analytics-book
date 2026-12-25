-- Mastering DuckDB and MotherDuck, Section 7.1 Attaching PostgreSQL, MySQL and SQLite
-- Listing 2 of 3 in this section, as printed in the book.

SELECT count(*) FROM pg.public.inventory;
SELECT * FROM shop.products LIMIT 5;      -- SQLite has one schema, so it can be left out
SHOW ALL TABLES;                            -- every table in every attached database
USE pg;                                     -- make pg the default for unqualified names
