-- Mastering DuckDB and MotherDuck, Section 4.7 Reusable logic: macros, variables and data-modifying CTEs
-- Listing 3 of 4 in this section, as printed in the book.

SET VARIABLE cutoff = DATE '2026-11-01';

SELECT count(*) FROM orders_tbl WHERE order_date >= getvariable('cutoff');
