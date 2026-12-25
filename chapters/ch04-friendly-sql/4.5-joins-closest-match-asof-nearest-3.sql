-- Mastering DuckDB and MotherDuck, Section 4.5 Joins on the closest match: ASOF and NEAREST
-- Listing 3 of 3 in this section, as printed in the book.

SELECT c.customer_id, w.warehouse_id
FROM customers AS c
LEFT JOIN warehouses AS w
    NEAREST 1 BY DISTANCE
    abs(c.latitude - w.latitude) + abs(c.longitude - w.longitude);
