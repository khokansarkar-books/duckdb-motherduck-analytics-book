-- Chapter 7 hands-on lab: Connecting to Other Databases
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch07-lab.sql
-- or with python ../run_all.py --chapter 7


-- Step 1. Create the "seller portal" in SQLite.
-- ------------------------------------------------------------
ATTACH 'seller_portal.sqlite' AS portal (TYPE sqlite);

CREATE TABLE portal.products (
    product_id INTEGER PRIMARY KEY,
    seller_id INTEGER,
    name VARCHAR,
    price DOUBLE,
    discontinued INTEGER,      -- 0 or 1
    updated_at TIMESTAMP
);

INSERT INTO portal.products
SELECT i, 1 + i % 400, 'Product ' || i, round(5 + (i % 90) * 1.1, 2), 0,
       TIMESTAMP '2026-12-01 00:00:00'
FROM range(1, 2001) AS t(i);

CREATE TABLE portal.inventory AS
SELECT seller_id, ['MUM-1', 'DEL-1'][1 + seller_id % 2] AS warehouse,
       (seller_id * 37) % 500 AS units_in_stock
FROM sellers;


-- Step 2. Query across SQLite, Parquet and DuckDB.
-- ------------------------------------------------------------
SELECT s.seller_name,
       i.units_in_stock,
       count(o.order_id) AS december_orders
FROM portal.inventory AS i
JOIN sellers AS s USING (seller_id)
LEFT JOIN read_parquet('orders_lake/*/*/*.parquet') AS o
       ON o.seller_id = i.seller_id AND o.month = 12
WHERE i.warehouse = 'MUM-1'
GROUP BY ALL
ORDER BY december_orders DESC
LIMIT 10;


-- Step 3. Make a local copy with a primary key.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE products_local (
    product_id INTEGER PRIMARY KEY,
    seller_id INTEGER,
    name VARCHAR,
    price DOUBLE,
    discontinued INTEGER,
    updated_at TIMESTAMP
);
INSERT INTO products_local FROM portal.products;
SELECT count(*) FROM products_local;   -- 2,000


-- Step 4. Change the source.
-- ------------------------------------------------------------
UPDATE portal.products
SET price = round(price * 1.1, 2), updated_at = TIMESTAMP '2026-12-12 09:00:00'
WHERE product_id % 50 = 0;

UPDATE portal.products
SET discontinued = 1, updated_at = TIMESTAMP '2026-12-12 09:00:00'
WHERE product_id % 97 = 0;

INSERT INTO portal.products
SELECT i, 1 + i % 400, 'Product ' || i, 25.0, 0, TIMESTAMP '2026-12-12 09:00:00'
FROM range(2001, 2051) AS t(i);


-- Step 5. Sync only what changed.
-- ------------------------------------------------------------
MERGE INTO products_local AS t
USING (
    FROM portal.products
    WHERE updated_at::TIMESTAMP > (SELECT max(updated_at) FROM products_local)   -- ERRATA: SQLite returns updated_at as VARCHAR
) AS s
ON t.product_id = s.product_id
WHEN MATCHED AND s.discontinued = 1 THEN DELETE
WHEN MATCHED THEN UPDATE
WHEN NOT MATCHED THEN INSERT BY NAME;

SELECT count(*) FROM products_local;

