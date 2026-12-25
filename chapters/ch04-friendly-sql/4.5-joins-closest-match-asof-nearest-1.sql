-- Mastering DuckDB and MotherDuck, Section 4.5 Joins on the closest match: ASOF and NEAREST
-- Listing 1 of 3 in this section, as printed in the book.

CREATE TABLE prices (product_id INTEGER, valid_from DATE, price DECIMAL(10, 2));
CREATE TABLE product_orders (order_id INTEGER, product_id INTEGER, order_date DATE);
