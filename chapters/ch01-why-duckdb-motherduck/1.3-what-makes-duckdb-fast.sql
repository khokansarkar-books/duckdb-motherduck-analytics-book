-- Mastering DuckDB and MotherDuck, Section 1.3 What makes DuckDB fast
-- Listing 1 of 1 in this section, as printed in the book.

SELECT seller_id, sum(total_amount)
FROM orders
WHERE order_date >= DATE '2026-11-01'
GROUP BY seller_id;
