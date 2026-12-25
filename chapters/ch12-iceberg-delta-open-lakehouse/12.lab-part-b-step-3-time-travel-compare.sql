-- Mastering DuckDB and MotherDuck, Section 12 Hands-on lab
-- Listing 6 of 6 in this lab, as printed in the book.
-- Replace the <placeholders> with your own values before running.

SELECT
    (SELECT sum(revenue) FROM lakecat.marigold.daily_sales WHERE seller_id = 7) AS now,
    (SELECT sum(revenue) FROM lakecat.marigold.daily_sales AT (VERSION => <first snapshot id>)
     WHERE seller_id = 7) AS before_update;
