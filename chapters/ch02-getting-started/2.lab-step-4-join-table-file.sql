-- Mastering DuckDB and MotherDuck, Section 2 Hands-on lab
-- Listing 5 of 7 in this lab, as printed in the book.

SELECT s.country,
       count(*) AS orders,
       round(sum(o.total_amount), 2) AS revenue
FROM orders AS o
JOIN sellers AS s USING (seller_id)
WHERE o.order_date >= DATE '2026-11-01'
GROUP BY ALL
ORDER BY revenue DESC;
