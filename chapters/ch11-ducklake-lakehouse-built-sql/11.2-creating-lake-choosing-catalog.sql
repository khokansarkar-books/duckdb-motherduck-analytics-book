-- Mastering DuckDB and MotherDuck, Section 11.2 Creating a lake and choosing a catalog
-- Listing 1 of 1 in this section, as printed in the book.
-- Needs: the ducklake extension.

ATTACH 'ducklake:marigold_lake.ducklake' AS lake (DATA_PATH 'lake_data/');
USE lake;

CREATE TABLE orders AS
FROM marigold.staging.orders;      -- the Chapter 9 staging table
