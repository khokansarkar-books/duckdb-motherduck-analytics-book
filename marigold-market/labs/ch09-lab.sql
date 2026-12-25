-- Chapter 9 hands-on lab: Building Data Pipelines
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch09-lab.sql
-- or with python ../run_all.py --chapter 9


-- Step 1. Create the layers and the raw views.
-- ------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS marts;

CREATE OR REPLACE VIEW raw.orders AS
FROM read_parquet('orders_lake/*/*/*.parquet', hive_partitioning = true);

CREATE OR REPLACE VIEW raw.sellers AS FROM main.sellers;


-- Step 2. Create staging tables with constraints and load them.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS staging.orders (
    order_id     BIGINT PRIMARY KEY,
    seller_id    INTEGER NOT NULL,
    order_date   DATE NOT NULL,
    total_amount DECIMAL(10, 2) CHECK (total_amount >= 0)
);

INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount)
SELECT order_id, seller_id, order_date, total_amount
FROM raw.orders
WHERE order_date > (SELECT coalesce(max(order_date), DATE '1900-01-01') FROM staging.orders);

CREATE OR REPLACE VIEW staging.sellers AS
SELECT seller_id, trim(seller_name) AS seller_name, country
FROM raw.sellers;


-- Step 3. Build the Type 2 seller dimension.
-- ------------------------------------------------------------
SET VARIABLE load_date = DATE '2026-01-01';

CREATE TABLE IF NOT EXISTS marts.dim_sellers (
    seller_id INTEGER, seller_name VARCHAR, country VARCHAR,
    valid_from DATE, valid_to DATE, is_current BOOLEAN
);

INSERT INTO marts.dim_sellers
SELECT seller_id, seller_name, country, getvariable('load_date'), NULL, true
FROM staging.sellers
WHERE seller_id NOT IN (SELECT seller_id FROM marts.dim_sellers);


-- Step 4. A seller moves country.
-- ------------------------------------------------------------
UPDATE main.sellers SET country = 'GB' WHERE seller_id = 42;
SET VARIABLE load_date = DATE '2026-12-01';

BEGIN TRANSACTION;
UPDATE marts.dim_sellers AS d
SET valid_to = getvariable('load_date'), is_current = false
FROM staging.sellers AS s
WHERE d.seller_id = s.seller_id AND d.is_current
  AND (d.seller_name, d.country) IS DISTINCT FROM (s.seller_name, s.country);

INSERT INTO marts.dim_sellers
SELECT s.seller_id, s.seller_name, s.country, getvariable('load_date'), NULL, true
FROM staging.sellers AS s
LEFT JOIN marts.dim_sellers AS d ON d.seller_id = s.seller_id AND d.is_current
WHERE d.seller_id IS NULL;
COMMIT;

FROM marts.dim_sellers WHERE seller_id = 42 ORDER BY valid_from;


-- Step 5. Build the fact table with the right country for each date.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE marts.fct_daily_sales AS
SELECT o.order_date, o.seller_id, d.country,
       count(*) AS orders, sum(o.total_amount) AS revenue
FROM staging.orders AS o
ASOF JOIN marts.dim_sellers AS d
    ON o.seller_id = d.seller_id AND o.order_date >= d.valid_from
GROUP BY ALL;

SELECT country, sum(revenue) AS revenue
FROM marts.fct_daily_sales
WHERE seller_id = 42
GROUP BY ALL;


-- Step 6. Test the guards.
-- ------------------------------------------------------------
INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount) VALUES (99999999, 7, DATE '2026-12-31', -5);   -- CHECK fails  (expect-error)

INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount)
SELECT order_id, seller_id, order_date, total_amount
FROM staging.orders LIMIT 1;                                             -- duplicate key  (expect-error)

INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount) VALUES (99999998, 9999, DATE '2026-12-31', 10);

SELECT CASE WHEN count(*) > 0
            THEN error(count(*) || ' orders have an unknown seller') END
FROM staging.orders AS o
ANTI JOIN staging.sellers AS s USING (seller_id);   -- fails: 1 orders have an unknown seller  (expect-error)

-- Delete the bad order and run the check again: it returns NULL, which means it passed.
DELETE FROM staging.orders WHERE order_id = 99999998;
SELECT CASE WHEN count(*) > 0
            THEN error(count(*) || ' orders have an unknown seller') END
FROM staging.orders AS o
ANTI JOIN staging.sellers AS s USING (seller_id);


-- Step 7. Add an audit trigger.
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS price_audit (
    product_id INTEGER, old_price DOUBLE, new_price DOUBLE, changed_at TIMESTAMP
);

DROP TRIGGER IF EXISTS audit_price_changes ON products_local;   -- in case you ran Section 9.3

CREATE TRIGGER audit_price_changes
AFTER UPDATE ON products_local
REFERENCING OLD TABLE AS old_rows NEW TABLE AS new_rows
FOR EACH STATEMENT
INSERT INTO price_audit
SELECT n.product_id, o.price, n.price, now()
FROM old_rows AS o JOIN new_rows AS n USING (product_id)
WHERE o.price IS DISTINCT FROM n.price;

UPDATE products_local SET price = price + 1 WHERE product_id <= 5;
FROM price_audit;

