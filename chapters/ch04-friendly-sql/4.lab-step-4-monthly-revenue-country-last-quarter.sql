-- Mastering DuckDB and MotherDuck, Section 4 Hands-on lab
-- Listing 4 of 6 in this lab, as printed in the book.

PIVOT (
    SELECT s.country, strftime(o.order_date, '%m-%b') AS month, o.total_amount
    FROM orders_tbl AS o
    JOIN sellers AS s USING (seller_id)
    WHERE o.order_date >= DATE '2026-10-01'
)
ON month
USING round(sum(total_amount), 0)
ORDER BY country;
