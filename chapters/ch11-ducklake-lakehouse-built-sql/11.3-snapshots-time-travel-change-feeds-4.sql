-- Mastering DuckDB and MotherDuck, Section 11.3 Snapshots, time travel and change feeds
-- Listing 4 of 4 in this section, as printed in the book.
-- Needs: the ducklake extension.

FROM ducklake_table_changes('lake', 'main', 'orders', 2, 5);
