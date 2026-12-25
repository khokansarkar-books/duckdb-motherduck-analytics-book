-- Mastering DuckDB and MotherDuck, Section 7 Hands-on lab
-- Listing 2 of 5 in this lab, as printed in the book.

SELECT s.seller_name,
       i.units_in_stock,
       count(o.order_id) AS december_orders
FROM portal.inventory AS i
JOIN sellers AS s USING (seller_id)
LEFT JOIN read_parquet('orders_lake/*/*/*.parquet') AS o
       ON o.seller_id = i.seller_id AND o.month = 12
WHERE i.warehouse = 'MUM-1'
GROUP BY ALL
ORDER BY december_orders DESC
LIMIT 10;
