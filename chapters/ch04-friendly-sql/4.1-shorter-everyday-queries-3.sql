-- Mastering DuckDB and MotherDuck, Section 4.1 Shorter everyday queries
-- Listing 3 of 3 in this section, as printed in the book.

SELECT total_amount * 0.18 AS tax,
       total_amount + tax AS gross
FROM orders_tbl
WHERE tax > 15;
