-- Mastering DuckDB and MotherDuck, Section 14 Hands-on lab
-- Listing 5 of 8 in this lab, as printed in the book.
-- MotherDuck SQL: run it in a session connected to MotherDuck.
-- Needs: a MotherDuck account.

CREATE DATABASE marigold_check FROM marigold_cloud (SNAPSHOT_NAME 'before_price_fix');
SELECT sum(revenue) FROM marigold_check.marts.fct_daily_sales;   -- the old total

ALTER DATABASE marigold_cloud SET SNAPSHOT TO (SNAPSHOT_NAME 'before_price_fix');
SELECT sum(revenue) FROM marigold_cloud.marts.fct_daily_sales;   -- restored
