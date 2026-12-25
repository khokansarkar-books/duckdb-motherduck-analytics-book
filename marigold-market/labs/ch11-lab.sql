-- Chapter 11 hands-on lab: DuckLake: A Lakehouse Built on SQL
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch11-lab.sql
-- or with python ../run_all.py --chapter 11


-- Step 1. Create the lake and load the orders.
-- ------------------------------------------------------------
ATTACH 'ducklake:marigold_lake.ducklake' AS lake (DATA_PATH 'lake_data/');

CREATE TABLE lake.orders AS FROM staging.orders;
SET VARIABLE load_snap = (SELECT max(snapshot_id) FROM lake.snapshots());

FROM lake.snapshots();
FROM ducklake_table_info('lake');


-- Step 2. Insert a few late orders.
-- ------------------------------------------------------------
INSERT INTO lake.orders
SELECT 90000000 + i, 42, DATE '2026-12-31', 25.00 FROM range(5) t(i);

FROM ducklake_table_info('lake');


-- Step 3. Change some rows and travel back.
-- ------------------------------------------------------------
UPDATE lake.orders SET total_amount = total_amount * 1.10
WHERE seller_id = 7 AND order_date >= DATE '2026-12-01';

DELETE FROM lake.orders WHERE order_id >= 90000000;
SET VARIABLE change_snap = (SELECT max(snapshot_id) FROM lake.snapshots());

SELECT sum(total_amount) FROM lake.orders WHERE seller_id = 7;
SELECT sum(total_amount) FROM lake.orders AT (VERSION => getvariable('load_snap')) WHERE seller_id = 7;


-- Step 4. Read the change feed.
-- ------------------------------------------------------------
SELECT change_type, count(*)
FROM ducklake_table_changes('lake', 'main', 'orders',
                            getvariable('load_snap') + 1, getvariable('change_snap'))   -- ERRATA: + 1, the range includes its start
GROUP BY ALL;


-- Step 5. Make the small-files problem, then fix it.
-- ------------------------------------------------------------
CREATE TABLE lake.order_events (order_id BIGINT, event VARCHAR, event_at TIMESTAMP);
CALL lake.set_option('data_inlining_row_limit', 0, table_name => 'order_events');

-- The book says: run this statement 20 times. Here it is, 20 times.
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;
INSERT INTO lake.order_events
SELECT order_id, 'viewed', now() FROM staging.orders USING SAMPLE 1000 ROWS;

CALL lake.set_option('data_inlining_row_limit', 10, table_name => 'order_events');
INSERT INTO lake.order_events SELECT order_id, 'shared', now() FROM staging.orders LIMIT 5;

SELECT table_name, file_count FROM ducklake_table_info('lake') WHERE table_name = 'order_events';
SELECT count(*) FROM lake.order_events;   -- 20,005

CALL ducklake_flush_inlined_data('lake', table_name => 'order_events');
CALL ducklake_merge_adjacent_files('lake');
SELECT table_name, file_count FROM ducklake_table_info('lake') WHERE table_name = 'order_events';


-- Step 6. Expire and clean up.
-- ------------------------------------------------------------
CALL ducklake_expire_snapshots('lake', older_than => now());
CALL ducklake_cleanup_old_files('lake', dry_run => true, cleanup_all => true);
CALL ducklake_cleanup_old_files('lake', cleanup_all => true);

