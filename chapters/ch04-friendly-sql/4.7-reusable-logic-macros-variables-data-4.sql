-- Mastering DuckDB and MotherDuck, Section 4.7 Reusable logic: macros, variables and data-modifying CTEs
-- Listing 4 of 4 in this section, as printed in the book.

WITH moved AS MATERIALIZED (
    DELETE FROM order_lines
    WHERE status = 'cancelled'
    RETURNING *
)
INSERT INTO cancelled_lines
SELECT * FROM moved;
