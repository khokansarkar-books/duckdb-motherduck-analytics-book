-- Mastering DuckDB and MotherDuck, Section 11.3 Snapshots, time travel and change feeds
-- Listing 2 of 4 in this section, as printed in the book.

BEGIN;
CALL lake.set_commit_message('nightly-pipeline', 'Load orders for 2026-12-11');
INSERT INTO lake.orders FROM marigold.staging.orders WHERE order_date = DATE '2026-12-11';
COMMIT;
