-- Mastering DuckDB and MotherDuck, Section 4.4 Picking rows: QUALIFY, arg_max and FILTER
-- Listing 3 of 3 in this section, as printed in the book.

SELECT seller_id,
       count(*) AS orders,
       count(*) FILTER (WHERE total_amount >= 50) AS large_orders,
       sum(total_amount) FILTER (WHERE order_date >= DATE '2026-12-01') AS december_revenue
FROM orders_tbl
GROUP BY ALL;
