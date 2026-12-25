-- Chapter 1 hands-on lab: Why DuckDB and MotherDuck
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch01-lab.sql
-- or with python ../run_all.py --chapter 1


-- Step 1. Install the DuckDB CLI.
-- ------------------------------------------------------------
-- (shell) $ curl https://install.duckdb.org | bash


-- Step 2. Start DuckDB and check the version.
-- ------------------------------------------------------------
-- (shell) $ duckdb

SELECT version();


-- Step 3. Create a sample order file.
-- ------------------------------------------------------------
COPY (
    SELECT
        i AS order_id,
        1 + (i % 400) AS seller_id,
        DATE '2026-01-01' + (i % 365)::INTEGER AS order_date,
        round(5 + random() * 95, 2) AS total_amount
    FROM range(1, 1000001) AS t(i)
) TO 'orders.parquet' (FORMAT parquet);


-- Step 4. Query the file in place.
-- ------------------------------------------------------------
.timer on
SELECT seller_id,
       count(*) AS orders,
       sum(total_amount) AS revenue
FROM 'orders.parquet'
WHERE order_date >= DATE '2026-11-01'
GROUP BY ALL
ORDER BY revenue DESC
LIMIT 5;

