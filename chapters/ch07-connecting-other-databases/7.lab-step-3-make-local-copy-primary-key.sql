-- Mastering DuckDB and MotherDuck, Section 7 Hands-on lab
-- Listing 3 of 5 in this lab, as printed in the book.

CREATE OR REPLACE TABLE products_local (
    product_id INTEGER PRIMARY KEY,
    seller_id INTEGER,
    name VARCHAR,
    price DOUBLE,
    discontinued INTEGER,
    updated_at TIMESTAMP
);
INSERT INTO products_local FROM portal.products;
SELECT count(*) FROM products_local;   -- 2,000
