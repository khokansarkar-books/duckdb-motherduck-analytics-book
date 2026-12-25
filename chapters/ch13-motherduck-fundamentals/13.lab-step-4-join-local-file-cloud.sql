-- Mastering DuckDB and MotherDuck, Section 13 Hands-on lab
-- Listing 4 of 5 in this lab, as printed in the book.
-- Needs: a MotherDuck account.

COPY (
    SELECT seller_id, CASE WHEN country = 'IN' THEN 0.011 ELSE 0.92 END AS fx_rate
    FROM marigold.main.sellers
) TO 'seller_fx.csv';

EXPLAIN
SELECT f.seller_id, sum(s.revenue * f.fx_rate) AS revenue_eur
FROM marigold_cloud.marts.fct_daily_sales AS s
JOIN read_csv('seller_fx.csv') AS f USING (seller_id)
GROUP BY ALL;
