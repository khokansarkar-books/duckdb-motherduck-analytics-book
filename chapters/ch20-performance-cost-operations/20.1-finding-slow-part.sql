-- Mastering DuckDB and MotherDuck, Section 20.1 Finding the slow part
-- Listing 1 of 1 in this section, as printed in the book.

EXPLAIN ANALYZE
SELECT d.country, sum(o.total_amount) AS revenue
FROM staging.orders AS o
JOIN marts.dim_sellers AS d ON d.seller_id = o.seller_id AND d.is_current
WHERE o.order_date >= DATE '2026-10-01'
GROUP BY ALL;
