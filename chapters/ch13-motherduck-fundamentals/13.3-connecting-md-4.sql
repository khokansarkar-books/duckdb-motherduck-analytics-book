-- Mastering DuckDB and MotherDuck, Section 13.3 Connecting with md:
-- Listing 4 of 4 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

-- duckdb marigold.duckdb
ATTACH 'md:';
CREATE DATABASE marigold_cloud FROM marigold;
