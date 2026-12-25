-- Chapter 2 hands-on lab: Getting Started
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch02-lab.sql
-- or with python ../run_all.py --chapter 2


-- Step 1. Create a sellers file.
-- ------------------------------------------------------------
COPY (
    SELECT
        i AS seller_id,
        'Seller ' || i AS seller_name,
        ['IN', 'GB', 'US', 'DE', 'NL'][1 + (i % 5)] AS country,
        DATE '2023-01-01' + (i * 2)::INTEGER AS joined_on
    FROM range(1, 401) AS t(i)
) TO 'sellers.csv' (HEADER, DELIMITER ',');


-- Step 2. Create the database.
-- ------------------------------------------------------------
-- (shell) $ duckdb marigold.duckdb

CREATE TABLE sellers AS FROM 'sellers.csv';
CREATE VIEW orders AS FROM 'orders.parquet';
.tables


-- Step 3. Inspect the data.
-- ------------------------------------------------------------
DESCRIBE sellers;
SUMMARIZE sellers;


-- Step 4. Join a table with a file.
-- ------------------------------------------------------------
SELECT s.country,
       count(*) AS orders,
       round(sum(o.total_amount), 2) AS revenue
FROM orders AS o
JOIN sellers AS s USING (seller_id)
WHERE o.order_date >= DATE '2026-11-01'
GROUP BY ALL
ORDER BY revenue DESC;


-- Step 5. Open the same database in the UI and in Python.
-- ------------------------------------------------------------
-- (shell) $ duckdb -ui marigold.duckdb

-- (python listing: see the matching file in labs/)

