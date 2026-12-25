-- Mastering DuckDB and MotherDuck, Section 9.2 Incremental loads and slowly changing dimensions
-- Listing 1 of 5 in this section, as printed in the book.

INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount)
SELECT order_id, seller_id, order_date, total_amount
FROM raw.orders
WHERE order_date > (SELECT coalesce(max(order_date), DATE '1900-01-01') FROM staging.orders);
