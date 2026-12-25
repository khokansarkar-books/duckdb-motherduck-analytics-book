-- Mastering DuckDB and MotherDuck, Section 4.4 Picking rows: QUALIFY, arg_max and FILTER
-- Listing 1 of 3 in this section, as printed in the book.

SELECT s.country,
       s.seller_name,
       sum(o.total_amount) AS revenue
FROM orders_tbl AS o
JOIN sellers AS s USING (seller_id)
GROUP BY s.country, s.seller_name
QUALIFY row_number() OVER (PARTITION BY s.country ORDER BY revenue DESC) <= 3
ORDER BY s.country, revenue DESC;
