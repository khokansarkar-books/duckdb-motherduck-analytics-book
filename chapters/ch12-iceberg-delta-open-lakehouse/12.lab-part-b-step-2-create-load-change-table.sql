-- Mastering DuckDB and MotherDuck, Section 12 Hands-on lab
-- Listing 5 of 6 in this lab, as printed in the book.
-- Needs: the iceberg extension.

CREATE TABLE lakecat.marigold.daily_sales
PARTITIONED BY (month(order_date)) AS
FROM marts.fct_daily_sales;

UPDATE lakecat.marigold.daily_sales SET revenue = revenue * 1.1
WHERE seller_id = 7 AND order_date >= DATE '2026-12-01';

FROM iceberg_snapshots(lakecat.marigold.daily_sales);
