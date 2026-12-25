-- Mastering DuckDB and MotherDuck, Section 4 Hands-on lab
-- Listing 5 of 6 in this lab, as printed in the book.

CREATE OR REPLACE TABLE prices AS
FROM (VALUES (1, DATE '2026-11-01', 10.00),
             (1, DATE '2026-11-10', 12.00),
             (1, DATE '2026-11-20', 11.00)) AS t(product_id, valid_from, price);

CREATE OR REPLACE TABLE product_orders AS
FROM (VALUES ('A', 1, DATE '2026-10-28'),
             ('B', 1, DATE '2026-11-05'),
             ('C', 1, DATE '2026-11-12'),
             ('D', 1, DATE '2026-11-25')) AS t(order_id, product_id, order_date);

SELECT o.order_id, o.order_date, p.price
FROM product_orders AS o
ASOF LEFT JOIN prices AS p
    ON o.product_id = p.product_id AND o.order_date >= p.valid_from
ORDER BY o.order_id;
