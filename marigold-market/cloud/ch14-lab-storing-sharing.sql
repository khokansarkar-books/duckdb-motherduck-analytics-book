-- Chapter 14 hands-on lab: Storing and Sharing Data in MotherDuck
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Needs: a MotherDuck account (a free account is enough for most steps) and the
-- marigold.duckdb database from the local labs. Run each step by hand in the DuckDB CLI.
-- Replace any <placeholders> first. Not tested by run_all.py (needs a cloud account).


-- Step 1. Load files from your laptop.
-- ------------------------------------------------------------
-- duckdb marigold.duckdb
ATTACH 'md:';
CREATE SCHEMA IF NOT EXISTS marigold_cloud.raw;
CREATE OR REPLACE TABLE marigold_cloud.raw.orders_files AS
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true);

EXPLAIN CREATE OR REPLACE TABLE marigold_cloud.raw.orders_files AS
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true);


-- Step 2. Share only the marts.
-- ------------------------------------------------------------
CREATE SHARE marigold_reporting FROM marigold_cloud (
    ACCESS ORGANIZATION, UPDATE AUTOMATIC, INCLUDE_PATTERN 'marts.*'
);

ATTACH 'md:_share/marigold_cloud/<token>' AS reporting;
SHOW ALL TABLES;


-- Step 3. Take a snapshot, then make a mistake.
-- ------------------------------------------------------------
CREATE SNAPSHOT before_price_fix OF marigold_cloud;

UPDATE marigold_cloud.marts.fct_daily_sales SET revenue = 0;   -- the mistake: no WHERE clause
SELECT sum(revenue) FROM marigold_cloud.marts.fct_daily_sales;  -- 0


-- Step 4. Compare, then restore.
-- ------------------------------------------------------------
CREATE DATABASE marigold_check FROM marigold_cloud (SNAPSHOT_NAME 'before_price_fix');
SELECT sum(revenue) FROM marigold_check.marts.fct_daily_sales;   -- the old total

ALTER DATABASE marigold_cloud SET SNAPSHOT TO (SNAPSHOT_NAME 'before_price_fix');
SELECT sum(revenue) FROM marigold_cloud.marts.fct_daily_sales;   -- restored


-- Step 5. Drop and undrop.
-- ------------------------------------------------------------
DROP DATABASE marigold_check;
UNDROP DATABASE marigold_check;
ATTACH 'md:marigold_check';
SELECT count(*) FROM marigold_check.marts.fct_daily_sales;

DROP DATABASE marigold_check;
FROM md_information_schema.database_snapshots;


-- Step 6. Create a DuckLake database.
-- ------------------------------------------------------------
CREATE DATABASE marigold_events (TYPE DUCKLAKE);
CREATE TABLE marigold_events.main.order_events AS
SELECT order_id, 'viewed' AS event, now() AS event_at
FROM marigold_cloud.staging.orders USING SAMPLE 10000 ROWS;

SELECT e.event, count(*) AS events, sum(o.total_amount) AS order_value
FROM marigold_events.main.order_events AS e
JOIN marigold_cloud.staging.orders AS o USING (order_id)
GROUP BY ALL;

