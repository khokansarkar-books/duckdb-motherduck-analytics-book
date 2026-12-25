-- Mastering DuckDB and MotherDuck, Section 9 Hands-on lab
-- Listing 2 of 8 in this lab, as printed in the book.

CREATE TABLE IF NOT EXISTS staging.orders (
    order_id     BIGINT PRIMARY KEY,
    seller_id    INTEGER NOT NULL,
    order_date   DATE NOT NULL,
    total_amount DECIMAL(10, 2) CHECK (total_amount >= 0)
);

INSERT INTO staging.orders (order_id, seller_id, order_date, total_amount)
SELECT order_id, seller_id, order_date, total_amount
FROM raw.orders
WHERE order_date > (SELECT coalesce(max(order_date), DATE '1900-01-01') FROM staging.orders);

CREATE OR REPLACE VIEW staging.sellers AS
SELECT seller_id, trim(seller_name) AS seller_name, country
FROM raw.sellers;
