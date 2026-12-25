-- Mastering DuckDB and MotherDuck, Section 4.3 Reshaping with PIVOT and UNPIVOT
-- Listing 1 of 2 in this section, as printed in the book.

PIVOT (
    SELECT seller_id,
           strftime(order_date, '%b') AS month,
           total_amount
    FROM orders_tbl
    WHERE order_date >= DATE '2026-11-01'
)
ON month
USING sum(total_amount)
GROUP BY seller_id
ORDER BY seller_id;
