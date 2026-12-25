-- Mastering DuckDB and MotherDuck, Section 1 Hands-on lab
-- Listing 5 of 5 in this lab, as printed in the book.

.timer on
SELECT seller_id,
       count(*) AS orders,
       sum(total_amount) AS revenue
FROM 'orders.parquet'
WHERE order_date >= DATE '2026-11-01'
GROUP BY ALL
ORDER BY revenue DESC
LIMIT 5;
