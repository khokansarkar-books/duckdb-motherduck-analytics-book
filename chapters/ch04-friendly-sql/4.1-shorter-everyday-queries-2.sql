-- Mastering DuckDB and MotherDuck, Section 4.1 Shorter everyday queries
-- Listing 2 of 3 in this section, as printed in the book.

SELECT s.country,
       date_trunc('month', o.order_date) AS month,
       count(*) AS orders,
       sum(o.total_amount) AS revenue
FROM orders_tbl AS o
JOIN sellers AS s USING (seller_id)
GROUP BY ALL
ORDER BY ALL;
