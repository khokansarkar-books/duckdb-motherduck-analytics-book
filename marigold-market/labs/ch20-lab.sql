-- Chapter 20 hands-on lab: Performance, Cost and Operations
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch20-lab.sql
-- or with python ../run_all.py --chapter 20


-- Step 1. Profile a query.
-- ------------------------------------------------------------
-- The EXPLAIN ANALYZE query from Section 20.1, run locally. Note the slowest operator
-- and how many rows the orders scan produced.
EXPLAIN ANALYZE
SELECT d.country, sum(o.total_amount) AS revenue
FROM staging.orders AS o
JOIN marts.dim_sellers AS d ON d.seller_id = o.seller_id AND d.is_current
WHERE o.order_date >= DATE '2026-10-01'
GROUP BY ALL;


-- Step 2. Watch a spill.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE big AS
SELECT i AS id, i % 5_000_000 AS k, random() AS v FROM range(50_000_000) t(i);

SET memory_limit = '300MB';
SET temp_directory = 'duckdb_tmp/';
.timer on
SELECT k, sum(v) FROM big GROUP BY k ORDER BY 2 DESC LIMIT 5;

RESET memory_limit;
SELECT k, sum(v) FROM big GROUP BY k ORDER BY 2 DESC LIMIT 5;


-- Step 3. Make zone maps work.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE big_sorted AS FROM big ORDER BY k;
EXPLAIN ANALYZE SELECT sum(v) FROM big WHERE k BETWEEN 1000 AND 1100;
EXPLAIN ANALYZE SELECT sum(v) FROM big_sorted WHERE k BETWEEN 1000 AND 1100;

-- Step 4 (MotherDuck costs) and Step 5 (a clone) need MotherDuck: see ../cloud/ch20-lab-motherduck.sql
