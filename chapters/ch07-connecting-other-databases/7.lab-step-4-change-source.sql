-- Mastering DuckDB and MotherDuck, Section 7 Hands-on lab
-- Listing 4 of 5 in this lab, as printed in the book.

UPDATE portal.products
SET price = round(price * 1.1, 2), updated_at = TIMESTAMP '2026-12-12 09:00:00'
WHERE product_id % 50 = 0;

UPDATE portal.products
SET discontinued = 1, updated_at = TIMESTAMP '2026-12-12 09:00:00'
WHERE product_id % 97 = 0;

INSERT INTO portal.products
SELECT i, 1 + i % 400, 'Product ' || i, 25.0, 0, TIMESTAMP '2026-12-12 09:00:00'
FROM range(2001, 2051) AS t(i);
