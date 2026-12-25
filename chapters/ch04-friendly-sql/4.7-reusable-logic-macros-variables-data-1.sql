-- Mastering DuckDB and MotherDuck, Section 4.7 Reusable logic: macros, variables and data-modifying CTEs
-- Listing 1 of 4 in this section, as printed in the book.

CREATE MACRO gross(amount) AS round(amount * 1.18, 2);

SELECT order_id, gross(total_amount) AS gross_amount
FROM orders_tbl
LIMIT 5;
