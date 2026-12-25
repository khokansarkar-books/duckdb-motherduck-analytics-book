-- Mastering DuckDB and MotherDuck, Section 14 Hands-on lab
-- Listing 6 of 8 in this lab, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

DROP DATABASE marigold_check;
UNDROP DATABASE marigold_check;
ATTACH 'md:marigold_check';
SELECT count(*) FROM marigold_check.marts.fct_daily_sales;
