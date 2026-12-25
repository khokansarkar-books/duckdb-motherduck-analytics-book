-- Chapter 4 hands-on lab: Friendly SQL
-- Mastering DuckDB and MotherDuck, January 2027 edition. Companion code, MIT licence.
-- Run from the marigold-market/work folder:  duckdb marigold.duckdb < ../labs/ch04-lab.sql
-- or with python ../run_all.py --chapter 4


-- Step 1. Create the order\_lines table.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE order_lines AS
SELECT order_id,
       seller_id,
       ['paid', 'shipped', 'cancelled'][1 + (order_id % 3)] AS status,
       total_amount AS net_amount,
       round(total_amount * 0.18, 2) AS tax_amount,
       CASE WHEN total_amount < 25 THEN 4.99 ELSE 0 END AS ship_amount
FROM orders_tbl;


-- Step 2. Totals for every amount column, by status.
-- ------------------------------------------------------------
SELECT status, round(sum(COLUMNS('.*_amount')), 2)
FROM order_lines
GROUP BY ALL
ORDER BY ALL;


-- Step 3. The top two sellers in each country.
-- ------------------------------------------------------------
SELECT s.country, s.seller_name, round(sum(o.total_amount), 2) AS revenue
FROM orders_tbl AS o
JOIN sellers AS s USING (seller_id)
GROUP BY s.country, s.seller_name
QUALIFY row_number() OVER (PARTITION BY s.country ORDER BY revenue DESC) <= 2
ORDER BY s.country, revenue DESC;


-- Step 4. Monthly revenue by country for the last quarter.
-- ------------------------------------------------------------
PIVOT (
    SELECT s.country, strftime(o.order_date, '%m-%b') AS month, o.total_amount
    FROM orders_tbl AS o
    JOIN sellers AS s USING (seller_id)
    WHERE o.order_date >= DATE '2026-10-01'
)
ON month
USING round(sum(total_amount), 0)
ORDER BY country;


-- Step 5. The price for each order.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE prices AS
FROM (VALUES (1, DATE '2026-11-01', 10.00),
             (1, DATE '2026-11-10', 12.00),
             (1, DATE '2026-11-20', 11.00)) AS t(product_id, valid_from, price);

CREATE OR REPLACE TABLE product_orders AS
FROM (VALUES ('A', 1, DATE '2026-10-28'),
             ('B', 1, DATE '2026-11-05'),
             ('C', 1, DATE '2026-11-12'),
             ('D', 1, DATE '2026-11-25')) AS t(order_id, product_id, order_date);

SELECT o.order_id, o.order_date, p.price
FROM product_orders AS o
ASOF LEFT JOIN prices AS p
    ON o.product_id = p.product_id AND o.order_date >= p.valid_from
ORDER BY o.order_id;


-- Step 6. Archive cancelled lines in one statement.
-- ------------------------------------------------------------
CREATE OR REPLACE TABLE cancelled_lines AS FROM order_lines LIMIT 0;

WITH moved AS MATERIALIZED (
    DELETE FROM order_lines WHERE status = 'cancelled' RETURNING *
)
INSERT INTO cancelled_lines SELECT * FROM moved;

SELECT (SELECT count(*) FROM order_lines) AS remaining,
       (SELECT count(*) FROM cancelled_lines) AS archived;

