-- Mastering DuckDB and MotherDuck, Section 13 Hands-on lab
-- Listing 3 of 5 in this lab, as printed in the book.

EXPLAIN
SELECT country, sum(revenue) FROM marts.fct_daily_sales GROUP BY ALL;
