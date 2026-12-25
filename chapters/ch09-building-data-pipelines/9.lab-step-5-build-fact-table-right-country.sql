-- Mastering DuckDB and MotherDuck, Section 9 Hands-on lab
-- Listing 5 of 8 in this lab, as printed in the book.

CREATE OR REPLACE TABLE marts.fct_daily_sales AS
SELECT o.order_date, o.seller_id, d.country,
       count(*) AS orders, sum(o.total_amount) AS revenue
FROM staging.orders AS o
ASOF JOIN marts.dim_sellers AS d
    ON o.seller_id = d.seller_id AND o.order_date >= d.valid_from
GROUP BY ALL;

SELECT country, sum(revenue) AS revenue
FROM marts.fct_daily_sales
WHERE seller_id = 42
GROUP BY ALL;
