-- Mastering DuckDB and MotherDuck, Section 4.5 Joins on the closest match: ASOF and NEAREST
-- Listing 2 of 3 in this section, as printed in the book.

SELECT o.order_id, o.order_date, p.price
FROM product_orders AS o
ASOF LEFT JOIN prices AS p
    ON o.product_id = p.product_id
   AND o.order_date >= p.valid_from;
