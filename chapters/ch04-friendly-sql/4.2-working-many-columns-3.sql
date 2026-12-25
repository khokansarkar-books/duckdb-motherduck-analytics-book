-- Mastering DuckDB and MotherDuck, Section 4.2 Working with many columns
-- Listing 3 of 3 in this section, as printed in the book.

FROM order_lines
WHERE COLUMNS('.*_amount') >= 0;
