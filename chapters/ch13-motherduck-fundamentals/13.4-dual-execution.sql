-- Mastering DuckDB and MotherDuck, Section 13.4 Dual execution
-- Listing 1 of 1 in this section, as printed in the book.
-- Needs: a MotherDuck account.

SELECT f.seller_id, sum(s.revenue * f.fx_rate) AS revenue_eur
FROM marigold_cloud.main.fct_daily_sales AS s
JOIN read_csv('seller_fx.csv') AS f USING (seller_id)
GROUP BY ALL;
