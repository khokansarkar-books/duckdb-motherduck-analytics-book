-- Mastering DuckDB and MotherDuck, Section 14 Hands-on lab
-- Listing 4 of 8 in this lab, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

CREATE SNAPSHOT before_price_fix OF marigold_cloud;

UPDATE marigold_cloud.marts.fct_daily_sales SET revenue = 0;   -- the mistake: no WHERE clause
SELECT sum(revenue) FROM marigold_cloud.marts.fct_daily_sales;  -- 0
