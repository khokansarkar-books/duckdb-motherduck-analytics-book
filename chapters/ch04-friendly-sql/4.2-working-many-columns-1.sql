-- Mastering DuckDB and MotherDuck, Section 4.2 Working with many columns
-- Listing 1 of 3 in this section, as printed in the book.

SELECT * EXCLUDE (tax_amount, ship_amount)
FROM order_lines;

SELECT * REPLACE (round(net_amount) AS net_amount)
FROM order_lines;
