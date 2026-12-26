-- Chapter 12 hands-on lab: Iceberg, Delta and the Open Lakehouse
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch12-lab.sql
-- or with python ../run_all.py --chapter 12


-- Part A, step 1. Write a Delta table.
-- ------------------------------------------------------------
-- ERRATA: COPY ... (FORMAT delta) does not autoload the delta extension, so load it first.
INSTALL delta;
LOAD delta;

COPY (FROM marts.fct_daily_sales WHERE order_date < DATE '2026-12-01')
TO 'delta_daily_sales' (FORMAT delta);

SELECT count(*), max(order_date) FROM delta_scan('delta_daily_sales');


-- Part A, step 2. Append December.
-- ------------------------------------------------------------
ATTACH 'delta_daily_sales' AS delta_daily_sales (TYPE delta);

INSERT INTO delta_daily_sales
FROM marts.fct_daily_sales WHERE order_date >= DATE '2026-12-01';

SELECT max(order_date) FROM delta_scan('delta_daily_sales');


-- Part A, step 3. Try an update.
-- ------------------------------------------------------------
UPDATE delta_daily_sales SET revenue = 0 WHERE seller_id = 1;   -- fails: DuckDB does not update Delta tables  (expect-error)

-- Part B needs an Iceberg REST catalog: see ../cloud/ch12-lab-part-b-iceberg-catalog.sql
