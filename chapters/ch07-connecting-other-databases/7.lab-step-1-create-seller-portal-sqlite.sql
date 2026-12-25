-- Mastering DuckDB and MotherDuck, Section 7 Hands-on lab
-- Listing 1 of 5 in this lab, as printed in the book.

ATTACH 'seller_portal.sqlite' AS portal (TYPE sqlite);

CREATE TABLE portal.products (
    product_id INTEGER PRIMARY KEY,
    seller_id INTEGER,
    name VARCHAR,
    price DOUBLE,
    discontinued INTEGER,      -- 0 or 1
    updated_at TIMESTAMP
);

INSERT INTO portal.products
SELECT i, 1 + i % 400, 'Product ' || i, round(5 + (i % 90) * 1.1, 2), 0,
       TIMESTAMP '2026-12-01 00:00:00'
FROM range(1, 2001) AS t(i);

CREATE TABLE portal.inventory AS
SELECT seller_id, ['MUM-1', 'DEL-1'][1 + seller_id % 2] AS warehouse,
       (seller_id * 37) % 500 AS units_in_stock
FROM sellers;
