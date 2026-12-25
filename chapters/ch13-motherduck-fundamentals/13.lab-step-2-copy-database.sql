-- Mastering DuckDB and MotherDuck, Section 13 Hands-on lab
-- Listing 2 of 5 in this lab, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

-- duckdb marigold.duckdb
ATTACH 'md:';
CREATE DATABASE marigold_cloud FROM marigold;
USE marigold_cloud;
SHOW ALL TABLES;
SELECT count(*) FROM staging.orders;
