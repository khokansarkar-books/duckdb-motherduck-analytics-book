-- Mastering DuckDB and MotherDuck, Section 14.3 Shares
-- Listing 2 of 2 in this section, as printed in the book.
-- Needs: a MotherDuck account.
-- Replace the <placeholders> with your own values before running.

ATTACH 'md:_share/marigold_cloud/<token>' AS reporting;
FROM reporting.marts.fct_daily_sales LIMIT 5;
