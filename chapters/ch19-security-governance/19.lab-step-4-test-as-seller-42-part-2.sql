-- Mastering DuckDB and MotherDuck, Section 19 Hands-on lab
-- Listing 4 of 4 in this lab, as printed in the book.
-- Replace the <placeholders> with your own values before running.

ATTACH '<seller_portal share URL>' AS portal;
SELECT count(*) AS days, count(DISTINCT seller_id) AS sellers, sum(revenue) AS revenue
FROM portal.marts.fct_daily_sales;
DESCRIBE portal.marts.fct_daily_sales;
