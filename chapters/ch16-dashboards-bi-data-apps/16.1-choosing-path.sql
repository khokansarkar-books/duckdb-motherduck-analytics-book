-- Mastering DuckDB and MotherDuck, Section 16.1 Choosing a path
-- Listing 1 of 1 in this section, as printed in the book.
-- Needs: a MotherDuck account.

CREATE OR REPLACE VIEW marigold_cloud.marts.v_seller_daily AS
SELECT s.order_date, s.seller_id, d.seller_name, s.country, s.orders, s.revenue
FROM marigold_cloud.marts.fct_daily_sales AS s
JOIN marigold_cloud.marts.dim_sellers AS d
  ON d.seller_id = s.seller_id AND d.is_current;
