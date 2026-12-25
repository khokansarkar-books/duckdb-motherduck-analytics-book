-- Mastering DuckDB and MotherDuck, Section 9 Hands-on lab
-- Listing 6 of 8 in this lab, as printed in the book.

INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount) VALUES (99999999, 7, DATE '2026-12-31', -5);   -- CHECK fails

INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount)
SELECT order_id, seller_id, order_date, total_amount
FROM staging.orders LIMIT 1;                                             -- duplicate key
