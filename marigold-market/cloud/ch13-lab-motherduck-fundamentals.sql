-- Chapter 13 hands-on lab: MotherDuck Fundamentals
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Needs: a MotherDuck account (a free account is enough for most steps) and the
-- marigold.duckdb database from the local labs. Run each step by hand in the DuckDB CLI.
-- Replace any <placeholders> first. Not tested by run_all.py (needs a cloud account).


-- Step 1. Create the organization and a token.
-- ------------------------------------------------------------
-- (shell) export motherduck_token='<your token>'


-- Step 2. Copy the database.
-- ------------------------------------------------------------
-- duckdb marigold.duckdb
ATTACH 'md:';
CREATE DATABASE marigold_cloud FROM marigold;
USE marigold_cloud;
SHOW ALL TABLES;
SELECT count(*) FROM staging.orders;


-- Step 3. See where queries run.
-- ------------------------------------------------------------
EXPLAIN
SELECT country, sum(revenue) FROM marts.fct_daily_sales GROUP BY ALL;


-- Step 4. Join a local file with the cloud.
-- ------------------------------------------------------------
COPY (
    SELECT seller_id, CASE WHEN country = 'IN' THEN 0.011 ELSE 0.92 END AS fx_rate
    FROM marigold.main.sellers
) TO 'seller_fx.csv';

EXPLAIN
SELECT f.seller_id, sum(s.revenue * f.fx_rate) AS revenue_eur
FROM marigold_cloud.marts.fct_daily_sales AS s
JOIN read_csv('seller_fx.csv') AS f USING (seller_id)
GROUP BY ALL;


-- Step 5. Connect from Python.
-- ------------------------------------------------------------
-- (Python step: see ch13_lab_python.py in this folder)

