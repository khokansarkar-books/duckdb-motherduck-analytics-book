-- Mastering DuckDB and MotherDuck, Section 11.4 Schema changes, partitioning and table options
-- Listing 1 of 2 in this section, as printed in the book.

ALTER TABLE lake.orders ADD COLUMN channel VARCHAR DEFAULT 'web';
ALTER TABLE lake.orders RENAME COLUMN total_amount TO amount;
