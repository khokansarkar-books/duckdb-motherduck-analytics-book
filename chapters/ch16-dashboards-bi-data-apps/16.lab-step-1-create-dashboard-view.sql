-- Mastering DuckDB and MotherDuck, Section 16 Hands-on lab
-- Listing 1 of 2 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

SELECT country, sum(revenue) AS revenue
FROM marigold_cloud.marts.v_seller_daily
GROUP BY ALL ORDER BY revenue DESC;
