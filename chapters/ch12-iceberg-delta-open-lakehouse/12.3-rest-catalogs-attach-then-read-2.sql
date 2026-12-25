-- Mastering DuckDB and MotherDuck, Section 12.3 REST catalogs: attach, then read and write
-- Listing 2 of 4 in this section, as printed in the book.

CREATE TABLE partner.marigold.payouts (
    seller_id INTEGER, payout_date DATE, amount DECIMAL(12, 2)
)
PARTITIONED BY (month(payout_date));

INSERT INTO partner.marigold.payouts
SELECT seller_id, order_date, sum(revenue) * 0.9
FROM marts.fct_daily_sales
WHERE order_date = DATE '2026-12-11'
GROUP BY ALL;
