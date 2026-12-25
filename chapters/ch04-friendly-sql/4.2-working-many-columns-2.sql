-- Mastering DuckDB and MotherDuck, Section 4.2 Working with many columns
-- Listing 2 of 3 in this section, as printed in the book.

-- by regular expression on the column name
SELECT sum(COLUMNS('.*_amount')) FROM order_lines;

-- by a lambda on the column name
SELECT max(COLUMNS(lambda c: c LIKE '%date%')) FROM orders_tbl;

-- every column, with a function applied to each
SELECT count(DISTINCT COLUMNS(*)) FROM sellers;
