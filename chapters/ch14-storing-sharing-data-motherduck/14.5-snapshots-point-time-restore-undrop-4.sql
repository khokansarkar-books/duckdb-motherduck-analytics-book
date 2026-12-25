-- Mastering DuckDB and MotherDuck, Section 14.5 Snapshots, point-in-time restore and UNDROP
-- Listing 4 of 5 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

ALTER DATABASE marigold_cloud SET SNAPSHOT TO (SNAPSHOT_NAME 'before_price_fix');
