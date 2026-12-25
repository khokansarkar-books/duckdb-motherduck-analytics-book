-- Mastering DuckDB and MotherDuck, Section 9.2 Incremental loads and slowly changing dimensions
-- Listing 2 of 5 in this section, as printed in the book.

BEGIN TRANSACTION;
DELETE FROM staging.orders WHERE order_date >= DATE '2026-12-10';
INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount)
SELECT order_id, seller_id, order_date, total_amount
FROM raw.orders
WHERE order_date >= DATE '2026-12-10';
COMMIT;
