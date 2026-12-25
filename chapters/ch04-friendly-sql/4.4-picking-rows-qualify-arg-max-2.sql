-- Mastering DuckDB and MotherDuck, Section 4.4 Picking rows: QUALIFY, arg_max and FILTER
-- Listing 2 of 3 in this section, as printed in the book.

SELECT seller_id,
       max(order_date) AS last_order_date,
       arg_max(total_amount, order_date) AS last_order_amount
FROM orders_tbl
GROUP BY ALL;
