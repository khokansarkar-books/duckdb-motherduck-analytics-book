-- Mastering DuckDB and MotherDuck, Section 7.2 Querying across databases
-- Listing 1 of 4 in this section, as printed in the book.

SELECT s.seller_name,
       sum(i.units_in_stock)           AS units_in_stock,
       count(DISTINCT o.order_id)      AS december_orders
FROM pg.public.inventory AS i
JOIN sellers AS s USING (seller_id)
LEFT JOIN read_parquet('orders_lake/*/*/*.parquet') AS o
       ON o.seller_id = i.seller_id AND o.year = 2026 AND o.month = 12
WHERE i.warehouse = 'MUM-1'
GROUP BY ALL
ORDER BY units_in_stock DESC;
