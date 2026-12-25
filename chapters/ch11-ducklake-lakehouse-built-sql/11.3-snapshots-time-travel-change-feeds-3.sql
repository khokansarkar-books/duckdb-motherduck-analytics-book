-- Mastering DuckDB and MotherDuck, Section 11.3 Snapshots, time travel and change feeds
-- Listing 3 of 4 in this section, as printed in the book.

SELECT count(*) FROM lake.orders AT (VERSION => 2);
SELECT count(*) FROM lake.orders AT (TIMESTAMP => now() - INTERVAL 1 DAY);
