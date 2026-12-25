-- Mastering DuckDB and MotherDuck, Section 4.6 Lists, lambdas and function chaining
-- Listing 3 of 4 in this section, as printed in the book.

SELECT seller_id,
       list(order_id ORDER BY total_amount DESC)[1:3] AS top3_orders
FROM orders_tbl
GROUP BY ALL;
