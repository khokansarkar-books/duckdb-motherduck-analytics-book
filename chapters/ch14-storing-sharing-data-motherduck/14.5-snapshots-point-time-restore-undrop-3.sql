-- Mastering DuckDB and MotherDuck, Section 14.5 Snapshots, point-in-time restore and UNDROP
-- Listing 3 of 5 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

CREATE DATABASE marigold_check FROM marigold_cloud (SNAPSHOT_NAME 'before_price_fix');
