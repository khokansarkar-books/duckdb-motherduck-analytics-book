-- Mastering DuckDB and MotherDuck, Section 4 Hands-on lab
-- Listing 1 of 6 in this lab, as printed in the book.

CREATE OR REPLACE TABLE order_lines AS
SELECT order_id,
       seller_id,
       ['paid', 'shipped', 'cancelled'][1 + (order_id % 3)] AS status,
       total_amount AS net_amount,
       round(total_amount * 0.18, 2) AS tax_amount,
       CASE WHEN total_amount < 25 THEN 4.99 ELSE 0 END AS ship_amount
FROM orders_tbl;
