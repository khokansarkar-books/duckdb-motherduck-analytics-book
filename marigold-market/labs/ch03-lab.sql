-- Chapter 3 hands-on lab: How DuckDB Works Inside
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch03-lab.sql
-- or with python ../run_all.py --chapter 3


-- Step 1. Open the database and check its storage version.
-- ------------------------------------------------------------
-- (shell) $ duckdb marigold.duckdb

SELECT database_name, tags
FROM duckdb_databases()
WHERE database_name = 'marigold';


-- Step 2. Load the orders twice: once sorted by date, once shuffled.
-- ------------------------------------------------------------
CREATE TABLE orders_tbl AS
FROM 'orders.parquet'
ORDER BY order_date;

CREATE TABLE orders_shuffled AS
FROM 'orders.parquet'
ORDER BY random();


-- Step 3. See how DuckDB stored and compressed them.
-- ------------------------------------------------------------
SELECT column_name,
       compression,
       count(*) AS segments
FROM pragma_storage_info('orders_tbl')
GROUP BY ALL
ORDER BY column_name, compression;


-- Step 4. Watch zone maps skip data.
-- ------------------------------------------------------------
.timer on
SELECT count(*), sum(total_amount)
FROM orders_tbl
WHERE order_date = DATE '2026-11-15';

SELECT count(*), sum(total_amount)
FROM orders_shuffled
WHERE order_date = DATE '2026-11-15';


-- Step 5. Use a transaction.
-- ------------------------------------------------------------
BEGIN TRANSACTION;
DELETE FROM orders_tbl WHERE seller_id = 1;
SELECT count(*) FROM orders_tbl;   -- 2,500 fewer rows
ROLLBACK;
SELECT count(*) FROM orders_tbl;   -- back to 1,000,000


-- Step 6. See the WAL and a checkpoint.
-- ------------------------------------------------------------
UPDATE orders_tbl SET total_amount = total_amount + 1 WHERE seller_id = 2;

-- (shell) $ ls -l marigold.duckdb*

