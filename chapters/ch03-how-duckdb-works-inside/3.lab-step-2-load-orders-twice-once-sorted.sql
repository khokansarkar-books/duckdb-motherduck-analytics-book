-- Mastering DuckDB and MotherDuck, Section 3 Hands-on lab
-- Listing 3 of 8 in this lab, as printed in the book.

CREATE TABLE orders_tbl AS
FROM 'orders.parquet'
ORDER BY order_date;

CREATE TABLE orders_shuffled AS
FROM 'orders.parquet'
ORDER BY random();
