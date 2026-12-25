-- Mastering DuckDB and MotherDuck, Section 3.2 Reading query plans
-- Listing 2 of 2 in this section, as printed in the book.

EXPLAIN ANALYZE
SELECT s.country, sum(o.total_amount) AS revenue
FROM orders AS o
JOIN sellers AS s USING (seller_id)
WHERE o.order_date >= DATE '2026-11-01'
GROUP BY ALL;
