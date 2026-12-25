-- Mastering DuckDB and MotherDuck, Section 14.5 Snapshots, point-in-time restore and UNDROP
-- Listing 1 of 5 in this section, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

ALTER DATABASE marigold_cloud SET SNAPSHOT_RETENTION_DAYS = 14;
