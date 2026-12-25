-- Mastering DuckDB and MotherDuck, Section 4 Hands-on lab
-- Listing 3 of 6 in this lab, as printed in the book.

SELECT s.country, s.seller_name, round(sum(o.total_amount), 2) AS revenue
FROM orders_tbl AS o
JOIN sellers AS s USING (seller_id)
GROUP BY s.country, s.seller_name
QUALIFY row_number() OVER (PARTITION BY s.country ORDER BY revenue DESC) <= 2
ORDER BY s.country, revenue DESC;
